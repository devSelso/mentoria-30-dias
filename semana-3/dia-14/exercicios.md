# Dia 14 – Exercícios

## Revisão (15 min, sem consulta)
ORM, migrations, N+1, DTO, camadas, configuração.

---

## A. Lógica em C# (1h) – leia antes a Parte A
Projeto: `semana-3/dia-14/logica`.
1. **Anagramas:** diga se duas palavras são anagramas (`"amor"`, `"roma"` → true). Faça de dois jeitos: ordenando os caracteres e contando com `Dictionary`. Qual o Big O de cada um?
2. **Agrupar anagramas:** `["amor","roma","sal","mora","las","ola"]` → `[[amor, roma, mora], [sal, las], [ola]]`.
3. **Primeiro duplicado:** dado um array de ids de login, devolva o **primeiro** id que aparece pela segunda vez, em O(n).

---

## B. Prática do conteúdo (2h30) – leia antes a Parte B
Resumo no `notas.md`.
1. **Hash:** num console, gere o hash bcrypt da mesma senha 3 vezes. Os hashes são iguais? E o `Verify` funciona com os três? Explique.
2. **Decifrando um JWT:** gere um token (exercício 4), cole em jwt.io e leia o payload. Altere um caractere do payload, use o token alterado na API e veja o 401.
3. **SQL injection de propósito:** num console com o pacote `Npgsql`, consulte a tabela `clientes` do banco da loja **concatenando** o e-mail digitado. Faça o ataque com `' OR '1'='1`. Depois corrija com parâmetro (`cmd.Parameters.AddWithValue`) e mostre que o ataque parou.
4. **Auth na API da loja** (`api-loja` de ontem):
   - entidade `Usuario` + migration; `POST /auth/registrar` (hash com bcrypt; e-mail único → 409) e `POST /auth/login` (devolve o JWT; erro genérico → 401);
   - chave, emissor e audiência do JWT nos **user-secrets**;
   - `POST/PUT/DELETE /produtos` exigem login; `GET` continua público;
   - teste pelo `.http`: sem token (401), com token (200/201), token expirado (ponha 1 minuto de expiração e espere).
5. **CORS:** crie uma página HTML simples (servida pelo Live Server, outra porta) que faz `fetch` na API. Veja o erro de CORS no console, depois configure a política e veja funcionar. Observe o preflight `OPTIONS` na aba Network.

---

## C. Projeto da semana (1h) – API de tarefas (parte 3: usuários)
- Entidade `Usuario`; `Tarefa` ganha `UsuarioId`. Migration.
- `/auth/registrar` e `/auth/login`.
- Todas as rotas `/tarefas` exigem login, e **cada usuário só vê e altera as próprias tarefas**.
- **Teste de IDOR:** crie dois usuários; com o token do usuário A, tente ler, alterar e apagar uma tarefa do B. Tem que dar 404 (ou 403). Documente o teste no `.http`.
- CORS liberado só para `http://localhost:5173` (o to-do React).

---

## D. Fechamento (15 min) – em voz alta
1. "Como você guarda senhas? Por que não SHA-256?"
2. "Explique o JWT. O payload é seguro?"
3. "O que é CORS? Ele protege a sua API?"
4. "O que é SQL injection e como você previne?"
5. "Como garantir que um usuário não acesse os dados de outro?"
