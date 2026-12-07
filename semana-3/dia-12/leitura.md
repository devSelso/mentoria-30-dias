# Dia 12 – Leitura: SQL na mão no PostgreSQL

Tempo: ~60 min. Hoje é **SQL puro**, sem ORM: o EF Core (amanhã) só faz sentido depois disso.

---

## 0. Subindo um PostgreSQL

**Opção A – Docker (recomendado, se você tem Docker Desktop):**
```powershell
docker run --name pg-mentoria -e POSTGRES_PASSWORD=postgres -p 5432:5432 -d postgres:17
```
Para abrir o terminal do banco (`psql`):
```powershell
docker exec -it pg-mentoria psql -U postgres
```
Para parar e voltar outro dia: `docker stop pg-mentoria` / `docker start pg-mentoria`.

**Opção B – Neon (na nuvem, grátis, funciona em qualquer computador):** crie uma conta em neon.tech, crie um projeto e use o **SQL Editor** do próprio site. É o mesmo banco que você vai usar no deploy da Semana 4.

**Cliente visual:** a extensão **PostgreSQL** (da Microsoft) no VS Code, ou o DBeaver. Conecte em `localhost:5432`, usuário `postgres`, senha `postgres`.

Depois rode o [seed.sql](seed.sql) inteiro para criar o banco de exemplo (uma loja).

---

## Parte A – Lógica: matrizes (em C#)
Uma matriz é um "array de arrays": linhas e colunas.
```csharp
int[,] m =
{
    { 1, 2, 3 },
    { 4, 5, 6 },
};
Console.WriteLine(m[1, 2]);           // 6 (linha 1, coluna 2)
int linhas = m.GetLength(0);          // 2
int colunas = m.GetLength(1);         // 3

for (int i = 0; i < linhas; i++)
    for (int j = 0; j < colunas; j++)
        Console.Write(m[i, j] + " ");
```
Uma tabela do banco também é uma "matriz": linhas (registros) e colunas (campos).

---

## Parte B – Conteúdo

### 1. Banco relacional: o vocabulário
- **Tabela** = um tipo de coisa (clientes). **Linha** = um registro (a Ana). **Coluna** = um atributo (email).
- **Chave primária (PK):** identifica cada linha de forma única. Nunca se repete nem é nula.
- **Chave estrangeira (FK):** uma coluna que aponta para a PK de outra tabela. O banco **garante** que o valor existe (integridade referencial).
- **Restrições (constraints):** `NOT NULL`, `UNIQUE`, `CHECK`, `DEFAULT`. Regras que o próprio banco garante, mesmo se a API tiver bug.

### 2. DDL: criando a estrutura
```sql
CREATE TABLE autores (
  id    SERIAL PRIMARY KEY,           -- SERIAL = inteiro autoincremento
  nome  VARCHAR(100) NOT NULL
);

CREATE TABLE livros (
  id         SERIAL PRIMARY KEY,
  titulo     VARCHAR(200) NOT NULL,
  ano        INT CHECK (ano > 0),
  autor_id   INT NOT NULL REFERENCES autores(id)   -- FK
);

ALTER TABLE livros ADD COLUMN paginas INT;
DROP TABLE livros;
```
Tipos comuns no Postgres: `INT`, `BIGINT`, `NUMERIC(10,2)` (**dinheiro**, o `decimal` do banco), `VARCHAR(n)`, `TEXT`, `BOOLEAN`, `DATE`, `TIMESTAMP`, `UUID`.

### 3. DML: manipulando os dados
```sql
INSERT INTO autores (nome) VALUES ('Machado de Assis'), ('Clarice Lispector');

SELECT id, nome FROM autores;

UPDATE livros SET ano = 1899 WHERE id = 1;

DELETE FROM livros WHERE id = 1;
```
⚠️ **`UPDATE` ou `DELETE` sem `WHERE` altera/apaga a tabela INTEIRA.** Escreva o `WHERE` primeiro. Teste antes com um `SELECT` usando o mesmo `WHERE`.

### 4. Consultando: SELECT
Ordem em que se **escreve**:
```sql
SELECT   colunas
FROM     tabela
WHERE    filtro das linhas
GROUP BY agrupamento
HAVING   filtro dos grupos
ORDER BY ordenação
LIMIT    quantidade;
```
```sql
SELECT nome, preco FROM produtos
WHERE preco BETWEEN 50 AND 300
  AND nome ILIKE '%mouse%'           -- ILIKE = LIKE sem diferenciar maiúsculas
ORDER BY preco DESC
LIMIT 5;

SELECT * FROM clientes WHERE cidade IS NULL;      -- nunca "= NULL"!
SELECT * FROM pedidos WHERE status IN ('pago', 'enviado');
```

