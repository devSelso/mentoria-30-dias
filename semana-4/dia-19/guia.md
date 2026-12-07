# Dia 19 – Deploy e README

## Revisão (15 min, sem consulta)
Recharts, filtros na URL, tratamento de erro no front.

---

## A. Lógica: simulação de live coding (1h)
Peça ao mentor um problema **surpresa** de nível fácil/médio. Regras de entrevista:
1. Repita o problema com suas palavras e faça perguntas (entradas vazias? negativos?).
2. Explique a ideia **antes** de codar. Comece pela solução simples; depois otimize.
3. Pense em voz alta enquanto codifica.
4. Teste com exemplos, incluindo os de borda.
5. Diga o Big O.
O mentor avalia comunicação e raciocínio, não só a resposta.

---

## B. Deploy (2h30)
Ordem: **banco → API → front** (cada um precisa do endereço do anterior).

1. **Banco: Neon**
   - Crie o projeto em neon.tech e copie a connection string.
   - Converta para o formato do Npgsql: `Host=...;Database=...;Username=...;Password=...;SSL Mode=Require`.
   - Aplique as migrations no banco de produção (`dotnet ef database update --connection "..."`). Nunca commite essa string.
2. **API: Render (com Docker) ou Railway**
   - O Render não tem suporte nativo a .NET: o caminho é um **Dockerfile**. Pesquise "Dockerfile ASP.NET Core multi-stage" e **escreva o seu**, entendendo cada linha (estágio `sdk` para compilar, estágio `aspnet` para rodar). Teste localmente com `docker build` e `docker run` antes.
   - A API precisa escutar na porta que a plataforma informa (variável `PORT`; pesquise como configurar `ASPNETCORE_HTTP_PORTS` ou `ASPNETCORE_URLS`).
   - **Variáveis de ambiente** na plataforma: `ConnectionStrings__Padrao`, `Jwt__Chave` (uma chave nova e longa, diferente da de desenvolvimento), `Jwt__Emissor`, `Jwt__Audiencia`.
   - Teste a API publicada pelo `.http` (troque a `@base`).
   - ⚠️ No plano grátis, a API "dorme" e o primeiro request demora. Normal; mencione no README.
3. **Front: Vercel**
   - Root Directory = `web`; variável `VITE_API_URL` = a URL da API publicada; `vercel.json` com o rewrite da SPA.
4. **CORS de produção:** adicione a URL da Vercel na política da API e publique de novo.
5. Teste completo em produção: registrar, login, transações, filtros, gráfico, sair.

---

## C. README de portfólio (1h)
O README é a **primeira coisa** que o recrutador vê. Inclua:
- Nome e uma frase sobre o projeto; **link do deploy** no topo.
- Print ou GIF das telas.
- Funcionalidades.
- **Stack** (com versões principais) e **arquitetura** (um diagrama simples: React → API → PostgreSQL).
- **Decisões técnicas** e o porquê (decimal para dinheiro, JWT, filtro por usuário, GROUP BY no banco, DTOs...). É isso que diferencia você.
- Como rodar localmente (passo a passo testado num clone limpo!).
- Como rodar os testes.
- Próximos passos.

Depois: fixe o repositório no seu perfil do GitHub e atualize o currículo/LinkedIn com o projeto (o mentor revisa o texto).

---

## D. Fechamento (15 min)
- Pitch de 2 minutos do projeto, em voz alta (cronometrado).
- `PROGRESSO.md` com os links (repo + deploy).
