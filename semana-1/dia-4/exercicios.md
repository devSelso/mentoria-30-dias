# Dia 4 – Exercícios

Projetos: `semana-1/dia-4/logica` e `semana-1/dia-4/pratica`.

## Revisão (15 min, sem consulta)
Perguntas sobre o Dia 3: recursão/caso base, valor vs referência, closure, encapsulamento.

---

## A. Lógica (1h) – leia antes a Parte A e as seções 3 a 6 da Parte B
Para cada exercício, escreva num comentário **o Big O da sua solução**.

1. **Two Sum (clássico de entrevista):** dado `int[] nums` e um `alvo`, devolva os **índices** dos dois números que somam o alvo.
   - `nums = [2, 7, 11, 15]`, `alvo = 9` → `[0, 1]`
   - Versão 1: com dois laços. Qual o Big O?
   - Versão 2: em **O(n)**, com um `Dictionary`. Pista: para cada número, que outro número você precisa ter visto antes?
2. **Parênteses balanceados:** diga se uma string com `()[]{}` está balanceada.
   - `"([]{})"` → true · `"([)]"` → false · `"(("` → false
   - Pista: que estrutura "lembra" o último que abriu?
3. **Primeiro caractere que não se repete:** `"aabbcdc"` → `'d'`. Faça em O(n). Pista: duas passadas.

Bônus: **remover duplicados** de uma lista mantendo a ordem (`[3, 1, 3, 2, 1]` → `[3, 1, 2]`).

---

## B. Prática do conteúdo (2h30) – leia antes a Parte B
Resumo no `notas.md` (inclua a tabela de custos com suas palavras). Depois, use esta lista:

```csharp
var vendas = new List<(string Vendedor, string Produto, decimal Valor, DateTime Data)>
{
    ("Ana",  "Mouse",   80m,  new DateTime(2026, 11, 2)),
    ("Bia",  "Monitor", 900m, new DateTime(2026, 11, 5)),
    ("Ana",  "Teclado", 150m, new DateTime(2026, 11, 9)),
    ("Caio", "Mouse",   80m,  new DateTime(2026, 12, 1)),
    ("Bia",  "Headset", 220m, new DateTime(2026, 12, 3)),
    ("Ana",  "Monitor", 900m, new DateTime(2026, 12, 4)),
};
```
Com **LINQ**, responda:
1. Total vendido.
2. Vendas acima de R$ 200, ordenadas da maior para a menor.
3. Só os nomes dos produtos vendidos, sem repetição.
4. Total por vendedor (GroupBy), do maior para o menor.
5. O produto mais vendido em quantidade.
6. Existe alguma venda de "Webcam"? (`Any`)
7. Total de dezembro de 2026.
8. Refaça o item 4 **sem LINQ**, com `Dictionary` e `foreach`. Qual ficou mais legível?

Depois:
9. **Fila de atendimento:** simule um banco com `Queue<string>`: chegam 5 clientes e o caixa atende um a um, mostrando quem foi atendido e quantos faltam.
10. **Desfazer:** com `Stack<string>`, simule um editor: o usuário digita palavras e, ao digitar `desfazer`, a última palavra é removida. Mostre o texto atual a cada passo.

---

## C. Projeto da semana (1h) – CLI de tarefas
- Troque o array fixo por `List<Tarefa>`.
- Implemente **de verdade**: adicionar, listar (mostrando `[x]` ou `[ ]`), concluir por id e remover por id.
- Id não encontrado → mensagem amigável (use `FirstOrDefault` e trate o `null`).
- Bônus: opção "listar pendentes" com LINQ.

---

## D. Fechamento (15 min) – em voz alta
1. "Qual a diferença entre `List` e `Dictionary`? Quando usar cada um?"
2. "O que é Big O? Qual o Big O da sua solução do Two Sum e como você melhorou?"
3. "Pilha e fila: diferença e um uso real de cada."
