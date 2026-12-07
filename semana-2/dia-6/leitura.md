# Dia 6 – Leitura: HTML semântico, acessibilidade, CSS, box model e Flexbox

Tempo: ~50 min. Doc de apoio: https://developer.mozilla.org/pt-BR/ (MDN).
Ferramenta: instale no VS Code a extensão **Live Server** (abre o HTML no navegador e recarrega sozinho ao salvar).

---

## Parte A – Lógica: manipulação de strings (em C#)

Os exercícios de hoje são de texto. Ferramentas que você vai usar:
```csharp
string frase = "  o rato roeu  a roupa ";
string[] partes = frase.Split(' ', StringSplitOptions.RemoveEmptyEntries);
// ["o", "rato", "roeu", "a", "roupa"] → sem os "buracos" dos espaços duplos

string juntas = string.Join("-", partes);  // "o-rato-roeu-a-roupa"

char c = 'r';
char.ToUpper(c);          // 'R'
"rato".Substring(1);      // "ato"  (do índice 1 até o fim)
"rato".Substring(0, 2);   // "ra"   (a partir do 0, 2 caracteres)
```

**StringBuilder:** concatenar string num laço cria uma string nova a cada volta (strings são imutáveis), o que é O(n²) no total. Para montar textos grandes, use:
```csharp
var sb = new System.Text.StringBuilder();
for (int i = 0; i < 3; i++)
    sb.Append(i).Append(',');
string resultado = sb.ToString();   // "0,1,2,"
```

---

## Parte B – Conteúdo

### 1. Como uma página é montada
- **HTML** = estrutura e significado (o "esqueleto").
- **CSS** = aparência (a "roupa").
- **JS** = comportamento (os "músculos"). Dia 7.

### 2. Esqueleto de um HTML
```html
<!DOCTYPE html>
<html lang="pt-BR">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Minha página</title>
  <link rel="stylesheet" href="style.css">
</head>
<body>
  <!-- o conteúdo visível vai aqui -->
</body>
</html>
```
A tag `viewport` é obrigatória para o site funcionar bem no celular.

### 3. HTML semântico: use a tag que **significa** o que o conteúdo é
| Tag | Significado |
|---|---|
| `<header>` | cabeçalho (da página ou de uma seção) |
| `<nav>` | navegação principal |
| `<main>` | conteúdo principal (**um** por página) |
| `<section>` | seção temática, com um título |
| `<article>` | conteúdo independente (post, card de produto) |
| `<aside>` | conteúdo secundário (barra lateral) |
| `<footer>` | rodapé |
| `<h1>`…`<h6>` | títulos em **hierarquia** (um `h1` por página; não pule níveis) |
| `<button>` | ação (clicar faz algo) |
| `<a href>` | navegação (leva a outro lugar) |

**Por que importa:** leitores de tela, SEO (o Google entende a página) e manutenção. Uma "sopa de `<div>`" funciona visualmente, mas não **significa** nada.

❌ `<div class="botao" onclick="...">Salvar</div>` → não recebe foco pelo teclado nem é anunciado como botão.
✅ `<button type="button">Salvar</button>`

### 4. Formulários acessíveis
```html
<form>
  <label for="email">E-mail</label>
  <input id="email" name="email" type="email" required>

  <button type="submit">Entrar</button>
</form>
```
- Todo `input` precisa de um `<label>` ligado pelo `for`/`id`. Clicar no label foca o campo, e o leitor de tela lê o nome.
- `type="email"`, `type="number"`, `required`: o navegador valida e o celular mostra o teclado certo.
- **Placeholder não substitui label.**

### 5. Acessibilidade (a11y): o mínimo
- `alt` em toda imagem (`alt=""` se for só decorativa).
- Contraste suficiente entre texto e fundo.
- Tudo deve funcionar **só com teclado** (Tab, Enter, Espaço). Teste!
- Não remova o contorno de foco (`outline`) sem colocar outro no lugar.
- ARIA (`aria-label`, `role`) só quando o HTML nativo não resolve. A primeira regra do ARIA é: não use ARIA se existe uma tag nativa.

### 6. CSS: seletores e cascata
```css
p { color: #333; }               /* tag */
.card { padding: 16px; }         /* classe */
#topo { height: 60px; }          /* id (evite para estilo) */
.card h2 { font-size: 1.25rem; } /* descendente */
button:hover { opacity: .8; }    /* estado */
```
Quando duas regras brigam, ganha a de maior **especificidade** (id > classe > tag); se empatar, ganha a **última**. Prefira estilizar por **classe**.

### 7. Box model
Todo elemento é uma caixa:
```
┌──────────── margin (espaço FORA) ────────────┐
│ ┌────────── border ────────────────────────┐ │
│ │ ┌──────── padding (espaço DENTRO) ─────┐ │ │
│ │ │            content                   │ │ │
│ │ └──────────────────────────────────────┘ │ │
│ └──────────────────────────────────────────┘ │
└──────────────────────────────────────────────┘
```
```css
*, *::before, *::after { box-sizing: border-box; }
```
Com `border-box`, o `width` **inclui** padding e borda (muito mais previsível). Coloque isso no topo de todo CSS.

`display`: `block` (ocupa a linha toda: `div`, `p`, `h1`) vs `inline` (fica no fluxo do texto: `span`, `a`; ignora width/height) vs `inline-block`.

### 8. Flexbox: layout em UMA direção (linha ou coluna)
```css
.container {
  display: flex;
  flex-direction: row;          /* row (padrão) | column */
  justify-content: space-between; /* alinhamento no eixo PRINCIPAL */
  align-items: center;          /* alinhamento no eixo CRUZADO */
  gap: 16px;                    /* espaço entre os itens */
  flex-wrap: wrap;              /* quebra para a próxima linha se não couber */
}
.item { flex: 1; }              /* os itens dividem o espaço sobrando igualmente */
```
- **Eixo principal** = a direção do `flex-direction`. `justify-content` age nele.
- **Eixo cruzado** = o perpendicular. `align-items` age nele.
- Para centralizar qualquer coisa: `display: flex; justify-content: center; align-items: center;`.

Treine com o jogo **Flexbox Froggy** (flexboxfroggy.com).

---

## Checklist
- [ ] Sei por que usar `<button>` e não `<div>` clicável
- [ ] Sei montar um formulário com label ligado ao input
- [ ] Sei 4 itens básicos de acessibilidade
- [ ] Sei desenhar o box model e o que o `border-box` muda
- [ ] Sei a diferença entre `justify-content` e `align-items`
