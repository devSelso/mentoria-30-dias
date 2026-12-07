# Dia 1 – Leitura: lógica de programação em C#

Tempo: ~20 min. Leia, **digite os exemplos** (não copie e cole) e rode. Depois vá para `exercicios.md`.
Os exemplos são parecidos com os exercícios, mas não são a resposta.

---

## 0. Criando e rodando um programa C#

No terminal, **na pasta da mentoria** (confira o prompt!):

```powershell
dotnet new console -o semana-1/dia-1/playground
cd semana-1/dia-1/playground
dotnet run
```

- `dotnet new console` cria um projeto de console. `-o` diz a pasta.
- Dentro dela, o arquivo que importa é o **`Program.cs`**. É ali que você escreve.
- `dotnet run` compila e executa. Rode de novo sempre que mudar o código.

O `Program.cs` vem assim:
```csharp
Console.WriteLine("Hello, World!");
```
Isso é um programa completo. O C# moderno deixa escrever o código direto no arquivo, sem `class` nem `Main` (o nome disso é *top-level statements*; a gente vê classes no Dia 3).

---

## 1. Algoritmo: entrada → processamento → saída

Antes de digitar código, responda:
1. O que eu **recebo**? (entrada)
2. O que eu **devolvo**? (saída)
3. Quais passos levam de um ao outro?

```csharp
Console.Write("Digite um número: ");        // saída: mostra uma mensagem
int numero = int.Parse(Console.ReadLine()!); // entrada: lê o que a pessoa digitou
int resultado = numero * 2;                   // processamento
Console.WriteLine($"O dobro é {resultado}");  // saída
```

- `Console.ReadLine()` lê o que foi digitado **como texto** (`string`).
- `int.Parse(...)` converte esse texto em número inteiro. Se digitarem "abc", o programa quebra (tratamos isso mais para frente).
- O `!` no final diz ao compilador "confia, não vai ser nulo". Por enquanto, só coloque.
- `$"... {variavel}"` é **interpolação**: coloca o valor da variável dentro do texto.

---

## 2. Variáveis e tipos

C# é **fortemente tipado**: toda variável tem um tipo, e ele não muda.

```csharp
int idade = 23;            // número inteiro
double altura = 1.78;      // número com casas decimais
string nome = "Selso";     // texto (aspas duplas)
char inicial = 'S';        // UM caractere (aspas simples)
bool estuda = true;        // verdadeiro ou falso

idade = idade + 1;         // agora vale 24
idade += 1;                // atalho: o mesmo que idade = idade + 1 → 25
idade++;                   // atalho para somar 1 → 26
```

Leia `idade = idade + 1` assim: "pega o valor atual de `idade`, soma 1 e guarda de volta em `idade`".
**Em C#, um `=` sozinho é atribuição** (guardar valor). Não é comparação.

```csharp
idade = "vinte";  // ERRO de compilação: idade é int, não aceita string
```

---

## 3. Operadores

### Aritméticos
| Operador | Significado | Exemplo | Resultado |
|---|---|---|---|
| `+` | soma | `7 + 2` | `9` |
| `-` | subtração | `7 - 2` | `5` |
| `*` | multiplicação | `7 * 2` | `14` |
| `/` | divisão | `7 / 2` | **`3`** (!) |
| `/` | divisão | `7.0 / 2` | `3.5` |
| `%` | **resto** da divisão | `7 % 2` | `1` |

⚠️ **Divisão entre dois `int` corta as casas decimais.** `7 / 2` dá `3`, não `3.5`. Se um dos lados for `double`, aí dá `3.5`. Isso cai em entrevista e causa bug de verdade.

### O operador `%` (resto) — o mais importante de hoje
Ele responde: "na divisão, quanto sobrou?"

```csharp
Console.WriteLine(10 % 3);  // 1   (10 = 3*3 + 1)
Console.WriteLine(9 % 3);   // 0   (9 = 3*3 + 0)
Console.WriteLine(15 % 5);  // 0
Console.WriteLine(16 % 5);  // 1
```

**Regra:** se `a % b == 0`, então `a` é divisível por `b` (divisão exata).

### Comparação (o resultado é sempre `bool`)
| Operador | Significado | Exemplo | Resultado |
|---|---|---|---|
| `==` | igual | `5 == 5` | `true` |
| `!=` | diferente | `5 != 3` | `true` |
| `>` / `<` | maior / menor | `5 > 3` | `true` |
| `>=` / `<=` | maior ou igual / menor ou igual | `5 >= 5` | `true` |

⚠️ `=` guarda valor; `==` compara. Confundir os dois é um erro clássico.

