# Dia 3 – Exercícios

Projetos: `semana-1/dia-3/logica` e `semana-1/dia-3/pratica`.

## Revisão (15 min, sem consulta)
Perguntas sobre o Dia 2: `decimal` vs `double`, `TryParse`, `null`/`??`, `switch`.

---

## A. Lógica (1h) – leia antes a Parte A
Resolva **com recursão** (nada de `for`/`while`):
1. **Fatorial:** `Fatorial(5)` → 120 (5 × 4 × 3 × 2 × 1). Qual é o caso base? E o que acontece com `Fatorial(-1)`? Proteja o método.
2. **Fibonacci:** `Fib(n)` devolve o n-ésimo número da sequência 0, 1, 1, 2, 3, 5, 8, 13... (`Fib(0)=0`, `Fib(1)=1`, e cada um é a soma dos dois anteriores).
   - Rode `Fib(40)` e depois `Fib(45)`. Por que demora tanto? Desenhe a árvore de chamadas de `Fib(5)` e conte quantas vezes `Fib(2)` é calculado.
   - Bônus: faça uma versão com laço e compare o tempo.
3. **Palíndromo recursivo:** `EhPalindromo("arara")` → true. Pense: compare as pontas e chame para "o meio".

---

## B. Prática do conteúdo (2h30) – leia antes a Parte B
Resumo no `notas.md`. Depois:

1. **Métodos utilitários:** crie e teste `EhPar(int)`, `Maior(int, int, int)`, `ContarVogais(string)` (reaproveite o Dia 1!) e `Formatar(decimal valor, string moeda = "R$")`.
2. **Valor vs referência:** escreva um programa que **prove** a diferença: um método que tenta alterar um `int` e outro que altera um item de um array. Escreva nos comentários o que você esperava antes de rodar.
3. **Closure:** crie `CriarContador(int passo)` que devolve uma `Func<int>`; cada chamada soma `passo`. Crie dois contadores (passo 1 e passo 10) e mostre que um não interfere no outro. Explique por quê no `notas.md`.
4. **Classe `ContaBancaria`:** em arquivo próprio (`ContaBancaria.cs`), com:
   - `Titular`, `Saldo` (só leitura de fora), `Depositar(decimal)`, `Sacar(decimal)`;
   - não aceitar valores ≤ 0; não sacar mais que o saldo (lance exceção);
   - no `Program.cs`, use `try/catch` para mostrar a mensagem de erro de um saque inválido sem quebrar o programa.
   - Bônus: guarde um **extrato** (lista de textos) das operações. (Pode olhar `List<string>` na doc; amanhã a gente aprofunda.)

---

## C. Projeto da semana (1h) – CLI de tarefas
- Crie a classe `Tarefa` (arquivo `Tarefa.cs`) com `Id`, `Titulo`, `Concluida` e `CriadaEm` (`DateTime`).
- Construtor que exige o título e **não aceita título vazio**.
- Método `Concluir()`.
- Separe cada opção do menu num método (`Adicionar()`, `Listar()`...). O `switch` só chama os métodos.
- Por enquanto, guarde as tarefas num array de tamanho fixo (ex.: 10) e um contador. Amanhã vamos trocar por `List<T>` e você vai sentir a diferença.

---

## D. Fechamento (15 min) – em voz alta
1. "O que é recursão? Qual o risco dela?"
2. "Qual a diferença entre tipo de valor e tipo de referência no C#?"
3. "O que é encapsulamento? Dê um exemplo do seu código de hoje."
