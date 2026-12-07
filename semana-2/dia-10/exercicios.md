# Dia 10 (sexta) – Revisão + aplicação no projeto

## 1. Revisão da semana sem consulta (1h, no lugar da lógica)
Responda no `notas.md` e confira com o mentor:
1. Por que usar HTML semântico? Cite 4 tags e quando usar cada uma.
2. Box model e `border-box`.
3. `justify-content` vs `align-items`. Flexbox vs Grid.
4. `==` vs `===`; `let` vs `const`; truthy e falsy.
5. Por que `innerHTML` com dado do usuário é perigoso?
6. Delegação de eventos: o que é e por que usar?
7. Explique o event loop e por que `Promise.then` roda antes de `setTimeout(..., 0)`.
8. Por que o `fetch` não cai no `catch` com um 404?
9. Props vs estado. Por que não mutar o estado?
10. Para que serve a `key`?

**Refazer:** o mentor escolhe no `PROGRESSO.md` 2 exercícios em que você travou nesta semana. Refaça do zero.

**Lógica de revisão (C#):** reverter as palavras de uma frase (`"eu amo C#"` → `"C# amo eu"`) e verificar se duas palavras são anagramas (`"amor"` e `"roma"`).

---

## 2. Conteúdo (1h30) – leia `leitura.md`
Resumo no `notas.md`. Mini práticas em `semana-2/dia-10/pratica` (Vite `react-ts`):
1. **useEffect + API:** liste os usuários de `https://jsonplaceholder.typicode.com/users` com loading e erro. Teste o erro trocando a URL por uma inválida.
2. **Busca com dependência:** um input de busca que refaz o fetch de `https://jsonplaceholder.typicode.com/users?username=...` quando o texto muda. Observe no Network quantos requests saem enquanto você digita. Bônus: espere o usuário parar de digitar por 500ms antes de buscar (*debounce*, com `setTimeout` e a função de limpeza).
3. **Router:** página de lista de usuários → clicar abre `/usuarios/:id` com os detalhes (busca por id) → botão voltar.

---

## 3. Projeto da semana (1h30) – to-do React completo + deploy
Em `semana-2/todo-react/`:
- Persistência no `localStorage` com `useEffect`.
- Rotas: `/` (lista), `/tarefas/:id` (detalhe, com data de criação) e `/sobre`; página 404.
- Estilo com **Tailwind**, responsivo.
- Acessível: labels, foco visível, funcionando só com teclado.
- `README.md` do projeto: o que é, stack, como rodar, link do deploy.
- **Deploy na Vercel** (Root Directory = `semana-2/todo-react`) + `vercel.json` com o rewrite.
- Cole o link do deploy no `PROGRESSO.md`.

---

## 4. Extra: projetos do trabalho (30 min)
Abra [projetos-trabalho.md](../projetos-trabalho.md).

## 5. Fechamento (15 min)
- "Me mostra um projeto seu": apresente o to-do como em entrevista (o que é, stack, uma decisão técnica, uma dificuldade e como resolveu).
- `PROGRESSO.md`, commit e push.
