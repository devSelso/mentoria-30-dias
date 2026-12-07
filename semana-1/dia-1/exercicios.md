# Dia 1 – Exercícios

Ordem do dia: Git (feito) → **lógica** (leia `leitura-logica.md`) → **conteúdo** (leia `leitura-web.md`) → projeto → fechamento.

## Preparação (uma vez só)
Na **raiz da pasta da mentoria** (confira o prompt!):
```powershell
dotnet new gitignore
```
Cria um `.gitignore` que manda o Git ignorar `bin/` e `obj/` (gerados a cada `dotnet run`) e outras pastas geradas.

Projeto dos exercícios de lógica:
```powershell
dotnet new console -o semana-1/dia-1/logica
```
Escreva tudo em `semana-1/dia-1/logica/Program.cs`, separando com comentários (`// Exercício 1`). Para rodar: entre na pasta `logica` e use `dotnet run`.
Dica: comente o que não está testando (`Ctrl+K Ctrl+C`; descomentar: `Ctrl+K Ctrl+U`).

---

## A. Lógica (1h) – leia antes `leitura-logica.md`
Para cada exercício: **leia um valor do teclado**, processe e mostre o resultado. Faça um **teste de mesa** num comentário abaixo do código.

1. **Par ou ímpar:** leia um inteiro e mostre `"zero"`, `"par"` ou `"ímpar"`. Teste com `0`, `4`, `7`, `-3`, `-8`. Funcionou com os negativos? Por quê?
2. **Soma até N:** leia N e mostre a soma de 1 até N (N = 5 → 15).
   - Versão 2: some só os múltiplos de 3 **ou** de 5 (N = 10 → 33).
   - Desafio: versão 1 **sem laço**. (Pista: some o primeiro com o último, o segundo com o penúltimo...)
3. **Contar vogais:** leia uma palavra e mostre quantas vogais tem (`"casa"` → 2). Teste com `"ÁRVORE"`. Deu o esperado? Ajuste para maiúsculas e acentos contarem.

---

## B. Conteúdo (2h30) – leia antes `leitura-web.md`
Escreva no `notas.md`, com suas palavras, um resumo de cada parte da leitura. Depois:

1. **DNS na prática:** rode e explique o que apareceu.
   ```powershell
   nslookup github.com
   ```
2. **HTTP na prática:** o `-i` mostra os headers da resposta. Identifique: status code, `Content-Type` e o corpo.
   ```powershell
   curl.exe -i https://viacep.com.br/ws/01001000/json/
   ```
   Agora troque por um CEP inválido (`00000000`) e por um formato inválido (`123`). Que status codes vieram? Faz sentido com a tabela da leitura?
3. **DevTools:** abra qualquer site com `F12` → Network → recarregue. Escolha 3 requests e anote: método, status, tipo de conteúdo e tempo.
4. **Classifique** o status code adequado (sem pesquisar):
   - a) cadastrou um usuário com sucesso
   - b) tentou ver a tarefa 999, que não existe
   - c) mandou um e-mail inválido no cadastro
   - d) acessou `/admin` logado como usuário comum
   - e) acessou `/minhas-tarefas` sem estar logado
   - f) o banco de dados caiu
   - g) apagou uma tarefa e não há nada para devolver
5. **Git (no `notas.md`):**
   - Diferença entre working directory, staging area e commit.
   - Por que cada pasta `semana-N` tem um README?
   - Para que serve o `.gitignore`?
6. **Branch na prática:** crie uma branch `teste-branch`, faça um commit qualquer nela (ex.: uma linha no `notas.md`), volte para a `main` e veja o arquivo. Depois faça o merge. Explique o que aconteceu em cada passo.

---

## C. Projeto da semana (1h) – CLI de tarefas
Ainda sem código. Crie `semana-1/cli-tarefas/PLANEJAMENTO.md` e escreva:
- Quais funcionalidades a CLI terá (adicionar, listar, concluir, remover, sair...).
- Para cada uma: **entrada → processamento → saída**.
- Que informações uma tarefa precisa guardar?
- Desenhe (em texto) como o menu vai aparecer no terminal.

---

## D. Fechamento (15 min) – responda em voz alta, como em entrevista
1. "O que acontece quando eu digito `google.com` no navegador e aperto Enter?"
2. "Qual a diferença entre PUT e PATCH? E entre 401 e 403?"
3. "Como você trabalha com Git no dia a dia?"

Depois: atualizar o PROGRESSO.md (com o mentor), `git add .`, `git commit`, `git push`.
