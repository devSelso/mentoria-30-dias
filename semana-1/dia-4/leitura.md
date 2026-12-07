# Dia 4 – Leitura: coleções, LINQ, pilha, fila, hash map e Big O

Tempo: ~50 min. Playground: `dotnet new console -o semana-1/dia-4/playground`.

---

## Parte A – Lógica: Big O (quanto custa o seu algoritmo?)

**Big O** descreve como o tempo (ou a memória) **cresce** quando a entrada cresce. Não mede segundos; mede **tendência**.

| Big O | Nome | Exemplo | n = 1.000 → passos |
|---|---|---|---|
| O(1) | constante | acessar `array[5]`, buscar num `Dictionary` | 1 |
| O(log n) | logarítmico | busca binária (Dia 8) | ~10 |
| O(n) | linear | percorrer uma lista uma vez | 1.000 |
| O(n log n) | linearítmico | ordenar bem (`Sort`) | ~10.000 |
| O(n²) | quadrático | laço dentro de laço sobre a mesma lista | 1.000.000 |

Como estimar:
```csharp
// O(n): um laço sobre n itens
foreach (var x in lista) { ... }

// O(n²): para cada item, percorre todos de novo
foreach (var a in lista)
    foreach (var b in lista) { ... }

// O(1): não depende do tamanho
var primeiro = array[0];
```
Regras: ignore constantes (O(2n) = O(n)) e fique com o termo que domina (O(n² + n) = O(n²)).

**O truque mais importante para entrevista:** muitas soluções O(n²) viram O(n) **trocando o laço de dentro por uma busca num `HashSet`/`Dictionary`**, que é O(1). Guarde isso para os exercícios.

---

## Parte B – Conteúdo: coleções

### 1. Array: tamanho fixo
```csharp
int[] numeros = new int[3];        // [0, 0, 0]
int[] notas = { 8, 5, 9 };
notas[1] = 6;                      // acesso por índice: O(1)
Console.WriteLine(notas.Length);   // 3
// notas[3] = 1;                   // IndexOutOfRangeException
```

### 2. `List<T>`: array que cresce
```csharp
var nomes = new List<string> { "Ana", "Bia" };
nomes.Add("Caio");            // adiciona no fim
nomes.Insert(0, "Zé");        // insere na posição 0 (O(n): desloca todo mundo)
nomes.Remove("Bia");          // remove pelo valor (O(n): precisa procurar)
nomes.RemoveAt(0);            // remove pela posição
bool tem = nomes.Contains("Ana");  // O(n)
Console.WriteLine(nomes.Count);    // Count, não Length!
```
O `<T>` é um **genérico**: `List<int>`, `List<Tarefa>`... a lista sabe o tipo do que guarda.

### 3. `Dictionary<TKey, TValue>`: o hash map
Guarda pares **chave → valor**. Buscar pela chave é **O(1)** em média.
```csharp
var estoque = new Dictionary<string, int>
{
    ["caneta"] = 10,
    ["caderno"] = 3
};
estoque["borracha"] = 5;              // adiciona ou atualiza
Console.WriteLine(estoque["caneta"]); // 10
// estoque["lápis"]                   // KeyNotFoundException!

if (estoque.TryGetValue("lápis", out int qtd))
    Console.WriteLine(qtd);
else
    Console.WriteLine("não tem lápis");

estoque.ContainsKey("caderno");       // true, O(1)
foreach (var (produto, quantidade) in estoque)
    Console.WriteLine($"{produto}: {quantidade}");
```
**Como funciona por dentro:** a chave passa por uma **função de hash**, que gera um número; esse número indica **direto** em qual "gaveta" o valor está. Por isso não precisa procurar item por item.

**Padrão "contar frequência"** (aparece em MUITO exercício):
```csharp
var cores = new[] { "azul", "verde", "azul" };
var contagem = new Dictionary<string, int>();
foreach (var cor in cores)
{
    contagem[cor] = contagem.GetValueOrDefault(cor) + 1;
}
// azul: 2, verde: 1
```

