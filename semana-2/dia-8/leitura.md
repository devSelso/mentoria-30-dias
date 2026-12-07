# Dia 8 – Leitura: event loop, promises, async/await, fetch e TypeScript

Tempo: ~60 min.

---

## Parte A – Lógica: busca binária e ordenação (em C#)

### Busca binária: O(log n), mas só em lista **ordenada**
Como procurar uma palavra no dicionário de papel: abre no meio; se a palavra vem antes, descarta a metade de cima; repete.
```
procurar 23 em [2, 5, 8, 12, 16, 23, 38, 56, 72, 91]
início=0, fim=9 → meio=4 (16) → 23 > 16 → procura à direita: início=5
início=5, fim=9 → meio=7 (56) → 23 < 56 → procura à esquerda: fim=6
início=5, fim=6 → meio=5 (23) → achou!
```
A cada passo, metade é descartada: 1.000.000 de itens → ~20 passos. Os detalhes (quando parar, como atualizar `inicio`/`fim`) são o exercício.

### Ordenação simples
- **Bubble sort:** percorre a lista trocando vizinhos fora de ordem; repete até não haver trocas. O(n²).
- **Selection sort:** acha o menor da parte não ordenada e coloca na frente. O(n²).
- No dia a dia você usa `Array.Sort` / `OrderBy` (O(n log n)). Implementar à mão serve para **entender** e para entrevistas.

Trocar dois elementos de lugar em C#:
```csharp
(arr[i], arr[j]) = (arr[j], arr[i]);
```

---

## Parte B – Conteúdo

### 1. JS é single-thread: o event loop
O JavaScript executa **uma coisa por vez** (uma única pilha de chamadas). Então como ele espera uma resposta da rede sem travar a página?

```
┌─────────────┐     ┌──────────────────────────┐
│ Call stack  │     │ APIs do navegador / Node │  (timers, rede, eventos:
│ (seu código)│ ──▶ │ esperam "lá fora"        │   rodam fora da sua thread)
└─────────────┘     └────────────┬─────────────┘
       ▲                         │ terminou → o callback vai para uma fila
       │            ┌────────────▼─────────────┐
       └─ event ─── │ Microtasks (promises)    │ ← prioridade
          loop      │ Tasks (setTimeout, eventos)│
                    └──────────────────────────┘
```
O **event loop** só pega o próximo item das filas quando a pilha está **vazia**. As microtasks (promises) passam na frente das tasks (`setTimeout`).

```js
console.log("1");
setTimeout(() => console.log("2"), 0);
Promise.resolve().then(() => console.log("3"));
console.log("4");
// Saída: 1, 4, 3, 2
```
Entender por que a saída é essa é uma pergunta clássica de entrevista.

### 2. De callbacks a promises a async/await
**Promise** = um objeto que representa um valor que **vai chegar** (ou falhar). Estados: *pending* → *fulfilled* ou *rejected*.

```js
// Encadeando com .then
fetch("https://viacep.com.br/ws/01001000/json/")
  .then(resposta => resposta.json())
  .then(dados => console.log(dados.logradouro))
  .catch(erro => console.error("falhou", erro));

// O mesmo com async/await (mais legível)
async function buscarCep(cep) {
  try {
    const resposta = await fetch(`https://viacep.com.br/ws/${cep}/json/`);
    if (!resposta.ok) {
      throw new Error(`HTTP ${resposta.status}`);
    }
    const dados = await resposta.json();
    return dados;
  } catch (erro) {
    console.error("Erro ao buscar CEP:", erro.message);
    return null;
  }
}
```
- `await` pausa **esta função** (não a página inteira) até a promise resolver.
- Uma função `async` **sempre** devolve uma Promise.
- ⚠️ O `fetch` **só rejeita em erro de rede**. Um 404 ou 500 **não** cai no `catch`: você precisa checar `resposta.ok` (ou `resposta.status`).

Várias ao mesmo tempo:
```js
const [usuario, repos] = await Promise.all([
  fetch(urlUsuario).then(r => r.json()),
  fetch(urlRepos).then(r => r.json()),
]);
```

**Ponte com o C#:** é o mesmo conceito! `Task<T>` ≈ `Promise<T>`; `async`/`await` funcionam quase igual. No C# você vai escrever `await httpClient.GetAsync(url)` e `await db.SaveChangesAsync()`.

### 3. fetch com POST
```js
const resposta = await fetch("https://jsonplaceholder.typicode.com/todos", {
  method: "POST",
  headers: { "Content-Type": "application/json" },
  body: JSON.stringify({ title: "Estudar", completed: false }),
});
console.log(resposta.status);  // 201
```
Repare: é exatamente o request HTTP do Dia 1, só que montado pelo JS.

### 4. TypeScript: JS com tipos
TS é JavaScript + **tipos verificados na compilação** (como no C#). O navegador não roda TS: ele é **compilado** para JS.

```ts
let idade: number = 23;
let nome = "Selso";          // inferido: string
// nome = 10;                // ERRO de compilação

function somar(a: number, b: number): number {
  return a + b;
}

// Formato de objetos: type ou interface
type Tarefa = {
  id: number;
  titulo: string;
  concluida: boolean;
  descricao?: string;         // ? = opcional
};

const t: Tarefa = { id: 1, titulo: "Estudar", concluida: false };

// União: um valor que pode ser um de vários tipos
type Filtro = "todas" | "pendentes" | "concluidas";
let filtro: Filtro = "todas";
// filtro = "outra";         // ERRO

// Arrays e genéricos (igual ao C#)
const tarefas: Tarefa[] = [];
function primeiro<T>(lista: T[]): T | undefined {
  return lista[0];
}

// Tipando a resposta de uma API
type Endereco = { cep: string; logradouro: string; localidade: string; uf: string; erro?: boolean };
async function buscar(cep: string): Promise<Endereco> {
  const r = await fetch(`https://viacep.com.br/ws/${cep}/json/`);
  return r.json();
}
```
- `any` desliga a checagem (evite). `unknown` = "não sei o tipo, me obrigue a checar antes de usar" (prefira).
- `type` vs `interface`: para começar, são quase equivalentes. Escolha um padrão e mantenha.
- ⚠️ Os tipos **somem** ao compilar: o TS não valida dados que chegam da API em tempo de execução. Para isso existem bibliotecas como o **Zod** (que o Gradatim usa!).

Criando um projeto TS com Vite (ele compila e serve com recarregamento automático):
```powershell
npm create vite@latest nome-do-projeto -- --template vanilla-ts
cd nome-do-projeto
npm install
npm run dev
```

---

## Checklist
- [ ] Sei explicar por que a saída do exemplo é 1, 4, 3, 2
- [ ] Sei o que é uma Promise e os seus 3 estados
- [ ] Sei usar async/await com try/catch, e por que checar `response.ok`
- [ ] Sei fazer GET e POST com fetch
- [ ] Sei relacionar Promise/async do JS com Task/async do C#
- [ ] Sei tipar variáveis, funções e objetos em TS, e o que é um tipo união
- [ ] Sei por que os tipos do TS não validam dados da API em tempo de execução
