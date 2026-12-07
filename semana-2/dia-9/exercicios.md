# Dia 9 – Exercícios

## Revisão (15 min, sem consulta)
Event loop, Promise, `response.ok`, tipos em TS.

---

## A. Lógica em C# (1h) – leia antes a Parte A
Projeto: `semana-2/dia-9/logica`. Todos **in place** (sem criar outro array) e em O(n).
1. **Inverter array no lugar:** `[1,2,3,4,5]` → `[5,4,3,2,1]`.
2. **Mover zeros para o fim:** `[0,1,0,3,12]` → `[1,3,12,0,0]`, mantendo a ordem dos não-zeros.
3. **Par com soma alvo (array ordenado):** `[1,3,4,6,8,11]`, alvo 10 → `(4, 6)`. Compare com o Two Sum do Dia 4: por que aqui dá para fazer sem `Dictionary`?

---

## B. Prática do conteúdo (2h30) – leia antes a Parte B
Resumo no `notas.md`. Projeto: `semana-2/dia-9/pratica` (Vite `react-ts`).

1. **Componentes e props:** `CartaoPerfil` (nome, cargo, foto, lista de habilidades). Renderize 3 perfis a partir de um **array**, com `map` e `key`.
2. **Contador:** +1, −1, zerar e um "passo" escolhido num `<select>`. O botão −1 fica desabilitado quando o valor é 0.
3. **Lista filtrável:** um array fixo de 20 nomes e um input de busca que filtra em tempo real. Mostre "Nenhum resultado" quando vazio. Pense: o resultado filtrado precisa ser **estado** ou pode ser **calculado** a partir do estado?
4. **Formulário de cadastro:** nome, e-mail e idade, controlados. Validação ao enviar (mensagens de erro embaixo de cada campo); ao salvar, adicione o cadastro numa tabela abaixo do form.
5. **Lifting state up:** separe o exercício 4 em `FormCadastro` e `TabelaCadastros`, com o estado no `App`.

---

## C. Projeto da semana (1h) – to-do em React
`npm create vite@latest todo-react -- --template react-ts` em `semana-2/`.
- Componentes: `App`, `TarefaForm`, `TarefaLista`, `TarefaItem`, `Filtros`.
- Mesmas funções do to-do puro: adicionar, concluir, remover, filtrar, contador de pendentes.
- `type Tarefa` compartilhado (num arquivo `src/types.ts`).
- Reaproveite o CSS do to-do puro (Tailwind fica para amanhã).
- **Compare** no `notas.md`: o que ficou mais fácil e o que ficou mais difícil em relação à versão com `render()` manual?

---

## D. Fechamento (15 min) – em voz alta
1. "Qual a diferença entre props e estado?"
2. "Por que não posso fazer `tarefas.push(nova)` no estado?"
3. "Para que serve a `key` numa lista?"
