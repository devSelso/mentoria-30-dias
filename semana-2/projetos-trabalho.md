# Semana 2 – Ligando com os projetos do trabalho (30 min)

Foco: o **CRM Splash** (React + Vite + TS, React Router, Tailwind, shadcn/ui, Recharts, dnd-kit). Agora você tem vocabulário para ler esse código.

## 1. Estrutura (10 min)
Abra o repositório `splash-sites/crm-splash` e responda:
- Onde está o `main.tsx`? Onde o router é configurado? Quais são as rotas?
- Como as pastas estão organizadas (`components/`, `pages/`, `hooks/`, `lib/`...)? Por que separar assim?
- Ache um componente com **props tipadas**. Ache um que tenha **estado**. Ache um `useEffect`: quais são as dependências e o que ele faz? Tem função de limpeza? Deveria ter?

## 2. Bibliotecas (10 min)
- **shadcn/ui:** não é uma biblioteca instalada como as outras: os componentes são **copiados** para dentro do projeto (`components/ui/`). Por que isso é útil? Abra o `Button` e veja: ele é Tailwind por baixo.
- **Recharts:** ache um gráfico. Qual é o formato dos dados que ele recebe (array de objetos com quais campos)? De onde vêm esses dados?
- **dnd-kit:** onde está o arrastar e soltar? Ao soltar um card em outra coluna, o que acontece com o **estado**? E com o banco (Supabase)? O que acontece se a requisição falhar: a tela volta ao estado anterior?

## 3. Perguntas de entrevistador (10 min, em voz alta)
1. "Como o estado é gerenciado no CRM? Por que vocês não usaram Redux?"
2. "Como os dados chegam aos gráficos? Onde fica o loading e o erro?"
3. "Como você implementou o kanban de arrastar e soltar? Como evita que a tela fique diferente do banco?"
4. "Se o CRM começasse a ficar lento com 5.000 clientes na lista, o que você investigaria?"

Anote no `PROGRESSO.md` o que você não soube responder.
