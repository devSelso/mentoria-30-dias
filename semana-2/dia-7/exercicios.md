# Dia 7 – Exercícios

## Revisão (15 min, sem consulta)
HTML semântico, labels, box model, Flexbox.

---

## A. Lógica em C# (1h) – leia antes a Parte A
Projeto: `semana-2/dia-7/logica`.
1. **Segundo maior:** encontre o segundo maior número de um array numa **única passada**, sem ordenar. `[5, 1, 9, 7, 9]` → 7. (Cuidado com os repetidos!)
2. **Rotacionar:** rotacione um array k posições para a direita. `[1,2,3,4,5]`, k = 2 → `[4,5,1,2,3]`. E se k for maior que o tamanho?
3. **Mesclar ordenados:** junte dois arrays já ordenados num terceiro ordenado, em O(n + m), **sem** usar `Sort`. `[1,4,7]` + `[2,3,8]` → `[1,2,3,4,7,8]`.

Bônus: refaça o exercício 2 em JS.

---

## B. Prática do conteúdo (2h30) – leia antes a Parte B
Resumo no `notas.md` (inclua a tabela C# × JS com suas palavras).

1. **JS no terminal** (`semana-2/dia-7/js/`): com o array de vendas abaixo, refaça em JS os itens 1, 2, 4 e 7 do Dia 4 (que você fez com LINQ).
   ```js
   const vendas = [
     { vendedor: "Ana",  produto: "Mouse",   valor: 80,  data: "2026-11-02" },
     { vendedor: "Bia",  produto: "Monitor", valor: 900, data: "2026-11-05" },
     { vendedor: "Ana",  produto: "Teclado", valor: 150, data: "2026-11-09" },
     { vendedor: "Caio", produto: "Mouse",   valor: 80,  data: "2026-12-01" },
     { vendedor: "Bia",  produto: "Headset", valor: 220, data: "2026-12-03" },
     { vendedor: "Ana",  produto: "Monitor", valor: 900, data: "2026-12-04" },
   ];
   ```
2. **Pegadinhas de JS:** preveja e depois rode: `"5" + 3`, `"5" - 3`, `[] == false`, `null == undefined`, `null === undefined`, `typeof null`, `0.1 + 0.2`. Explique cada uma no `notas.md`.
3. **Grid:** uma galeria de 12 cards (pode ser `div` com cor) com `auto-fit` + `minmax`. Redimensione a janela e observe.
4. **Layout de página com Grid:** header no topo, sidebar à esquerda, conteúdo, footer. No celular (mobile first), tudo empilhado; a partir de 768px, a sidebar ao lado.
5. **Contador no DOM:** um número na tela e botões +1, −1 e zerar. Não pode ficar negativo.
6. **Lista de compras:** input + botão adicionar; clicar num item o marca como comprado (`classList.toggle`); botão remover com **delegação de eventos**.

---

## C. Projeto da semana (1h) – to-do em JS puro (parte 2: funcionando)
Em `semana-2/todo-vanilla/`, crie `app.js`:
- Apague as tarefas fixas do HTML: agora a lista é desenhada pelo JS a partir de um **array de objetos** (`{ id, titulo, concluida }`).
- Adicionar (sem aceitar texto vazio), concluir (checkbox), remover (delegação).
- Contador "X pendentes".
- Filtros: todas / pendentes / concluídas.
- Salvar e carregar do `localStorage`.
- Responsivo (mobile first).

Dica de arquitetura: tenha **uma** função `render()` que apaga a lista e redesenha tudo a partir do array. Toda ação altera o array e chama `render()`. (No Dia 9 você vai ver que o React faz exatamente isso por você.)

---

## D. Fechamento (15 min) – em voz alta
1. "Qual a diferença entre `==` e `===`? E entre `let`, `const` e `var`?"
2. "Flexbox ou Grid: quando usar cada um?"
3. "O que é o DOM? Por que `innerHTML` com dado do usuário é perigoso?"
