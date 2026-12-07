# Dia 11 – Exercícios

## Revisão (15 min, sem consulta)
Semana 2: event loop, props vs estado, `useEffect`, deploy de SPA.

---

## A. Lógica em C# (1h) – leia antes a Parte A
Projeto: `semana-3/dia-11/logica`.
1. **Maior soma de k seguidos:** `[2,1,5,1,3,2]`, k = 3 → 9. Faça a versão O(n·k) e a O(n).
2. **Média móvel:** dadas as vendas diárias, mostre a média de cada janela de 7 dias.
3. **Maior trecho sem repetir (intermediário):** o tamanho do maior trecho de uma string sem caracteres repetidos. `"abcabcbb"` → 3 (`"abc"`); `"pwwkew"` → 3 (`"wke"`). Pista: janela variável + `HashSet` ou `Dictionary`.

---

## B. Prática do conteúdo (2h30) – leia antes a Parte B
Resumo no `notas.md`.

1. **Desenho REST (no papel/notas):** uma API de biblioteca com livros, autores e empréstimos. Liste todas as rotas (método + caminho), o corpo de entrada, o status de sucesso e os de erro. Como seria "listar os livros de um autor"? E "devolver um empréstimo"?
2. **Primeira API:** projeto `semana-3/dia-11/api-produtos` com o CRUD **completo** de produtos em memória (GET lista, GET por id, POST, PUT, DELETE), com os status codes da tabela. Teste tudo por um arquivo `.http`, incluindo os casos de erro.
3. **Query string:** em `GET /produtos`, aceite `?precoMax=` e `?ordem=preco|nome`.
4. **Middleware de log:** registre método, caminho, status e tempo de cada request.
5. **DI:** crie `IGeradorId` com uma implementação que gera ids sequenciais, registre como **Singleton** e use no POST. Depois troque para **Transient** e observe o que acontece com os ids. Explique no `notas.md`.
6. **Controllers:** crie um projeto com `--use-controllers` e ache, no `WeatherForecastController`, os equivalentes de `MapGroup`, `MapGet` e `Results.Ok`.

---

## C. Projeto da semana (1h) – API de tarefas (parte 1: em memória)
`dotnet new webapi -o semana-3/api-tarefas`
- `record Tarefa(int Id, string Titulo, bool Concluida, DateTime CriadaEm)` (ou classe, se preferir).
- CRUD completo: `GET /tarefas` (filtro `?concluida=`), `GET /tarefas/{id}`, `POST /tarefas`, `PUT /tarefas/{id}`, `PATCH /tarefas/{id}/concluir`, `DELETE /tarefas/{id}`.
- Validação: título obrigatório, máximo de 100 caracteres → 400.
- Armazenamento por trás de uma interface `ITarefaRepositorio` registrada na DI (implementação em memória, como **Singleton**). Amanhã a gente pensa no banco; depois de amanhã você troca a implementação sem mexer nos endpoints.
- Arquivo `api-tarefas.http` cobrindo todas as rotas.

---

## D. Fechamento (15 min) – em voz alta
1. "O que é uma API REST? Como você nomeia as rotas?"
2. "Que status code você devolve ao criar? E ao apagar?"
3. "O que é injeção de dependência e qual a diferença entre Scoped e Singleton?"
