# Dia 7 – Leitura: JavaScript para quem sabe C#, Grid, responsividade, DOM e eventos

Tempo: ~60 min. Precisa do Node LTS (`node --version`) para rodar JS no terminal.

---

## Parte A – Lógica: arrays (em C#)
Técnicas para os exercícios de hoje:
- **Índice circular:** `(i + k) % n` faz o índice "dar a volta" no array (útil para rotação).
- **Dois índices andando juntos:** para mesclar duas listas ordenadas, mantenha um índice em cada uma e avance só o do menor.
- **Guardar os "dois melhores":** ao percorrer uma vez, dá para manter o maior **e** o segundo maior, sem ordenar.

```csharp
int[] a = { 10, 20, 30, 40 };
int n = a.Length;
for (int i = 0; i < n; i++)
    Console.Write(a[(i + 1) % n] + " ");   // 20 30 40 10
```

---

## Parte B – Conteúdo

### 1. JavaScript para quem sabe C#
Rode os exemplos num `playground.js` com `node playground.js`.

| Conceito | C# | JavaScript |
|---|---|---|
| Variável | `int x = 1;` / `var x = 1;` | `let x = 1;` (muda) / `const x = 1;` (não reatribui) |
| Tipagem | **estática** (decidida na compilação) | **dinâmica** (decidida ao rodar) |
| Igualdade | `==` | **`===`** (sempre!) |
| Texto | `$"Olá {nome}"` | `` `Olá ${nome}` `` (crase) |
| Lambda | `x => x * 2` | `x => x * 2` (arrow function) |
| Lista | `List<int>` | `[]` (array, cresce sozinho) |
| Objeto/dicionário | classe / `Dictionary` | `{ chave: valor }` |
| Nulo | `null` | `null` **e** `undefined` |
| LINQ | `Where` / `Select` / `Aggregate` | `filter` / `map` / `reduce` |

```js
let idade = 23;
idade = "vinte e três";   // JS deixa! (C# não deixaria)

// == converte tipos antes de comparar; === não
console.log(0 == "0");    // true  😬
console.log(0 === "0");   // false ✅

// Truthy / falsy: em if, estes valem false: false, 0, "", null, undefined, NaN
if ("") console.log("nunca roda");

// Funções
function somar(a, b) { return a + b; }
const dobro = (x) => x * 2;

// Objetos
const pessoa = { nome: "Selso", idade: 23 };
pessoa.cidade = "Porto Alegre";            // adiciona propriedade na hora
const { nome, idade: anos } = pessoa;      // desestruturação
const copia = { ...pessoa, idade: 24 };    // spread: copia e sobrescreve

// Arrays
const nums = [1, 2, 3, 4];
nums.push(5);
const pares = nums.filter(n => n % 2 === 0);       // [2, 4]
const quadrados = nums.map(n => n * n);            // [1, 4, 9, 16, 25]
const soma = nums.reduce((acc, n) => acc + n, 0);  // 15
const achou = nums.find(n => n > 2);               // 3
const temGrande = nums.some(n => n > 4);           // true
```
**`const` não é imutável:** `const lista = []; lista.push(1);` funciona. O que não pode é `lista = outraCoisa`.
Esqueça o `var` do JS: ele tem regras de escopo antigas e confusas. Use `const` por padrão e `let` quando precisar reatribuir.

### 2. CSS Grid: layout em DUAS direções
```css
.galeria {
  display: grid;
  grid-template-columns: repeat(3, 1fr);   /* 3 colunas iguais */
  gap: 16px;
}
/* Responsivo SEM media query: */
.galeria {
  grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
}
```
- `fr` = uma fração do espaço livre.
- `auto-fit` + `minmax(220px, 1fr)`: "cabem quantas colunas de no mínimo 220px couberem".
- **Flexbox vs Grid:** Flexbox para uma linha **ou** coluna (navbar, alinhar itens); Grid para linhas **e** colunas (layout da página, galerias).

### 3. Responsividade
- **Mobile first:** escreva o CSS para o celular primeiro e use media queries para telas **maiores**:
```css
.cards { display: grid; grid-template-columns: 1fr; }

@media (min-width: 768px) {
  .cards { grid-template-columns: repeat(2, 1fr); }
}
@media (min-width: 1024px) {
  .cards { grid-template-columns: repeat(4, 1fr); }
}
```
- Unidades: `rem` (relativo à fonte da raiz, use para tamanhos de fonte e espaçamento), `%`, `vw`/`vh` (porcentagem da tela), `px` (fixo).
- Imagens: `img { max-width: 100%; height: auto; }`.
- Teste no DevTools com o modo dispositivo (`Ctrl+Shift+M`).

### 4. DOM: o HTML como objetos que o JS manipula
O navegador transforma o HTML numa **árvore de objetos** (DOM). O JS lê e altera essa árvore, e a tela se atualiza.

```html
<ul id="lista"></ul>
<script src="app.js" defer></script>   <!-- defer: roda depois do HTML carregar -->
```
```js
const lista = document.querySelector("#lista");   // pega UM elemento (seletor CSS)
const itens = document.querySelectorAll("li");    // pega TODOS

const li = document.createElement("li");
li.textContent = "Nova tarefa";      // texto seguro
li.classList.add("tarefa");          // add / remove / toggle
lista.append(li);                    // coloca na página

li.remove();                         // tira da página
```
⚠️ **`textContent` vs `innerHTML`:** `innerHTML` interpreta o texto como HTML. Se o texto vier do usuário (`<img src=x onerror="roubarCookies()">`), você abre uma falha de segurança chamada **XSS**. Para texto, use sempre `textContent`.

### 5. Eventos
```js
const botao = document.querySelector("#salvar");
botao.addEventListener("click", (evento) => {
  console.log("clicou!", evento.target);
});

const form = document.querySelector("form");
form.addEventListener("submit", (e) => {
  e.preventDefault();               // impede o comportamento padrão (recarregar a página)
  const valor = form.querySelector("input").value.trim();
});
```
**Delegação de eventos:** em vez de colocar um listener em **cada** botão "remover" (inclusive nos que ainda serão criados), coloque **um** no pai e descubra quem foi clicado:
```js
lista.addEventListener("click", (e) => {
  if (e.target.matches(".btn-remover")) {
    e.target.closest("li").remove();
  }
});
```

### 6. `localStorage`: guardar dados no navegador
```js
localStorage.setItem("tema", "escuro");
localStorage.getItem("tema");     // "escuro"
// Só guarda TEXTO. Para objetos/arrays, use JSON:
localStorage.setItem("tarefas", JSON.stringify([{ id: 1, titulo: "x" }]));
const tarefas = JSON.parse(localStorage.getItem("tarefas") ?? "[]");
```
É o mesmo raciocínio da CLI da Semana 1 (serializar → salvar → carregar → desserializar).

---

## Checklist
- [ ] Sei as 5 maiores diferenças entre C# e JS
- [ ] Sei por que usar `===` e `const`/`let`
- [ ] Sei usar `map`, `filter`, `reduce` e `find`, e relacionar com o LINQ
- [ ] Sei quando usar Grid e quando usar Flexbox
- [ ] Sei o que é mobile first e escrever uma media query
- [ ] Sei criar, alterar e remover elementos do DOM, e por que evitar `innerHTML`
- [ ] Sei o que é delegação de eventos e `preventDefault`
