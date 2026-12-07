# Dia 11 – Leitura: HTTP a fundo, REST e ASP.NET Core Web API

Tempo: ~60 min. Doc: https://learn.microsoft.com/pt-br/aspnet/core/fundamentals/minimal-apis

---

## Parte A – Lógica: janela deslizante (sliding window) em C#
Para problemas sobre **trechos contíguos** de um array/string ("a maior soma de k elementos seguidos", "o maior trecho sem repetir").

Ingênuo: para cada posição, somar os k seguintes → O(n·k).
Janela deslizante: calcule a primeira janela; depois, a cada passo, **some quem entra e subtraia quem sai** → O(n).
```
[2, 1, 5, 1, 3, 2], k = 3
janela [2,1,5] = 8
anda 1: sai 2, entra 1 → 8 - 2 + 1 = 7   ([1,5,1])
anda 1: sai 1, entra 3 → 7 - 1 + 3 = 9   ([5,1,3])
...
```
Variação: janela de tamanho **variável**, com dois índices (`inicio`, `fim`): o `fim` avança sempre; o `inicio` avança quando a janela fica "inválida".

---

## Parte B – Conteúdo

### 1. REST: um jeito de desenhar APIs HTTP
- **Recursos** são substantivos no plural, na URL: `/tarefas`, `/tarefas/42`, `/usuarios/7/tarefas`.
- **Ações** são os métodos HTTP: o verbo **não** vai na URL (❌ `/criarTarefa`, ❌ `/tarefas/deletar/42`).
- **Stateless:** cada request traz tudo o que precisa (inclusive a identificação do usuário).
- **Representação** em JSON.

| Ação | Método + rota | Sucesso | Erros comuns |
|---|---|---|---|
| Listar | `GET /tarefas` | 200 + lista | – |
| Buscar uma | `GET /tarefas/42` | 200 + item | 404 |
| Criar | `POST /tarefas` | **201** + item + header `Location` | 400/422 (dados inválidos) |
| Substituir | `PUT /tarefas/42` | 200 ou 204 | 400, 404 |
| Alterar parte | `PATCH /tarefas/42` | 200 ou 204 | 400, 404 |
| Remover | `DELETE /tarefas/42` | **204** (sem corpo) | 404 |

Filtros, ordenação e paginação vão na **query string**: `GET /tarefas?concluida=false&pagina=2&tamanho=20`.

### 2. Headers que você precisa conhecer
| Header | Para quê |
|---|---|
| `Content-Type: application/json` | o formato do **corpo que estou enviando** |
| `Accept: application/json` | o formato que **aceito receber** |
| `Authorization: Bearer <token>` | quem sou eu (Dia 14) |
| `Location: /tarefas/42` | onde está o recurso recém-criado (no 201) |
| `Access-Control-Allow-Origin` | CORS (Dia 14) |

### 3. ASP.NET Core: criando a API
```powershell
dotnet new webapi -o semana-3/api-tarefas
cd semana-3/api-tarefas
dotnet run
```
O terminal mostra a porta (ex.: `http://localhost:5123`). O template cria um exemplo (`/weatherforecast`). Pode apagar.

O `Program.cs` tem 3 fases:
```csharp
var builder = WebApplication.CreateBuilder(args);   // 1. configuração + serviços (DI)
builder.Services.AddOpenApi();

var app = builder.Build();                           // 2. pipeline de middlewares
if (app.Environment.IsDevelopment())
    app.MapOpenApi();                                // documento em /openapi/v1.json

app.MapGet("/ping", () => "pong");                   // 3. endpoints

app.Run();
```

