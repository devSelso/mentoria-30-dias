# Dia 2 – Exercícios

Projeto: `dotnet new console -o semana-1/dia-2/logica` (e outro `pratica` para a parte B).

## Revisão (15 min, sem consulta)
O mentor faz 2–3 perguntas sobre o Dia 1 (HTTP, status codes, Git, `%`).

---

## A. Lógica (1h) – leia antes a Parte A da leitura
1. **Tabuada:** leia um número N e mostre a tabuada de 1 a 10 dele. Depois, com laço aninhado, mostre as tabuadas **completas de 1 a 10**, uma abaixo da outra.
2. **Número primo:** leia N e diga se ele é primo (só é divisível por 1 e por ele mesmo).
   - Pense: precisa testar todos os divisores até N? Quando dá para parar mais cedo? (`break`)
   - Teste com: 1, 2, 9, 17, 97, 100.
3. **Inverter dígitos:** leia um inteiro (ex.: 1234) e mostre-o invertido (4321) **sem converter para string**. Use `%` e `/`.
   - Bônus: diga se o número é um **palíndromo** (igual de trás para frente, como 1221).

Bônus: **FizzBuzz** (clássico de entrevista). De 1 a 100: múltiplos de 3 → "Fizz", de 5 → "Buzz", de ambos → "FizzBuzz", os outros → o número.

---

## B. Prática do conteúdo (2h30) – leia antes a Parte B
Resumo da Parte B no `notas.md`, com suas palavras. Depois:

1. **Calculadora segura:** leia dois números e uma operação (`+ - * /`). Use `TryParse` (se a entrada for inválida, avise e peça de novo) e `switch`. Trate a divisão por zero.
2. **Caixa de lanchonete:** leia o preço de 3 itens e o valor pago. Mostre o total e o troco com 2 casas decimais. Use o tipo certo para dinheiro. Se o valor pago for insuficiente, mostre quanto falta.
   - Dica de formatação: `{valor:C}` (moeda) ou `{valor:F2}` (2 casas).
3. **Classificador de IMC:** leia peso e altura e mostre o IMC e a classificação (abaixo do peso < 18.5; normal até 24.9; sobrepeso até 29.9; obesidade ≥ 30). Faça uma versão com `if/else if` e outra com **switch expression**.
4. **Experimento:** rode `Console.WriteLine(0.1 + 0.2);` e `Console.WriteLine(0.1m + 0.2m);`. Explique a diferença no `notas.md`.
5. **Validador de senha:** leia uma senha e diga se ela é forte: pelo menos 8 caracteres, uma letra maiúscula e um número. Percorra a string com `foreach`. (Pesquise na doc: `char.IsUpper`, `char.IsDigit`.)

---

## C. Projeto da semana (1h) – CLI de tarefas
```powershell
dotnet new console -o semana-1/cli-tarefas
```
Hoje: o **menu**.
- Mostrar as opções (1 Adicionar, 2 Listar, 3 Concluir, 4 Remover, 0 Sair).
- Ler a opção e repetir o menu até o usuário escolher 0 (`do-while` + `switch`).
- Cada opção, por enquanto, só mostra uma mensagem ("Adicionar: em breve").
- Opção inválida → mensagem de erro, sem quebrar o programa.

---

## D. Fechamento (15 min) – em voz alta
1. "Que tipo você usaria para guardar o saldo de uma conta? Por quê?"
2. "Qual a diferença entre `int.Parse` e `int.TryParse`?"
3. "O que é tipagem estática? `var` torna o C# dinâmico?"
