# Dia 2 – Leitura: C# a fundo (tipos, conversões, decisões e repetição)

Tempo: ~45 min. Digite os exemplos num projeto `playground` (`dotnet new console -o semana-1/dia-2/playground`).
Doc oficial de apoio: https://learn.microsoft.com/pt-br/dotnet/csharp/

---

## Parte A – Lógica: trabalhando com dígitos e laços aninhados

### Separando os dígitos de um número (sem virar texto)
Dois operadores fazem a mágica com base 10:
```csharp
int n = 538;
Console.WriteLine(n % 10);   // 8  → o ÚLTIMO dígito
Console.WriteLine(n / 10);   // 53 → o número SEM o último dígito (divisão inteira!)
```
Repetindo isso num `while (n > 0)`, você visita cada dígito, da direita para a esquerda. Faça o teste de mesa com 538.

### Laços aninhados (um laço dentro do outro)
```csharp
for (int linha = 1; linha <= 3; linha++)
{
    for (int coluna = 1; coluna <= 4; coluna++)
    {
        Console.Write("* ");
    }
    Console.WriteLine();   // quebra a linha ao final de cada linha
}
// * * * *
// * * * *
// * * * *
```
O laço de dentro roda **inteiro** a cada volta do laço de fora: 3 × 4 = 12 execuções.

### `break` e `continue`
```csharp
for (int i = 1; i <= 10; i++)
{
    if (i == 3) continue;  // pula o resto DESTA volta e vai para a próxima
    if (i == 6) break;     // sai do laço de vez
    Console.Write(i + " ");
}
// 1 2 4 5
```
`break` é útil quando você já achou a resposta e não precisa continuar procurando.

### `do-while`: executa pelo menos uma vez
```csharp
string? opcao;
do
{
    Console.Write("Digite 'sair' para encerrar: ");
    opcao = Console.ReadLine();
} while (opcao != "sair");
```
Perfeito para **menus**: o menu aparece pelo menos uma vez, e repete até o usuário sair.

---

## Parte B – Conteúdo: o sistema de tipos do C#

### 1. Tipos numéricos: qual usar?
| Tipo | Guarda | Exemplo | Quando usar |
|---|---|---|---|
| `int` | inteiro (±2,1 bilhões) | `42` | contagens, ids, idades |
| `long` | inteiro bem maior | `9_000_000_000L` | ids muito grandes, timestamps |
| `double` | decimal **aproximado** | `1.78` | medidas, cálculos científicos |
| `decimal` | decimal **exato** | `19.90m` | **dinheiro** (sempre!) |

```csharp
Console.WriteLine(0.1 + 0.2);    // 0.30000000000000004 (double é aproximado!)
Console.WriteLine(0.1m + 0.2m);  // 0.3 (decimal é exato)
```
Pergunta clássica de entrevista: **"Que tipo você usa para dinheiro e por quê?"** → `decimal`, porque `double` guarda em binário e não representa exatamente valores como 0.1.

### 2. `var`: o compilador deduz o tipo
```csharp
var idade = 23;        // int
var nome = "Selso";    // string
var preco = 19.90m;    // decimal
// idade = "x";        // ERRO: idade continua sendo int
```
`var` **não** é tipagem dinâmica: o tipo é decidido na compilação e não muda.

### 3. `const`: valores que nunca mudam
```csharp
const double Pi = 3.14159;
const int LimiteTarefas = 100;
```

### 4. Conversões
```csharp
string texto = "42";

int a = int.Parse(texto);          // quebra o programa se o texto não for número
int b = Convert.ToInt32(texto);    // parecido (e trata null como 0)

// O jeito seguro: TryParse
if (int.TryParse(texto, out int numero))
{
    Console.WriteLine($"Deu certo: {numero}");
}
else
{
    Console.WriteLine("Isso não é um número.");
}

double d = 9.8;
int truncado = (int)d;             // "cast": 9 (corta, não arredonda!)
int arredondado = (int)Math.Round(d); // 10
```
`TryParse` devolve `true`/`false` e entrega o número pelo parâmetro `out`. **Use sempre que o dado vier do usuário.**

### 5. `null` e tipos anuláveis
- `null` = "nenhum valor".
- `string?` = "pode ser string ou null". `int?` = "pode ser int ou null".
- `Console.ReadLine()` devolve `string?`, porque pode não haver entrada.

```csharp
string? entrada = Console.ReadLine();
string nomeSeguro = entrada ?? "anônimo";   // ?? = "se for null, use isto"
int tamanho = entrada?.Length ?? 0;         // ?. = "só acessa se não for null"
```

### 6. Mais formas de decidir

**Operador ternário** (um if/else que devolve valor):
```csharp
int idade = 20;
string status = idade >= 18 ? "maior" : "menor";
```

**`switch` (instrução)**, bom para menus:
```csharp
switch (opcao)
{
    case "1":
        Console.WriteLine("Adicionar");
        break;
    case "2":
        Console.WriteLine("Listar");
        break;
    default:
        Console.WriteLine("Opção inválida");
        break;
}
```

**`switch` expression** (C# moderno), que devolve um valor:
```csharp
string dia = numeroDia switch
{
    1 => "domingo",
    7 => "sábado",
    >= 2 and <= 6 => "dia útil",
    _ => "inválido"     // _ = qualquer outro caso
};
```

### 7. Strings: o essencial
```csharp
string s = "  Olá, Mundo  ";
s.Trim();               // "Olá, Mundo" (tira espaços das pontas)
s.ToUpper();            // "  OLÁ, MUNDO  "
s.Contains("Mundo");    // true
s.Replace("Mundo", "C#");
s.Split(',');           // ["  Olá", " Mundo  "]
s.Length;               // 14
s[2];                   // 'O' → acessa um char pelo índice (começa em 0)
string.IsNullOrWhiteSpace(s); // true se for null, vazia ou só espaços
```
**Strings são imutáveis:** `s.ToUpper()` não altera `s`, devolve uma string **nova**. Para guardar o resultado: `s = s.ToUpper();`.

### 8. Precedência de operadores
`*`, `/` e `%` vêm antes de `+` e `-`. `&&` vem antes de `||`. Na dúvida, **use parênteses**: o código fica mais legível.
```csharp
int r = 2 + 3 * 4;      // 14, não 20
bool b = true || false && false;   // true (o && é avaliado primeiro)
```

---

## Checklist
- [ ] Sei extrair o último dígito e "remover" o último dígito de um número
- [ ] Sei quando usar `break`, `continue` e `do-while`
- [ ] Sei por que dinheiro usa `decimal` e não `double`
- [ ] Sei a diferença entre `Parse` e `TryParse`, e quando usar cada um
- [ ] Sei o que significam `string?`, `??` e `?.`
- [ ] Sei usar `switch` e o operador ternário
- [ ] Sei por que `s.ToUpper();` sozinho não muda `s`
