# Semana 1 – Ligando com os projetos do trabalho (30 min)

Objetivo: usar o que você aprendeu nesta semana para **entender e defender** o Gradatim e o CRM em entrevista.
Abra os repositórios (`splash-sites/saas-psicologia` e `splash-sites/crm-splash`) e investigue com o mentor.

## 1. Git no dia a dia da Splash (10 min)
Rode no repositório do Gradatim:
```powershell
git log --oneline -20
git branch -a
```
- Os commits seguem algum padrão (Conventional Commits)? As mensagens explicam **o que** e **por quê**?
- Vocês usam branches e pull requests, ou commitam direto na `main`?
- Existe `.gitignore`? O que tem nele? Existe algum `.env` versionado? (Se existir: problema de segurança, avise o time.)

## 2. HTTP entre o navegador e o Supabase (15 min)
O `supabase-js` parece "mágica", mas por baixo é **HTTP**.
1. Rode o Gradatim localmente, abra o DevTools → Network e faça uma ação (ex.: abrir a agenda).
2. Ache os requests para `*.supabase.co`. Anote:
   - o **método** e o **caminho** (algo como `/rest/v1/agendamentos?select=...`);
   - os **headers** `apikey` e `Authorization: Bearer ...`;
   - o **status code** e o corpo da resposta.
3. Responda:
   - O `supabase.from('tabela').select()` vira qual método HTTP? E o `.insert()`? E o `.delete()`?
   - O que vai no `Authorization`? (Spoiler: um JWT. Você vai entender por dentro no Dia 14.)
   - A chave `anon` fica visível no navegador. Isso é um problema? O que protege os dados, então? (Spoiler: RLS, Semana 3.)

## 3. Perguntas de entrevistador (5 min, em voz alta)
1. "Me conta o fluxo de trabalho com Git na sua empresa."
2. "Quando o front do Gradatim busca os agendamentos, o que acontece na rede?"
3. "O que acontece se der erro na requisição? Que status code vocês tratam?"

Anote no `PROGRESSO.md` o que você não soube responder.
