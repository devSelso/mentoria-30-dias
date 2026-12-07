# Dia 3 – Leitura: métodos, escopo, lambdas/closures, recursão e classes

Tempo: ~50 min. Playground: `dotnet new console -o semana-1/dia-3/playground`.

---

## Parte A – Lógica: recursão

**Recursão** = um método que chama a si mesmo para resolver uma versão **menor** do mesmo problema.

Toda recursão precisa de duas partes:
1. **Caso base:** quando parar (a resposta é direta).
2. **Passo recursivo:** chamar a si mesmo com um problema menor, que se aproxima do caso base.

```csharp
// Contagem regressiva recursiva
void Contar(int n)
{
    if (n == 0)                 // caso base
    {
        Console.WriteLine("Fim!");
        return;
    }
    Console.WriteLine(n);
    Contar(n - 1);              // passo recursivo: problema menor
}

Contar(3);   // 3 2 1 Fim!
```

Outro exemplo: somar os itens de um array a partir de uma posição.
```csharp
int Somar(int[] numeros, int i)
{
    if (i == numeros.Length) return 0;         // caso base: passou do fim
    return numeros[i] + Somar(numeros, i + 1); // este item + a soma do resto
}
Console.WriteLine(Somar(new[] { 4, 5, 6 }, 0));  // 15
```

### A pilha de chamadas (call stack)
Cada chamada fica "empilhada", esperando a de cima terminar:
```
Somar(i=0) espera → 4 + Somar(i=1)
  Somar(i=1) espera → 5 + Somar(i=2)
    Somar(i=2) espera → 6 + Somar(i=3)
      Somar(i=3) → 0            (caso base)
    ← 6 + 0 = 6
  ← 5 + 6 = 11
← 4 + 11 = 15
```
**Sem caso base** (ou se ele nunca for atingido), a pilha cresce até estourar: `StackOverflowException`.

**Recursão vs laço:** tudo que se faz com recursão dá para fazer com laço, e vice-versa. A recursão brilha em problemas "que se repetem dentro de si" (árvores, pastas dentro de pastas, combinações). O laço costuma ser mais eficiente em memória.

---

## Parte B – Conteúdo

### 1. Métodos
Um método é um bloco de código com nome, que pode **receber** valores (parâmetros) e **devolver** um valor (retorno).
```csharp
//  tipo de retorno   nome    parâmetros
    double          Media(double a, double b)
{
    return (a + b) / 2;
}

void Saudar(string nome)    // void = não devolve nada
{
    Console.WriteLine($"Olá, {nome}!");
}

double m = Media(7, 9);     // 8
Saudar("Selso");
```

Variações úteis:
```csharp
// Parâmetro com valor padrão
string Formatar(decimal valor, string moeda = "R$") => $"{moeda} {valor:F2}";
Formatar(10);           // "R$ 10.00"
Formatar(10, "US$");    // "US$ 10.00"

// Sobrecarga (overload): mesmo nome, parâmetros diferentes
int Dobro(int x) => x * 2;
double Dobro(double x) => x * 2;
```
O `=>` (expression-bodied) é um atalho para métodos de uma linha só.

**Boas práticas:** nome com **verbo** (`CalcularTotal`, `ValidarEmail`), um método faz **uma coisa**, e poucos parâmetros.

### 2. Escopo
Uma variável só existe dentro do bloco `{ }` onde foi declarada.
```csharp
int total = 0;
for (int i = 0; i < 3; i++)
{
    int dobro = i * 2;   // dobro só existe aqui dentro
    total += dobro;
}
Console.WriteLine(total);  // ok: 6
// Console.WriteLine(dobro); // ERRO: dobro não existe aqui fora
// Console.WriteLine(i);     // ERRO: i também não
```

### 3. Tipos de valor vs tipos de referência (cai muito em entrevista!)
- **Tipos de valor** (`int`, `double`, `decimal`, `bool`, `char`, `struct`): a variável guarda **o próprio valor**. Copiar = copiar o valor.
- **Tipos de referência** (`class`, arrays, `string`*, `List<T>`): a variável guarda **um endereço** para o objeto. Copiar = copiar o endereço: as duas variáveis apontam para o **mesmo** objeto.