### Lógicos (combinam `bool`)
| Operador | Nome | Quando é `true` |
|---|---|---|
| `&&` | E | só se **os dois** lados forem `true` |
| `\|\|` | OU | se **pelo menos um** lado for `true` (ou os dois) |
| `!` | NÃO | inverte: `!true` é `false` |

```csharp
int idade = 20;
bool temCarteira = false;

Console.WriteLine(idade >= 18 && temCarteira);  // false (só um é true)
Console.WriteLine(idade >= 18 || temCarteira);  // true  (pelo menos um é true)
Console.WriteLine(!temCarteira);                // true
```

---

## 4. Condicionais: `if`, `else if`, `else`

```csharp
int temperatura = 30;

if (temperatura > 30)
{
    Console.WriteLine("quente");
}
else if (temperatura < 15)
{
    Console.WriteLine("frio");
}
else
{
    Console.WriteLine("agradável");
}
```

- A condição vai entre **parênteses** e precisa ser um `bool`.
- O bloco vai entre **chaves** `{ }`.
- **A ordem importa:** o C# testa de cima para baixo e executa **só o primeiro** bloco cujo teste for `true`. Os outros são pulados. Se existe um caso especial, ele costuma vir primeiro.

👉 Pense: com `temperatura = 30`, o que aparece? Rode e confira.

---

## 5. Laços (repetição)

### `for` – quando você sabe quantas vezes vai repetir
```csharp
for (int i = 1; i <= 5; i++)
{
    Console.WriteLine(i);
}
// 1 2 3 4 5
```
As 3 partes do `for (início; condição; passo)`:
1. `int i = 1` → roda **uma vez**, no começo
2. `i <= 5` → testada **antes de cada volta**; se for `false`, o laço para
3. `i++` → roda **depois de cada volta**

### `while` – repete enquanto a condição for verdadeira
```csharp
int saldo = 100;
while (saldo > 0)
{
    saldo -= 30;
    Console.WriteLine(saldo);
}
// 70 40 10 -20
```
👉 Por que aparece `-20`? Faça o teste de mesa (seção 8) e descubra.

### `foreach` – percorre cada item de uma coleção
```csharp
int[] notas = { 8, 5, 9, 6, 7 };
foreach (int nota in notas)
{
    Console.WriteLine(nota);
}
```

---

## 6. Dois padrões que você vai usar o tempo todo

### Contador – conta quantas vezes algo aconteceu (soma **1**)
```csharp
int[] notas = { 8, 5, 9, 6, 7 };
int aprovados = 0;                 // começa ANTES do laço

foreach (int nota in notas)
{
    if (nota >= 7)
    {
        aprovados++;               // soma 1
    }
}
Console.WriteLine($"Aprovados: {aprovados}");  // 3
```

### Acumulador – junta valores (soma **o próprio valor**)
```csharp
double[] precos = { 10.0, 5.5, 20.0 };
double total = 0;                  // começa ANTES do laço

foreach (double preco in precos)
{
    total += preco;                // soma o valor
}
Console.WriteLine($"Total: {total}");  // 35.5
```

A diferença está no que você soma: 1 (contador) ou o valor (acumulador). Os dois são criados **antes** do laço. Se fossem criados dentro, voltariam a 0 em toda volta.

---

## 7. Texto: `string` é uma sequência de `char`

```csharp
string palavra = "CASA";

foreach (char letra in palavra)
{
    Console.WriteLine(letra);
}
// C  A  S  A
```

- `string` usa aspas duplas (`"A"`); `char` usa aspas simples (`'A'`).
- Para o computador, `'a'`, `'A'` e `'á'` são caracteres **diferentes**.
- Métodos úteis:
```csharp
"Olá".ToLower();     // "olá"
"Olá".ToUpper();     // "OLÁ"
"Olá".Length;        // 3
"aeiou".Contains('e'); // true  → "esse texto contém este caractere?"
```

---

## 8. Teste de mesa
Antes de dizer que o código está certo, execute-o **no papel** e anote as variáveis a cada volta. Exemplo do acumulador:

| volta | preco | total |
|---|---|---|
| início | – | 0 |
| 1 | 10.0 | 10.0 |
| 2 | 5.5 | 15.5 |
| 3 | 20.0 | 35.5 |

Em entrevista técnica, explicar o código passo a passo em voz alta é exatamente isso.

---

## Checklist (responda de cabeça antes dos exercícios)
- [ ] Quanto dá `10 % 4` e `7 / 2` em C#? Por quê?
- [ ] Qual a diferença entre `=` e `==`?
- [ ] Qual a diferença entre `&&` e `||`?
- [ ] Por que a ordem dos `if / else if` importa?
- [ ] Qual a diferença entre contador e acumulador, e por que os dois ficam fora do laço?
- [ ] Qual a diferença entre `"A"` e `'A'`?

Agora abra `exercicios.md`.
