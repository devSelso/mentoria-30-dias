# Dia 6 – Exercícios

## Revisão (15 min, sem consulta)
Perguntas da Semana 1, com foco nos pontos fracos do `PROGRESSO.md`.

---

## A. Lógica em C# (1h) – leia antes a Parte A
Projeto: `semana-2/dia-6/logica`.
1. **Contar palavras:** `"  o rato   roeu "` → 3.
2. **Capitalizar:** `"joão da silva"` → `"João Da Silva"`. Bônus: não capitalizar "da", "de" e "do" (`"João da Silva"`).
3. **Compressão:** `"aaabccdddd"` → `"a3b1c2d4"`. Se o resultado ficar maior que o original, devolva o original. Use `StringBuilder`.

Bônus (em JS, para aquecer para amanhã): refaça o exercício 1 num arquivo `.js` e rode com `node arquivo.js` (instale o Node LTS se ainda não tiver: `winget install OpenJS.NodeJS.LTS`).

---

## B. Prática do conteúdo (2h30) – leia antes a Parte B
Resumo no `notas.md`. Depois, em `semana-2/dia-6/pratica/`:

1. **Página de perfil semântica** (`perfil.html`): header com nome e nav; main com seções "Sobre", "Habilidades" (lista) e "Projetos" (cada projeto é um `article` com título, descrição e link); footer. **Sem CSS ainda.** Valide: a página faz sentido mesmo sem estilo?
2. **Auditoria de acessibilidade:** abra a página no Chrome → DevTools → **Lighthouse** → Accessibility. Corrija até chegar a 100.
3. **Formulário de contato:** nome, e-mail, assunto (`select`), mensagem (`textarea`) e botão enviar. Labels corretos e `required`. Navegue **só com o teclado**.
4. **CSS e box model:** estilize o perfil. Use `box-sizing: border-box`. No DevTools, inspecione um card e veja o box model desenhado: mude o padding e a margin ao vivo.
5. **Flexbox:**
   - navbar: logo à esquerda, links à direita, centralizados na vertical;
   - os cards de projetos lado a lado, com `gap`, quebrando linha em telas estreitas;
   - um "hero" com o texto centralizado na horizontal e na vertical.
6. Faça as fases 1 a 12 do **Flexbox Froggy**.

---

## C. Projeto da semana (1h) – to-do em JS puro (parte 1: estrutura)
Em `semana-2/todo-vanilla/`: `index.html` + `style.css`.
- Título, formulário (input com label + botão "Adicionar") e uma lista (`ul`) com 3 tarefas de exemplo **escritas à mão no HTML**.
- Cada tarefa: checkbox, texto e botão "Remover".
- Layout com Flexbox, centralizado, bonito no celular e no desktop.
- Ainda não tem JS: hoje é só estrutura e estilo.

---

## D. Fechamento (15 min) – em voz alta
1. "O que é HTML semântico e por que ele importa?"
2. "Explique o box model. O que muda com `box-sizing: border-box`?"
3. "Como você centraliza uma div?" 😄 (a pergunta mais famosa do front-end)
