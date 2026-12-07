# Dia 8 – Exercícios

## Revisão (15 min, sem consulta)
JS vs C#, `===`, `map/filter/reduce`, Grid vs Flexbox, DOM e XSS.

---

## A. Lógica em C# (1h) – leia antes a Parte A
Projeto: `semana-2/dia-8/logica`.
1. **Busca binária iterativa:** devolva o índice do valor, ou −1 se não existir. Teste: primeiro elemento, último, meio, inexistente, array vazio.
2. **Bubble sort:** implemente e conte quantas trocas foram feitas. Otimização: pare se uma passada inteira não fizer nenhuma troca. Qual o melhor caso (lista já ordenada) com essa otimização?
3. **Comparando:** gere um array com 100.000 números aleatórios (`Random.Shared.Next()`) e meça com `System.Diagnostics.Stopwatch` o tempo do seu bubble sort contra o `Array.Sort`. Anote os tempos e explique com Big O.

Bônus: busca binária **recursiva**.

---

## B. Prática do conteúdo (2h30) – leia antes a Parte B
Resumo no `notas.md`.

1. **Event loop:** preveja a ordem de saída e depois rode com `node`:
   ```js
   console.log("A");
   setTimeout(() => console.log("B"), 0);
   Promise.resolve().then(() => console.log("C"));
   setTimeout(() => console.log("D"), 10);
   (async () => { console.log("E"); await null; console.log("F"); })();
   console.log("G");
   ```
   Explique cada linha no `notas.md`.
2. **Buscador de CEP (TS + Vite):** `npm create vite@latest buscador-cep -- --template vanilla-ts` em `semana-2/dia-8/`.
   - Input com label + botão.
   - Validar o formato (8 dígitos; aceitar "01001-000" também) **antes** de chamar a API.
   - Mostrar "Carregando..." durante a requisição.
   - Mostrar o endereço, ou uma mensagem para CEP inexistente (a ViaCEP devolve 200 com `{ "erro": true }`: lembra do Dia 1?) e para erro de rede.
   - Tipar a resposta com um `type`.
3. **Promise.all:** com a API do GitHub (`https://api.github.com/users/devSelso` e `.../users/devSelso/repos`), busque as duas em paralelo e mostre o nome, o avatar e a lista de repositórios.
4. **POST:** envie uma tarefa para `https://jsonplaceholder.typicode.com/todos` e mostre o status e o corpo da resposta.

---

## C. Projeto da semana (1h) – to-do em JS puro (parte 3: TS + API)
- Migre o to-do para **TypeScript** (projeto Vite `vanilla-ts` em `semana-2/todo-vanilla-ts/`, reaproveitando o HTML e o CSS).
- Crie `type Tarefa` e `type Filtro`; tipe todas as funções.
- Na primeira vez (`localStorage` vazio), carregue 5 tarefas iniciais de `https://jsonplaceholder.typicode.com/todos?_limit=5` com async/await, convertendo para o seu formato.
- Mostre loading e erro.

---

## D. Fechamento (15 min) – em voz alta
1. "Explique o event loop."
2. "Qual a diferença entre `.then` e `async/await`? E como você trata erro?"
3. "Por que usar TypeScript? Ele garante que o dado da API está certo?"
