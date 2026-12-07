# Dia 9 – Leitura: React com Vite + TypeScript

Tempo: ~60 min. Doc oficial (excelente): https://react.dev/learn

---

## Parte A – Lógica: dois ponteiros (em C#)
A técnica **two pointers**: dois índices percorrendo o array, geralmente um em cada ponta, andando um em direção ao outro. Transforma muitos problemas O(n²) em O(n), **sem memória extra**.

```csharp
// Ideia geral (não é a resposta de nenhum exercício):
int esq = 0, dir = arr.Length - 1;
while (esq < dir)
{
    // olha arr[esq] e arr[dir]
    // decide qual ponteiro mover (ou os dois)
    esq++;
    dir--;
}
```
Variação: os dois ponteiros andam na **mesma direção** (um "lento" que marca onde escrever e um "rápido" que lê). Útil para reorganizar um array no próprio lugar (*in place*).

---

## Parte B – Conteúdo

### 1. Por que React?
No to-do puro, você mantinha um array **e** atualizava o DOM à mão (o `render()`). Isso cresce mal.
No React, você descreve **como a tela deve ser para um dado estado**, e o React atualiza o DOM sozinho quando o estado muda.

```
UI = f(estado)
```

### 2. Criando o projeto
```powershell
npm create vite@latest todo-react -- --template react-ts
cd todo-react
npm install
npm run dev
```
Arquivos que importam: `src/main.tsx` (ponto de entrada, monta o `<App />` na página) e `src/App.tsx` (o componente principal).

### 3. Componentes e JSX
Um componente é uma **função que devolve JSX** (um HTML dentro do JS/TS).
```tsx
function Saudacao() {
  const nome = "Selso";
  return (
    <div className="card">
      <h1>Olá, {nome}!</h1>
      <p>Hoje é {new Date().toLocaleDateString("pt-BR")}</p>
    </div>
  );
}
```
Regras do JSX:
- Devolve **um** elemento raiz (ou um fragmento `<>...</>`).
- `className`, não `class`. `htmlFor`, não `for`.
- `{ }` insere qualquer **expressão** JS.
- Componentes começam com **letra maiúscula**.
- Toda tag fecha: `<input />`, `<br />`.

### 4. Props: entradas do componente
```tsx
type CardProps = {
  titulo: string;
  preco: number;
  destaque?: boolean;
};

function Card({ titulo, preco, destaque = false }: CardProps) {
  return (
    <article className={destaque ? "card destaque" : "card"}>
      <h2>{titulo}</h2>
      <p>R$ {preco.toFixed(2)}</p>
    </article>
  );
}

// Uso:
<Card titulo="Mouse" preco={80} />
<Card titulo="Monitor" preco={900} destaque />
```
Props são **somente leitura**: o componente filho nunca altera as props que recebe.

### 5. Estado com `useState`
Estado = dado que **muda** e que, ao mudar, deve **redesenhar** a tela.
```tsx
import { useState } from "react";

function Contador() {
  const [valor, setValor] = useState(0);   // [valor atual, função para alterar]

  return (
    <div>
      <p>{valor}</p>
      <button onClick={() => setValor(valor + 1)}>+1</button>
    </div>
  );
}
```
- **Nunca** altere o estado direto (`valor++` ❌). Use o `set...`: é ele que avisa o React para redesenhar.
- Quando o novo valor depende do anterior, use a forma com função: `setValor(v => v + 1)`.
- **Imutabilidade com arrays e objetos:** crie um **novo** array/objeto em vez de modificar o existente.

```tsx
const [itens, setItens] = useState<string[]>([]);

setItens([...itens, "novo"]);                 // adicionar
setItens(itens.filter(i => i !== "velho"));   // remover
setItens(itens.map(i => i === "a" ? "A" : i));// alterar um

// ❌ itens.push("novo"); setItens(itens);  → mesmo array, o React pode não perceber
```

### 6. Eventos
```tsx
<button onClick={() => remover(id)}>Remover</button>
<input onChange={(e) => setTexto(e.target.value)} />
```
Cuidado: `onClick={remover(id)}` **chama na hora** (durante a renderização). O certo é passar uma função: `onClick={() => remover(id)}`.

### 7. Renderização condicional e listas
```tsx
{carregando && <p>Carregando...</p>}
{erro ? <p className="erro">{erro}</p> : <Lista itens={itens} />}

<ul>
  {tarefas.map(t => (
    <li key={t.id}>{t.titulo}</li>
  ))}
</ul>
```
**`key`:** cada item de uma lista precisa de uma `key` **única e estável** (o id). Ela ajuda o React a saber qual item mudou. Usar o índice do array como key causa bugs ao remover ou reordenar.

### 8. Formulários controlados
O valor do input fica no **estado**: o React é a "fonte da verdade".
```tsx
function FormNome({ onSalvar }: { onSalvar: (nome: string) => void }) {
  const [nome, setNome] = useState("");

  function handleSubmit(e: React.FormEvent) {
    e.preventDefault();
    if (!nome.trim()) return;
    onSalvar(nome.trim());
    setNome("");
  }

  return (
    <form onSubmit={handleSubmit}>
      <label htmlFor="nome">Nome</label>
      <input id="nome" value={nome} onChange={e => setNome(e.target.value)} />
      <button type="submit">Salvar</button>
    </form>
  );
}
```

### 9. Elevando o estado (lifting state up)
Se dois componentes precisam do mesmo dado, o estado fica no **pai comum**, que passa para baixo:
- o **dado** via props (`tarefas={tarefas}`);
- as **ações** via props de função (`onRemover={remover}`).

```
App (estado: tarefas)
├── TarefaForm   ← recebe onAdicionar
└── TarefaLista  ← recebe tarefas, onRemover, onAlternar
    └── TarefaItem (um por tarefa)
```
Os dados **descem** por props; os eventos **sobem** por funções. Esse é o fluxo de dados **unidirecional** do React.

---

## Checklist
- [ ] Sei explicar "UI = f(estado)"
- [ ] Sei as regras do JSX
- [ ] Sei a diferença entre props e estado
- [ ] Sei atualizar arrays no estado sem mutar
- [ ] Sei para que serve a `key` e por que não usar o índice
- [ ] Sei fazer um formulário controlado
- [ ] Sei quando elevar o estado para o pai
