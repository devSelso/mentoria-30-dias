# Semana 3 – Ligando com os projetos do trabalho (30 min)

Foco: **login com Google OAuth e Row Level Security no Gradatim**. Esta é a parte do currículo que um entrevistador mais vai explorar.

## 1. Login com Google OAuth via Supabase (10 min)
Você implementou login **na mão** esta semana (bcrypt + JWT). No Gradatim, o Supabase Auth faz isso. Compare:
1. Ache no código onde o login é iniciado (algo como `supabase.auth.signInWithOAuth({ provider: 'google' })`).
2. Desenhe o fluxo:
   ```
   usuário clica "Entrar com Google"
   → vai para o Google, que pergunta "permitir acesso?"
   → Google redireciona de volta (callback) com um código
   → Supabase troca o código por uma sessão
   → o app recebe um JWT (access token) + refresh token
   ```
3. Onde fica a rota de **callback** no Next.js (App Router)? O que ela faz?
4. Onde a sessão é guardada (cookie? localStorage?)? Como o Next lê a sessão no **servidor** (middleware, server components)?
5. **Comparação:** o que o Supabase Auth faz que você fez à mão no Dia 14? (hash de senha? geração do JWT? expiração? refresh?) Por que é uma boa ideia **não** implementar OAuth do zero?

## 2. Row Level Security (RLS) (15 min)
No Dia 14 você evitou o IDOR filtrando **no código C#**: `WHERE usuario_id = @id`. O RLS faz esse filtro **dentro do Postgres**, automaticamente, em toda consulta.
1. Ache as policies (no Supabase: Dashboard → Authentication → Policies, ou nos arquivos de migration `supabase/migrations/*.sql`).
2. Uma policy típica é assim. Leia e explique cada linha:
   ```sql
   ALTER TABLE pacientes ENABLE ROW LEVEL SECURITY;

   CREATE POLICY "psicologo ve so seus pacientes"
   ON pacientes FOR SELECT
   USING (psicologo_id = auth.uid());
   ```
   - `auth.uid()` lê o `sub` do **JWT** que o front mandou (o mesmo conceito do Dia 14!).
   - `USING` filtra quais linhas o usuário **vê**; `WITH CHECK` controla o que ele pode **inserir/alterar**.
3. **Multi-tenant:** cada psicólogo é um "inquilino" (*tenant*). Como o Gradatim garante que o psicólogo A nunca veja o prontuário do B? Em que coluna isso se baseia?
4. Por que isso permite que a chave `anon` fique exposta no navegador sem vazar dados (a pergunta da Semana 1)?
5. Riscos: o que acontece com uma tabela **sem** RLS habilitado? E a chave `service_role`: onde ela pode ser usada? (Nunca no front!)
6. **Zod:** ache um schema do Zod. Ele valida o quê, onde (front, server action, rota)? Compare com as DataAnnotations do Dia 13.
7. **Testes:** o que os testes do Vitest cobrem? E os do Playwright (Dia 15: pirâmide)?

## 3. Perguntas de entrevistador (5 min, em voz alta)
1. "Como funciona a autenticação do Gradatim?"
2. "Explique o Row Level Security. Por que vocês escolheram RLS em vez de filtrar na aplicação?"
3. "Como você garante que um psicólogo não acessa os dados de outro? Como você testaria isso?"
4. "O que aconteceria se alguém pegasse a chave anon do Supabase no navegador?"
5. "Você implementaria autenticação do zero? Por quê?"

Anote no `PROGRESSO.md` o que você não soube responder.
