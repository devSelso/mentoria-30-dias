# Dia 17 – Back-end completo

## Revisão (15 min, sem consulta)
Decisões de ontem, JWT, IDOR.

---

## A. Lógica: clássicos de entrevista (1h)
Projeto: `semana-4/dia-17/logica`. 20 min cada, em voz alta.
1. **Palíndromo válido:** ignorando espaços, pontuação e maiúsculas. `"Socorram-me, subi no ônibus em Marrocos"` → true (dica: os acentos também precisam ser tratados). Faça com dois ponteiros.
2. **Elemento majoritário:** o valor que aparece mais de n/2 vezes. Primeiro com `Dictionary`; bônus: em O(1) de memória (pesquise o algoritmo de votação de Boyer-Moore e **explique-o** com suas palavras).
3. **Mesclar intervalos (intermediário):** `[[1,3],[2,6],[8,10],[15,18]]` → `[[1,6],[8,10],[15,18]]`. Pista: ordene primeiro.

---

## B. API (2h30)
Camadas: endpoints → services → DbContext. DTOs de entrada e saída.
1. **Categorias:** `GET /categorias` (e o CRUD, se você decidiu que cada usuário cria as suas).
2. **Transações:** CRUD completo, sempre filtrando pelo usuário logado.
   - Validação: valor > 0, data obrigatória, categoria existente e acessível ao usuário, descrição de até 200 caracteres.
3. **Filtros** via query string: `inicio`, `fim`, `tipo`, `categoriaId`. Monte o `IQueryable` aos poucos (só adiciona o `Where` se o filtro veio).
4. **Paginação:** `?pagina=1&tamanho=20`, com resposta `{ itens, total, pagina, tamanho }`. (`Skip`/`Take`, ordenado por data.)
5. **Resumo:** `GET /resumo?mes=2026-12` → `{ receitas, despesas, saldo, porCategoria: [{ categoria, total }] }`. O agrupamento deve acontecer **no banco** (`GroupBy` antes do `ToListAsync`). Ative o log de SQL e confira que é um `GROUP BY`, não um "traz tudo e soma em memória".
6. ProblemDetails para erros; CORS para `http://localhost:5173`.
7. Arquivo `.http` cobrindo tudo.

---

## C. Testes (1h)
Projeto `api.Tests`:
- Unitários das regras de negócio (validações, cálculo do resumo).
- Integração: fluxo registrar → login → criar transações → resumo com os valores certos.
- **IDOR:** o usuário A não lê, não altera e não apaga transações do B.

---

## D. Fechamento (15 min)
- "Como você implementou os filtros e a paginação?"
- "O resumo é calculado no banco ou na memória? Por que isso importa?"
