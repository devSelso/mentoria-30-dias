# Mentoria 30 dias – Full Stack (C#/.NET + React)

Meu diário de estudo para sair do "vibe coding" e ter fundamento de verdade para vagas de **desenvolvedor júnior full stack**.

**Stack:** C# / .NET 10 (lógica e back-end com ASP.NET Core + EF Core) · JavaScript / TypeScript + React (front-end) · PostgreSQL · Git.

## Como o estudo funciona
- Escrevo **"Dia X"** para o Claude (mentor) e ele conduz o dia seguindo o [CLAUDE.md](CLAUDE.md).
- Cada dia tem uma pasta com:
  - `leitura*.md` – o conteúdo para ler **antes** dos exercícios;
  - `exercicios.md` – lógica, prática, projeto da semana e perguntas de entrevista.
- **Eu escrevo todo o código.** O mentor explica, dá dicas e revisa.
- Meus resumos ficam em [notas.md](notas.md) e a evolução em [PROGRESSO.md](PROGRESSO.md).

## Rotina (~5h, seg a sex)
| Tempo | Bloco |
|---|---|
| 15 min | Revisão sem consulta do dia anterior |
| 1h | Lógica e algoritmos (leitura curta + 2–3 exercícios) |
| 2h30 | Conteúdo do dia (leitura + resumo no `notas.md` + exercícios práticos) |
| 1h | Projeto da semana |
| 15 min | Explicar como em entrevista, atualizar PROGRESSO, commit e push |

## Mapa
| Semana | Tema | Projeto |
|---|---|---|
| [1](semana-1/) | Fundamentos: web, Git, lógica em C#, coleções, Big O | CLI de tarefas em C# salvando em JSON |
| [2](semana-2/) | Front-end: HTML, CSS, JS, TS, React | To-do em JS puro → React + TS, deploy na Vercel |
| [3](semana-3/) | Back-end: ASP.NET Core, SQL, EF Core, JWT, testes | API de tarefas com PostgreSQL, ligada ao React |
| [4](semana-4/) | Projeto e carreira | App de finanças pessoais full stack + simulação de entrevista |

## Preparar um computador novo
1. Instalar: **Git**, **.NET SDK 10**, **Node.js LTS** (a partir do Dia 7), **VS Code** com a extensão **C# Dev Kit**; Docker (opcional, Semana 3).
   ```powershell
   winget install Git.Git
   winget install Microsoft.DotNet.SDK.10
   winget install OpenJS.NodeJS.LTS
   winget install Microsoft.VisualStudioCode
   ```
   Feche e reabra o terminal e confira: `git --version`, `dotnet --version`, `node --version`.
2. Clonar e abrir:
   ```powershell
   git clone https://github.com/devSelso/mentoria-30-dias.git
   cd mentoria-30-dias
   code .
   ```
3. **Antes de começar a estudar:** `git pull` (pega o que eu subi de outro computador).
   **Ao terminar:** `git add .`, `git commit -m "..."`, `git push`.