```csharp
int a = 10;
int b = a;
b = 99;
Console.WriteLine(a);   // 10 → a não mudou

int[] x = { 1, 2, 3 };
int[] y = x;
y[0] = 99;
Console.WriteLine(x[0]); // 99 → x e y são o MESMO array
```
\* `string` é um tipo de referência, mas **imutável**, então na prática se comporta como valor.

Isso vale também ao passar para métodos:
```csharp
void Zerar(int n) { n = 0; }
void ZerarPrimeiro(int[] arr) { arr[0] = 0; }

int num = 5;  Zerar(num);          // num continua 5 (foi passada uma cópia)
int[] arr = { 5, 6 }; ZerarPrimeiro(arr);  // arr[0] agora é 0 (mesmo array)
```
`ref` e `out` permitem que o método altere a **variável** de quem chamou (você já viu `out` no `TryParse`):
```csharp
void Incrementar(ref int n) { n++; }
int contador = 1;
Incrementar(ref contador);   // contador agora é 2
```

### 4. Lambdas e closures
Uma **lambda** é uma função sem nome, que pode ser guardada numa variável:
```csharp
Func<int, int> quadrado = x => x * x;        // recebe int, devolve int
Func<int, int, int> soma = (a, b) => a + b;  // recebe 2 ints, devolve int
Action<string> log = msg => Console.WriteLine($"[LOG] {msg}");  // não devolve nada

Console.WriteLine(quadrado(5));  // 25
log("iniciou");
```
`Func<..., TRetorno>`: o **último** tipo é o retorno. `Action<...>`: não tem retorno.

Uma **closure** acontece quando a lambda **captura** uma variável de fora dela e continua lembrando dela:
```csharp
Func<int> CriarGerador()
{
    int atual = 0;
    return () => ++atual;    // a lambda "fecha" sobre a variável atual
}

var gerar = CriarGerador();
Console.WriteLine(gerar());  // 1
Console.WriteLine(gerar());  // 2  → atual continua viva, presa na closure
```
Você vai usar lambdas o tempo todo no LINQ (Dia 4) e no React (closures em eventos e hooks).

### 5. Classes e objetos (introdução a POO)
Uma **classe** é o molde; um **objeto** é uma instância criada a partir dele.

```csharp
var c = new Conta("Selso");
c.Depositar(100);
Console.WriteLine(c.Saldo);   // 100
// c.Saldo = 1_000_000;       // ERRO: o set é privado

public class Conta
{
    // Propriedades
    public string Titular { get; }               // só leitura (definida no construtor)
    public decimal Saldo { get; private set; }   // leitura pública, escrita só aqui dentro

    // Construtor: roda no "new", garante um objeto válido desde o início
    public Conta(string titular)
    {
        Titular = titular;
        Saldo = 0;
    }

    // Método: comportamento
    public void Depositar(decimal valor)
    {
        if (valor <= 0)
            throw new ArgumentException("Valor deve ser positivo.");
        Saldo += valor;
    }
}
```
- **Encapsulamento:** o objeto protege os próprios dados. Ninguém altera `Saldo` direto: só via `Depositar`, que valida.
- `public` = visível para todos; `private` = só dentro da classe.
- `throw new ...` lança uma **exceção** (erro). Para tratar: `try { ... } catch (ArgumentException ex) { ... }`.
- Com top-level statements, as classes vêm **depois** do código principal (ou num arquivo próprio, ex.: `Conta.cs`, que é o mais comum).

**`record`:** um atalho para classes que só carregam dados (você vai usar muito como DTO na Semana 3):
```csharp
public record Ponto(int X, int Y);
var p = new Ponto(1, 2);
Console.WriteLine(p);   // Ponto { X = 1, Y = 2 }
```

---

## Checklist
- [ ] Sei as duas partes de uma recursão e o que acontece sem caso base
- [ ] Sei desenhar a pilha de chamadas de uma recursão simples
- [ ] Sei declarar métodos com parâmetros, retorno e valor padrão
- [ ] Sei explicar tipo de valor vs tipo de referência com um exemplo
- [ ] Sei o que é uma lambda, `Func` vs `Action`, e o que é uma closure
- [ ] Sei criar uma classe com propriedades, construtor e métodos, e o que é encapsulamento
