# Dia 13 – Exercícios

## Revisão (15 min, sem consulta)
JOIN, GROUP BY/HAVING, normalização, N:N.

---

## A. Lógica em C# (1h) – leia antes a Parte A
Projeto: `semana-3/dia-13/logica`.
1. **Calculadora RPN:** avalie expressões em notação polonesa reversa (`"3 4 + 2 *"` → 14). Trate a divisão por zero e expressões inválidas (`"3 +"`).
2. **Simulação de fila de impressão:** documentos chegam com um número de páginas; a impressora imprime 1 página por segundo. Mostre, segundo a segundo, o que está sendo impresso e quantos documentos esperam.
3. **Histórico do navegador:** implemente `Visitar(url)`, `Voltar()` e `Avancar()` usando **duas pilhas**. Visitar uma página nova apaga o "avançar".

---

## B. Prática do conteúdo (2h30) – leia antes a Parte B
Resumo no `notas.md`. Projeto `semana-3/dia-13/api-loja`, usando o **banco da loja** de ontem como referência (crie um banco novo `loja_ef`):
1. Entidades `Categoria` e `Produto`, `LojaDbContext`, connection string nos **user-secrets**.
2. Migration inicial e `database update`. Abra o banco e confira as tabelas geradas.
3. CRUD de produtos com **DTOs** de entrada e saída (a saída mostra o **nome** da categoria).
4. Separe em camadas: endpoints → `ProdutoService` → `LojaDbContext`.
5. Validação: nome obrigatório (2 a 100), preço > 0, a categoria precisa existir (regra no service → 400 ou 422?).
6. `AddProblemDetails` + `UseExceptionHandler`. Force um erro (`throw`) num endpoint de teste e veja o que o cliente recebe.
7. Ative o log de SQL e observe o SQL gerado por `Where`, `Include`, `FindAsync` e `SaveChangesAsync`. Provoque um **N+1** de propósito e depois corrija.
8. Adicione o campo `Estoque` na entidade → nova migration → update. Abra a migration e entenda o `Up` e o `Down`.

---

## C. Projeto da semana (1h) – API de tarefas (parte 2: PostgreSQL)
- Crie uma implementação de `ITarefaRepositorio` com **EF Core** e troque o registro na DI (Scoped). **Os endpoints não devem mudar.** Se precisaram mudar, por quê?
- Crie um `TarefaService` com as regras de negócio. DTOs: `CriarTarefaRequest`, `AtualizarTarefaRequest`, `TarefaResponse`.
- Validação com DataAnnotations; erros em ProblemDetails.
- Connection string nos user-secrets; **nenhuma senha no Git** (confira com `git status` e `git diff` antes do commit).
- Por enquanto, sem usuário: as tarefas são globais. Amanhã cada tarefa passa a ter dono.

---

## D. Fechamento (15 min) – em voz alta
1. "O que é um ORM? Quais as vantagens e os cuidados?"
2. "O que é o problema N+1 e como você resolve?"
3. "Por que usar DTOs?"
4. "Como você organiza as camadas de uma API? Onde fica a regra de negócio?"
5. "Onde você guarda a connection string?"