### 4. Minimal APIs: endpoints
```csharp
var produtos = new List<Produto>
{
    new(1, "Mouse", 80m),
    new(2, "Teclado", 150m),
};

var grupo = app.MapGroup("/produtos");

grupo.MapGet("/", () => Results.Ok(produtos));

grupo.MapGet("/{id:int}", (int id) =>
{
    var p = produtos.FirstOrDefault(x => x.Id == id);
    return p is null ? Results.NotFound() : Results.Ok(p);
});

grupo.MapPost("/", (CriarProdutoRequest req) =>
{
    if (string.IsNullOrWhiteSpace(req.Nome))
        return Results.BadRequest(new { erro = "Nome é obrigatório." });

    var novo = new Produto(produtos.Max(x => x.Id) + 1, req.Nome, req.Preco);
    produtos.Add(novo);
    return Results.Created($"/produtos/{novo.Id}", novo);
});

// Query string: /produtos/busca?nome=mou
grupo.MapGet("/busca", (string? nome) => ...);

record Produto(int Id, string Nome, decimal Preco);
record CriarProdutoRequest(string Nome, decimal Preco);
```
- **Model binding:** o ASP.NET preenche os parâmetros sozinho: `{id}` vem da rota, um tipo complexo vem do **corpo JSON**, tipos simples que não estão na rota vêm da **query string**.
- `{id:int}` é uma **restrição de rota**: `/produtos/abc` nem entra nesse endpoint.
- `Results.Ok`, `Created`, `NoContent`, `NotFound`, `BadRequest`... escolhem o status code. Use a tabela do REST.
- ⚠️ Essa lista em memória **some** quando a API reinicia, e não é segura com vários requests ao mesmo tempo. É só para aprender; no Dia 13 vira banco de dados.

**Controllers (o outro estilo):** muitas empresas usam classes `Controller` com atributos (`[HttpGet]`, `[Route]`). Os conceitos são os mesmos. Para ver como é: `dotnet new webapi --use-controllers -o exemplo-controllers`. Saiba ler os dois estilos.

### 5. Testando a API
- **Arquivo `.http`** (o template já cria um): no VS Code, clique em "Send Request" acima de cada request.
  ```http
  @base = http://localhost:5123

  GET {{base}}/produtos

  ###
  POST {{base}}/produtos
  Content-Type: application/json

  { "nome": "Monitor", "preco": 900 }
  ```
- `curl.exe`, Insomnia ou Postman também servem.
- **Interface visual da documentação:** o .NET 10 gera o documento OpenAPI, mas não vem com tela. Para ter uma: `dotnet add package Scalar.AspNetCore` e `app.MapScalarApiReference();` (abre em `/scalar`).

### 6. Middleware: o pipeline de requisições
Todo request passa por uma **fila de middlewares**, na ordem em que foram registrados. Cada um pode agir antes e depois do próximo:
```
request → [log] → [tratamento de erro] → [CORS] → [autenticação] → [autorização] → endpoint
response ←  [log] ← ...
```
```csharp
app.Use(async (context, next) =>
{
    var inicio = DateTime.UtcNow;
    await next(context);                       // chama o próximo da fila
    var ms = (DateTime.UtcNow - inicio).TotalMilliseconds;
    Console.WriteLine($"{context.Request.Method} {context.Request.Path} → {context.Response.StatusCode} ({ms:F0}ms)");
});
```
**A ordem importa:** autenticação precisa vir antes da autorização; o tratamento de erro precisa vir antes de quem pode lançar erro.

### 7. Injeção de dependência (DI)
Em vez de cada classe criar as suas dependências com `new`, ela **pede** pelo construtor (ou pelo parâmetro do endpoint), e o ASP.NET **entrega**.
```csharp
public interface IRelogio { DateTime Agora(); }
public class RelogioSistema : IRelogio { public DateTime Agora() => DateTime.Now; }

builder.Services.AddSingleton<IRelogio, RelogioSistema>();   // registra

app.MapGet("/hora", (IRelogio relogio) => relogio.Agora());  // recebe pronto
```
**Por quê?** O endpoint depende de uma **interface**, não da implementação. Nos testes (Dia 15), você troca por um `RelogioFalso` que devolve sempre a mesma hora.

**Tempo de vida** (cai em entrevista):
| Registro | Uma instância por... | Exemplo |
|---|---|---|
| `AddSingleton` | aplicação inteira | cache, configuração |
| `AddScoped` | **request** | `DbContext`, serviços de negócio |
| `AddTransient` | cada vez que alguém pede | serviços leves, sem estado |

---

## Checklist
- [ ] Sei desenhar as rotas REST de um recurso, com os status codes certos
- [ ] Sei de onde o ASP.NET tira cada parâmetro (rota, query, corpo)
- [ ] Sei criar endpoints com `MapGet/MapPost/...` e devolver o status certo
- [ ] Sei testar a API com um arquivo `.http`
- [ ] Sei o que é middleware e por que a ordem importa
- [ ] Sei o que é DI, por que usar interface e a diferença entre Singleton, Scoped e Transient