### 4. `HashSet<T>`: conjunto sem repetição
```csharp
var vistos = new HashSet<int>();
vistos.Add(3);              // true
vistos.Add(3);              // false: já existia
vistos.Contains(3);         // O(1)
```

### 5. `Stack<T>`: pilha (LIFO, o último a entrar é o primeiro a sair)
Pense numa pilha de pratos. Usada no "desfazer" (Ctrl+Z), no histórico de navegação e na própria pilha de chamadas da recursão.
```csharp
var pilha = new Stack<string>();
pilha.Push("A");
pilha.Push("B");
Console.WriteLine(pilha.Peek());   // "B" (olha o topo sem tirar)
Console.WriteLine(pilha.Pop());    // "B" (tira o topo)
Console.WriteLine(pilha.Count);    // 1
```

### 6. `Queue<T>`: fila (FIFO, o primeiro a entrar é o primeiro a sair)
Pense na fila do banco. Usada em filas de processamento, impressão e mensagens.
```csharp
var fila = new Queue<string>();
fila.Enqueue("cliente 1");
fila.Enqueue("cliente 2");
Console.WriteLine(fila.Dequeue()); // "cliente 1"
```

### 7. Custo das operações (decore esta tabela)
| Operação | `List<T>` | `Dictionary` / `HashSet` | `Stack` / `Queue` |
|---|---|---|---|
| Acessar por índice | O(1) | – | – |
| Procurar valor (`Contains`) | **O(n)** | **O(1)** | O(n) |
| Adicionar no fim | O(1)* | O(1)* | O(1) Push/Enqueue |
| Remover do início | O(n) | – | O(1) Pop/Dequeue |

\* amortizado: de vez em quando a estrutura cresce e copia tudo, mas na média é O(1).

### 8. LINQ: consultas sobre coleções
LINQ = métodos que recebem **lambdas** para filtrar, transformar e agregar. É o equivalente ao `map/filter/reduce` do JavaScript.

```csharp
var produtos = new List<(string Nome, decimal Preco, string Categoria)>
{
    ("Mouse", 80m, "Periféricos"),
    ("Teclado", 150m, "Periféricos"),
    ("Monitor", 900m, "Telas"),
};

var caros   = produtos.Where(p => p.Preco > 100);           // filter
var nomes   = produtos.Select(p => p.Nome);                 // map
var total   = produtos.Sum(p => p.Preco);                   // 1130
var maisCaro = produtos.MaxBy(p => p.Preco);                // Monitor
var ordenados = produtos.OrderBy(p => p.Preco).ToList();
var primeiro = produtos.FirstOrDefault(p => p.Categoria == "Áudio"); // default se não achar
bool algum  = produtos.Any(p => p.Preco < 50);              // false
int qtd     = produtos.Count(p => p.Categoria == "Periféricos"); // 2

var porCategoria = produtos
    .GroupBy(p => p.Categoria)
    .Select(g => new { Categoria = g.Key, Total = g.Sum(p => p.Preco) });

// Aggregate = reduce
var produto = new[] { 1, 2, 3, 4 }.Aggregate((acc, x) => acc * x);  // 24
```

⚠️ **Execução adiada:** `Where`/`Select` não rodam na hora: só quando você percorre o resultado (`foreach`, `ToList()`, `Count()`...). Isso vai ser importante no EF Core (Semana 3).

LINQ não é mágica: `Where` é um laço por baixo. Um `Where` dentro de um `foreach` continua sendo O(n²).

---

## Checklist
- [ ] Sei estimar o Big O de um código com 1 laço, 2 laços aninhados e acesso direto
- [ ] Sei quando usar `List`, `Dictionary`, `HashSet`, `Stack` e `Queue`
- [ ] Sei por que `Dictionary.ContainsKey` é O(1) e `List.Contains` é O(n)
- [ ] Sei o padrão de contar frequência com `Dictionary`
- [ ] Sei usar `Where`, `Select`, `Sum`, `OrderBy`, `GroupBy`, `FirstOrDefault`, `Any`
- [ ] Sei o que é LIFO e FIFO, com um exemplo real de cada
