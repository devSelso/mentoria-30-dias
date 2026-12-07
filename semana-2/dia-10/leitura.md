# Dia 10 (sexta) – Leitura: useEffect, consumo de API, React Router, Tailwind e deploy

Sexta: o bloco de lógica vira **revisão da semana** (veja `exercicios.md`). O conteúdo de hoje é aplicado direto no projeto.
Tempo de leitura: ~50 min.

---

## 1. `useEffect`: sincronizar com o mundo de fora
O componente deve ser uma função "pura": recebe props e estado, devolve JSX. Tudo que mexe com o **mundo de fora** (buscar dados na API, timers, `localStorage`, título da aba) é um **efeito colateral** e vai no `useEffect`.

```tsx
import { useEffect, useState } from "react";

useEffect(() => {
  // código do efeito
  return () => {
    // (opcional) limpeza: roda antes do próximo efeito e quando o componente sai da tela
  };
}, [dependencias]);
```

O **array de dependências** decide quando o efeito roda:
| Array | Quando roda |
|---|---|
| sem array | depois de **toda** renderização (quase nunca é o que você quer) |
| `[]` | uma vez, quando o componente aparece |
| `[busca]` | quando aparece **e** sempre que `busca` mudar |

```tsx
// Salvar no localStorage sempre que as tarefas mudarem
useEffect(() => {
  localStorage.setItem("tarefas", JSON.stringify(tarefas));
}, [tarefas]);

// Timer com limpeza
useEffect(() => {
  const id = setInterval(() => setSegundos(s => s + 1), 1000);
  return () => clearInterval(id);   // sem isso, os timers se acumulam
}, []);
```

⚠️ Em modo de desenvolvimento, o `<StrictMode>` monta o componente **duas vezes** de propósito, para revelar efeitos sem limpeza. Se o seu fetch aparece duas vezes no Network, é isso. Em produção roda uma vez.

## 2. Buscando dados: o padrão loading / erro / dados
```tsx
type Usuario = { id: number; name: string; email: string };

function ListaUsuarios() {
  const [usuarios, setUsuarios] = useState<Usuario[]>([]);
  const [carregando, setCarregando] = useState(true);
  const [erro, setErro] = useState<string | null>(null);

  useEffect(() => {
    async function carregar() {
      try {
        const r = await fetch("https://jsonplaceholder.typicode.com/users");
        if (!r.ok) throw new Error(`HTTP ${r.status}`);
        setUsuarios(await r.json());
      } catch (e) {
        setErro("Não foi possível carregar os usuários.");
      } finally {
        setCarregando(false);
      }
    }
    carregar();
  }, []);

  if (carregando) return <p>Carregando...</p>;
  if (erro) return <p role="alert">{erro}</p>;
  return <ul>{usuarios.map(u => <li key={u.id}>{u.name}</li>)}</ul>;
}
```
- A função passada ao `useEffect` **não pode** ser `async`; por isso criamos `carregar()` dentro dela.
- **Três estados sempre:** carregando, erro e sucesso. Telas que ignoram o erro são um sinal clássico de código júnior.
- Em projetos maiores, bibliotecas como **TanStack Query** cuidam disso (cache, recarregar, etc.). Vale saber que existem.

## 3. React Router: várias "páginas" numa SPA
SPA (*single page application*) = um único HTML; o JS troca o conteúdo conforme a URL, sem recarregar.
```powershell
npm install react-router
```
```tsx
// main.tsx
import { BrowserRouter } from "react-router";
createRoot(document.getElementById("root")!).render(
  <BrowserRouter><App /></BrowserRouter>
);

// App.tsx
import { Routes, Route, Link, NavLink } from "react-router";

function App() {
  return (
    <>
      <nav>
        <NavLink to="/">Tarefas</NavLink>
        <NavLink to="/sobre">Sobre</NavLink>
      </nav>
      <Routes>
        <Route path="/" element={<PaginaTarefas />} />
        <Route path="/tarefas/:id" element={<DetalheTarefa />} />
        <Route path="/sobre" element={<Sobre />} />
        <Route path="*" element={<NaoEncontrada />} />
      </Routes>
    </>
  );
}

// Lendo o parâmetro da URL e navegando por código
import { useParams, useNavigate } from "react-router";
function DetalheTarefa() {
  const { id } = useParams();          // string! converta: Number(id)
  const navigate = useNavigate();
  return <button onClick={() => navigate("/")}>Voltar</button>;
}
```
- `<Link>` / `<NavLink>` em vez de `<a href>`: navegam **sem recarregar** a página (o `NavLink` sabe se está ativo).
- Os parâmetros da URL chegam sempre como **string**.

## 4. Tailwind CSS: classes utilitárias
Em vez de escrever CSS em outro arquivo, você compõe estilos com classes pequenas direto no JSX.

Instalação (Tailwind v4 + Vite):
```powershell
npm install tailwindcss @tailwindcss/vite
```
```ts
// vite.config.ts
import tailwindcss from "@tailwindcss/vite";
export default defineConfig({ plugins: [react(), tailwindcss()] });
```
```css
/* src/index.css */
@import "tailwindcss";
```

```tsx
<button className="rounded-lg bg-blue-600 px-4 py-2 font-medium text-white hover:bg-blue-700 disabled:opacity-50">
  Salvar
</button>

<div className="grid grid-cols-1 gap-4 md:grid-cols-2 lg:grid-cols-4">...</div>
```
- Espaçamento: `p-4` (padding), `px-4` (horizontal), `m-2`, `gap-4`. A escala vai de 4 em 4px (`4` = 1rem = 16px).
- Layout: `flex`, `items-center`, `justify-between`, `grid`, `grid-cols-3`.
- **Responsivo mobile first:** `md:` (≥ 768px), `lg:` (≥ 1024px). `grid-cols-1 md:grid-cols-2` = 1 coluna no celular, 2 a partir do tablet.
- Estados: `hover:`, `focus:`, `disabled:`.
- Extensão do VS Code: **Tailwind CSS IntelliSense** (autocompleta as classes).

Tailwind não substitui saber CSS: cada classe **é** uma propriedade CSS. Se você não sabe o que é `justify-content`, `justify-between` não vai fazer sentido.

## 5. Build e deploy na Vercel
```powershell
npm run build      # gera a pasta dist/: HTML + JS + CSS otimizados
npm run preview    # testa o build localmente
```
**Deploy:**
1. Faça push do projeto para o GitHub.
2. Em vercel.com, entre com o GitHub → **Add New → Project** → importe o `mentoria-30-dias`.
3. Como o projeto está numa **subpasta**, em **Root Directory** escolha `semana-2/todo-react`. A Vercel detecta que é Vite sozinha.
4. Deploy. A cada `git push`, a Vercel publica de novo, automaticamente (isso é **CI/CD**).

⚠️ **Rotas numa SPA:** ao abrir `/sobre` direto (ou dar F5 nela), o servidor procura um arquivo `/sobre`, que não existe → 404. A solução é dizer à Vercel "para qualquer caminho, devolva o `index.html`". Crie `vercel.json` na raiz do projeto React:
```json
{ "rewrites": [{ "source": "/(.*)", "destination": "/index.html" }] }
```

---

## Checklist
- [ ] Sei o que é um efeito colateral e o papel do array de dependências
- [ ] Sei por que e quando escrever a função de limpeza
- [ ] Sei o padrão loading / erro / dados
- [ ] Sei configurar rotas, ler parâmetros e navegar sem recarregar
- [ ] Sei usar as classes básicas e responsivas do Tailwind
- [ ] Sei fazer o deploy na Vercel e por que a SPA precisa do rewrite
