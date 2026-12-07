# Dia 16 – Planejamento, modelagem e base do back-end

Esta semana não tem leitura nova: você **aplica** tudo num projeto de portfólio. O mentor ajuda com dicas e revisão; o código é seu.

## Revisão (15 min, sem consulta)
Testes (pirâmide, AAA, WebApplicationFactory), CORS, token no front.

---

## A. Lógica: clássicos de entrevista (1h)
Projeto: `semana-4/dia-16/logica`. Cronometre: **20 min por exercício**, falando em voz alta (como numa entrevista ao vivo).
1. **Contém duplicado:** algum número aparece mais de uma vez? Em O(n).
2. **Número faltando:** um array com n números distintos de 0 a n, faltando um. Ache qual. `[3,0,1]` → 2. Bônus: O(n) de tempo e O(1) de memória. (Pista: lembra do desafio da soma de 1 a N, no Dia 1?)
3. **Melhor momento para comprar e vender:** dado o preço de uma ação em cada dia, o maior lucro possível com uma compra e uma venda (a compra antes da venda). `[7,1,5,3,6,4]` → 5. Em O(n).

---

## B. Planejamento (1h30)
1. **Crie o repositório novo** no GitHub: `devSelso/financas` (público, com README). Clone **fora** da pasta da mentoria.
2. Em `docs/PLANEJAMENTO.md` (no repo novo), escreva:
   - **Requisitos funcionais:** cadastro e login; CRUD de transações (tipo receita/despesa, valor, categoria, data, descrição); filtros (período, tipo, categoria); resumo (saldo, total de receitas, total de despesas); gráfico de despesas por categoria.
   - **Requisitos não funcionais:** cada usuário só vê os próprios dados; senhas com hash; validação no back; responsivo; deploy.
   - **Fora do escopo** (importante saber dizer não): contas bancárias múltiplas, metas, importação de extrato... (ideias para depois).
3. **Modelagem do banco** (desenhe as tabelas, com tipos e constraints):
   - `usuarios`;
   - `categorias`: fixas para todos ou cada usuário cria as suas? **Decida e justifique** no documento;
   - `transacoes`: qual tipo para o valor? Como representar receita/despesa (`enum`? valor negativo? coluna `tipo`?). Justifique.
4. **Contrato da API:** liste todas as rotas (método, caminho, corpo, resposta, status codes). Ex.: `GET /transacoes?inicio=2026-12-01&fim=2026-12-31&tipo=despesa&categoriaId=3`, `GET /resumo?mes=2026-12`.
5. **Telas:** login, registro, dashboard (resumo + gráfico), lista de transações com filtros, formulário de nova/editar transação. Rascunho em papel ou texto.
6. **Estrutura do repositório:**
   ```
   financas/
   ├── api/            (ASP.NET Core)
   ├── api.Tests/      (xUnit)
   ├── web/            (React + Vite + TS)
   ├── docs/
   └── README.md
   ```
Revise o planejamento com o mentor **antes** de codar.

---

## C. Base do back-end (1h)
- `dotnet new webapi -o api`, EF Core + Npgsql, banco `financas` local, user-secrets.
- Entidades, `DbContext`, migration inicial.
- Auth (registrar/login com bcrypt + JWT). Reaproveite **as ideias** da Semana 3, mas reescreva (não copie e cole: você precisa saber explicar cada linha).
- `.gitignore` (`dotnet new gitignore`) **antes** do primeiro commit.
- Commits pequenos e frequentes, com Conventional Commits.

---

## D. Fechamento (15 min)
- Explique em voz alta as decisões de modelagem (tipo do valor, categorias, receita/despesa).
- Atualize o `PROGRESSO.md` (da mentoria) com o link do repositório.