### 5. Funções de agregação e GROUP BY
```sql
SELECT COUNT(*) FROM produtos;                     -- quantas linhas
SELECT AVG(preco), MIN(preco), MAX(preco) FROM produtos;

-- Uma linha por categoria:
SELECT categoria_id, COUNT(*) AS qtd, AVG(preco) AS preco_medio
FROM produtos
GROUP BY categoria_id
HAVING COUNT(*) >= 2           -- filtra GRUPOS (o WHERE filtra LINHAS, antes de agrupar)
ORDER BY qtd DESC;
```
Regra: com `GROUP BY`, toda coluna do `SELECT` precisa estar no `GROUP BY` **ou** dentro de uma função de agregação.

### 6. JOIN: juntando tabelas
```sql
-- INNER JOIN: só as linhas que têm par nas duas tabelas
SELECT p.nome AS produto, c.nome AS categoria
FROM produtos p
INNER JOIN categorias c ON c.id = p.categoria_id;
-- A Webcam (sem categoria) NÃO aparece.

-- LEFT JOIN: TODAS as linhas da esquerda, com ou sem par
SELECT p.nome AS produto, c.nome AS categoria
FROM produtos p
LEFT JOIN categorias c ON c.id = p.categoria_id;
-- A Webcam aparece, com categoria NULL.
```
```
INNER JOIN:  A ∩ B          LEFT JOIN:  todo o A (+ o que tiver par em B)
```
Truque clássico: "quem **não** tem par" = `LEFT JOIN` + `WHERE b.id IS NULL`.

Vários JOINs e agregação juntos:
```sql
SELECT cl.nome, SUM(i.quantidade * i.preco_unitario) AS total
FROM clientes cl
JOIN pedidos pe      ON pe.cliente_id = cl.id
JOIN itens_pedido i  ON i.pedido_id = pe.id
GROUP BY cl.nome;
```

### 7. Modelagem: relacionamentos
- **1:N (um para muitos):** um cliente tem muitos pedidos → a FK fica no lado **N** (`pedidos.cliente_id`).
- **N:N (muitos para muitos):** um pedido tem muitos produtos, e um produto aparece em muitos pedidos → precisa de uma **tabela associativa** (`itens_pedido`), com uma FK para cada lado (e dados da relação, como a quantidade).
- **1:1:** raro; geralmente é a mesma tabela, ou uma FK com `UNIQUE`.

Repare em `itens_pedido.preco_unitario`: por que guardar o preço no item, se ele já está em `produtos`? (Pense: o que acontece com os pedidos antigos quando o preço do produto muda?)

### 8. Normalização (o essencial)
Objetivo: **não repetir dados**, para não ter inconsistência.
- **1FN:** cada célula guarda **um** valor (nada de `telefones = "9999, 8888"`).
- **2FN:** em tabelas com chave composta, toda coluna depende da chave **inteira** (o nome do produto não deveria ficar em `itens_pedido`, porque depende só do `produto_id`).
- **3FN:** nenhuma coluna depende de outra coluna que não é a chave (se `clientes` tivesse `cidade` e `uf_da_cidade`, a UF depende da cidade, não do cliente → tabela `cidades`).

Na prática: "**cada fato em um lugar só**". Às vezes se **desnormaliza** de propósito, por desempenho ou por histórico (o `preco_unitario`).

### 9. Índices (introdução)
Um índice é como o índice de um livro: acelera buscas por uma coluna (de O(n) para ~O(log n)), mas ocupa espaço e deixa INSERT/UPDATE um pouco mais lentos. PKs e `UNIQUE` já criam índice automaticamente.
```sql
CREATE INDEX idx_pedidos_cliente ON pedidos(cliente_id);
```
Crie índices nas colunas muito usadas em `WHERE` e em `JOIN` (como as FKs).

---

## Checklist
- [ ] Sei o que são PK, FK e constraints, e por que validar também no banco
- [ ] Sei escrever SELECT com WHERE, ORDER BY e LIMIT, e por que `IS NULL`
- [ ] Sei a diferença entre WHERE e HAVING
- [ ] Sei a diferença entre INNER e LEFT JOIN, e achar "quem não tem par"
- [ ] Sei modelar 1:N e N:N
- [ ] Sei explicar normalização com "cada fato em um lugar só"
- [ ] Sei o que é um índice e o seu custo
