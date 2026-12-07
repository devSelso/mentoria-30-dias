# Dia 20 – Simulação de entrevista técnica e comportamental

O mentor faz o papel de entrevistador(a) de uma vaga **júnior full stack remota** (C#/.NET + React). Simulação completa, sem consulta, depois feedback.

## Preparação (30 min, antes da simulação)
- Releia o `PROGRESSO.md` (pontos fracos) e as suas `notas.md`.
- Prepare 4 histórias no formato **STAR** (Situação, Tarefa, Ação, Resultado), uma para cada:
  1. um problema técnico difícil que você resolveu;
  2. um erro seu e o que aprendeu;
  3. um conflito ou desacordo no trabalho;
  4. uma vez em que você aprendeu algo rápido.
  Use a Splash, a Cervantes e a Next Fit (sucesso do cliente é ótimo para "entender o usuário").
- Tenha os links abertos: GitHub, deploy do `financas`.

---

## Parte 1 – Comportamental (30 min)
1. "Me fale sobre você." (2 min: quem é, o que faz hoje, o que busca. Treine!)
2. "Por que você quer trabalhar como desenvolvedor? E por que remoto?"
3. "Você usa IA para programar? Como?" → seja honesto: use, mas mostre que entende o que o código faz, revisa e testa. Esta mentoria é a sua prova.
4. "Conte um bug difícil que você resolveu." (STAR)
5. "Conte um erro que você cometeu."
6. "Como você lida com prazo apertado?"
7. "Como você aprende uma tecnologia nova?"
8. "Onde você se vê em 2 anos?"
9. "O que a sua experiência em sucesso do cliente agrega a um time de desenvolvimento?"

## Parte 2 – Projetos (30 min)
**Financas (o seu projeto):**
- "Me mostra o projeto." (pitch de 2 min + demonstração)
- "Por que essa arquitetura? Por que DTOs?"
- "Como você garante que um usuário não vê os dados de outro?"
- "Como você trata dinheiro no back e no banco?"
- "O que você faria diferente? Como escalaria para 100 mil usuários?"

**Gradatim / CRM (os do currículo):**
- "Explique a autenticação do Gradatim e o RLS."
- "Qual foi a sua participação, exatamente? O que foi feito com IA, e como você validou?"
- "No CRM, como funciona o kanban de arrastar e soltar? E os gráficos?"
- "Por que Supabase e não um back-end próprio? Quais as desvantagens?" (dependência do fornecedor, regras no banco, custo, limites)
- "Next.js App Router: o que são server components? Onde rodam?"

## Parte 3 – Perguntas técnicas (40 min)
O mentor sorteia ~15 destas.

**Web e HTTP**
- O que acontece quando você digita uma URL?
- Métodos HTTP, idempotência, status codes (401 vs 403, 400 vs 422).
- O que é REST? O que é CORS?

**C# e .NET**
- Tipo de valor vs referência. `struct` vs `class`.
- `decimal` vs `double`.
- `IEnumerable` vs `IQueryable` vs `List`.
- `async/await` e `Task`: o que acontece com a thread durante um `await`?
- O que é injeção de dependência? Singleton, Scoped e Transient.
- O que é middleware? Ordem do pipeline.
- `record` vs `class`.
- O que é LINQ? O que é execução adiada?

**Banco de dados**
- INNER vs LEFT JOIN. WHERE vs HAVING.
- O que é normalização? E índice?
- O que é uma transação (ACID)?
- O que é o problema N+1?
- O que é um ORM? Vantagens e desvantagens.

**JavaScript, TypeScript e React**
- `==` vs `===`, `let`/`const`/`var`.
- Event loop; Promise; async/await.
- O que é closure?
- Props vs estado; por que não mutar o estado; `key`.
- `useEffect`: dependências e limpeza.
- Por que TypeScript?

**Segurança**
- Como guardar senhas?
- JWT: estrutura e riscos.
- SQL injection, XSS, IDOR: o que são e como prevenir.

**Qualidade e processo**
- Pirâmide de testes. Unitário vs integração.
- Seu fluxo com Git. O que é um pull request? Como resolver um conflito?
- Código limpo: o que é para você?

## Parte 4 – Live coding (30 min)
Um problema surpresa, fácil/médio, com as regras do Dia 19 (perguntar, explicar, codar falando, testar, Big O).

## Parte 5 – Suas perguntas para a empresa (5 min)
Sempre tenha 2 ou 3. Exemplos:
- "Como é o processo de code review e de deploy de vocês?"
- "Como é o onboarding de uma pessoa júnior? Tem alguém de referência?"
- "Quais os maiores desafios técnicos do time agora?"

---

## Depois da simulação: feedback e próximos 30 dias
O mentor registra no `PROGRESSO.md`:
- nota de 1 a 5 em: comunicação, fundamentos, C#/.NET, front-end, banco, segurança, projetos, live coding;
- as 5 perguntas em que você foi pior → viram o plano de estudo das próximas semanas.

Ideias para continuar: estudar para a certificação de fundamentos da Microsoft (opcional), contribuir com testes no Gradatim, um segundo projeto com outro domínio, LeetCode/Beecrowd 3x por semana, inglês técnico (ler a doc em inglês e fazer entrevistas simuladas em inglês).

🎓 Parabéns por chegar aqui. Commit e push final.
