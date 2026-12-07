# Dia 15 (sexta) – Revisão + testes + ligar o front

## 1. Revisão da semana sem consulta (1h, no lugar da lógica)
Responda no `notas.md` e confira com o mentor:
1. Desenhe as rotas REST de um recurso "pedidos", com os status codes.
2. Middleware: o que é? Por que `UseAuthentication` vem antes de `UseAuthorization`?
3. Singleton, Scoped e Transient. Por que o `DbContext` é Scoped?
4. INNER vs LEFT JOIN; WHERE vs HAVING; escreva de cabeça: "total gasto por cliente".
5. O que é N+1?
6. Por que DTO?
7. bcrypt: salt e custo. Por que não SHA-256?
8. JWT: as 3 partes; dá para ler o payload? O que garante a assinatura?
9. IDOR: o que é e como evitar.
10. CORS: o que é o preflight? CORS protege contra o curl?
11. Mostre um SQL injection e a correção.

**Refazer:** 2 exercícios da semana escolhidos pelo mentor a partir do `PROGRESSO.md`.

---

## 2. Conteúdo (1h30) – leia `leitura.md`
Resumo no `notas.md`. Na `api-tarefas`:
1. Projeto `api-tarefas.Tests` com xUnit.
2. **Unitários** do `TarefaService` com um repositório falso: criar com título válido, título vazio, título com 101 caracteres, concluir uma tarefa inexistente, concluir a tarefa de outro usuário.
3. **Integração** com `WebApplicationFactory`, num banco de teste separado:
   - `GET /tarefas` sem token → 401;
   - registrar → login → criar → listar (fluxo completo);
   - **IDOR:** o usuário A não consegue ver a tarefa do B.
4. Todos os testes passando com `dotnet test`. Quebre uma regra de propósito no service e veja qual teste falha.

---

## 3. Projeto da semana (1h30) – o to-do React usando a API
Copie `semana-2/todo-react` para `semana-3/todo-react-api` (assim o deploy da Semana 2 continua funcionando).
- `VITE_API_URL` no `.env.local` (e o `.env.local` no `.gitignore`).
- Páginas `/login` e `/registrar`; após o login, guardar o token.
- Rota protegida: sem token → `/login`.
- O CRUD de tarefas agora vai na **API** (sai o `localStorage` para as tarefas).
- Uma função `api()` centralizada; 401 → deslogar.
- Botão "Sair".
- Loading e erro em todas as chamadas.
- Teste ponta a ponta: dois usuários em duas abas anônimas, cada um vendo só as suas tarefas.

---

## 4. Extra: projetos do trabalho (30 min)
Abra [projetos-trabalho.md](../projetos-trabalho.md): login e RLS no Gradatim.

## 5. Fechamento (15 min)
- Apresente a API de tarefas como em entrevista: arquitetura, autenticação, como garantiu o isolamento entre usuários, testes.
- `PROGRESSO.md`, commit e push.
