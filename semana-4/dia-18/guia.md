# Dia 18 – Front-end

## Revisão (15 min, sem consulta)
Filtros com `IQueryable`, paginação, GROUP BY no EF.

---

## A. Lógica: clássicos de entrevista (1h)
Projeto: `semana-4/dia-18/logica`. 20 min cada, em voz alta.
1. **Maior soma de subarray contíguo:** `[-2,1,-3,4,-1,2,1,-5,4]` → 6 (`[4,-1,2,1]`). Faça a O(n²) e depois a O(n) (algoritmo de Kadane: pesquise e **explique** com suas palavras).
2. **Interseção de dois arrays:** os elementos em comum, sem repetição. Em O(n + m).
3. **Inverter as palavras** de uma frase, sem usar `Split`/`Reverse` prontos.

---

## B. Web (3h30)
`npm create vite@latest web -- --template react-ts` no repo `financas`. Tailwind + React Router.
1. **Estrutura:** `src/api/` (função `api()` centralizada + funções por recurso), `src/pages/`, `src/components/`, `src/types.ts`.
2. **Auth:** `/login`, `/registrar`, rota protegida, sair, 401 → deslogar.
3. **Dashboard (`/`):** cards de receitas, despesas e saldo do mês (com seletor de mês) + **gráfico de despesas por categoria** com **Recharts** (`npm install recharts`). É a mesma biblioteca do CRM: agora você sabe usá-la de verdade.
4. **Transações (`/transacoes`):** tabela com filtros (período, tipo, categoria) e paginação. Os filtros ficam na **URL** (`useSearchParams`): assim, ao dar F5 ou compartilhar o link, os filtros continuam.
5. **Formulário** (nova e editar, com o mesmo componente): validação no front (só para a experiência: a validação que vale é a do back), mostrar os erros que a API devolver (ProblemDetails).
6. Valores em reais: `valor.toLocaleString("pt-BR", { style: "currency", currency: "BRL" })`. Datas: `toLocaleDateString("pt-BR")`.
7. Estados de loading, erro e lista vazia em todas as telas. Confirmação antes de excluir.
8. Responsivo e acessível (labels, foco, teclado).

---

## C. Fechamento (15 min)
- Use o app como um usuário: cadastre um mês inteiro de gastos fictícios. Anote os bugs e as partes estranhas e corrija.
- "Como o front conversa com a API? Onde fica o token? O que acontece quando ele expira?"
