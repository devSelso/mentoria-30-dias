# Dia 12 – Exercícios

## Revisão (15 min, sem consulta)
REST, status codes, model binding, middleware, DI.

---

## A. Lógica em C# (40 min) – leia antes a Parte A
Projeto: `semana-3/dia-12/logica`.
1. **Soma das diagonais** de uma matriz quadrada (principal e secundária).
2. **Transposta:** linhas viram colunas.
3. **Soma por linha e por coluna** de uma matriz de vendas (linhas = vendedores, colunas = meses), mostrando o vendedor e o mês com mais vendas.

---

## B. SQL (2h50) – leia antes a Parte B e rode o `seed.sql`
Escreva cada consulta em `semana-3/dia-12/consultas.sql`, numerada, com um comentário explicando o raciocínio. Resumo da leitura no `notas.md`.

**Básico**
1. Todos os produtos, do mais caro para o mais barato.
2. Clientes de Porto Alegre.
3. Produtos sem estoque.
4. Clientes sem cidade cadastrada.
5. Pedidos de novembro de 2026.

**Agregação**
6. Quantos pedidos existem por status.
7. Preço médio, mínimo e máximo dos produtos.
8. Quantos produtos existem por categoria (pelo `categoria_id`).

**JOIN**
9. Nome de cada produto com o nome da categoria. Depois, com a Webcam (sem categoria) aparecendo também.
10. Todos os pedidos com o nome do cliente, a data e o status.
11. Itens do pedido 5: nome do produto, quantidade, preço unitário e subtotal.
12. **Total de cada pedido** (soma de quantidade × preço unitário).
13. **Total gasto por cliente**, ignorando os pedidos cancelados, do maior para o menor.
14. Clientes que **nunca** fizeram pedido.
15. Produtos que **nunca** foram vendidos.
16. Categorias com faturamento total acima de R$ 1.000 (`HAVING`).

**Escrita (com cuidado!)**
17. Cadastre um cliente novo e faça um pedido com 2 itens para ele.
18. Aumente em 10% o preço dos produtos da categoria "Áudio". (Teste o `WHERE` com um SELECT antes.)
19. Tente cadastrar um cliente com e-mail repetido, um produto com preço negativo e um pedido para o cliente 999. Leia os erros: qual constraint barrou cada um?
20. Tente apagar a categoria "Periféricos". O que acontece e por quê?

---

## C. Projeto da semana (1h) – modelando o banco da API de tarefas
Em `semana-3/api-tarefas/banco.sql`:
- Modele `usuarios` (id, nome, email único, senha_hash, criado_em) e `tarefas` (id, titulo, descricao, concluida, criada_em, **usuario_id** FK). Pense nas constraints.
- Bônus: `etiquetas` com relação N:N com `tarefas` (precisa de qual tabela?).
- Rode o script no seu Postgres, insira dados de teste e escreva 3 consultas: as tarefas de um usuário; quantas pendentes cada usuário tem; usuários sem tarefas.
- Amanhã o EF Core vai gerar essas tabelas a partir do C#. Guarde o script para comparar.

---

## D. Fechamento (15 min) – em voz alta
1. "Qual a diferença entre INNER JOIN e LEFT JOIN?"
2. "Diferença entre WHERE e HAVING."
3. "O que é normalização? Já desnormalizou alguma coisa de propósito?"
4. "Como modelar um relacionamento muitos para muitos?"
