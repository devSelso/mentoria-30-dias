# Dia 13 – Leitura: EF Core, camadas, DTOs, validação, erros e configuração

Tempo: ~70 min. Doc: https://learn.microsoft.com/pt-br/ef/core/

---

## Parte A – Lógica: pilha e fila na prática (em C#)
Você já viu `Stack` e `Queue` no Dia 4. Hoje, problemas em que elas são **a** solução:
- **Pilha** quando você precisa do "último pendente": desfazer, expressões, navegação "voltar".
- **Fila** quando a ordem de chegada importa: atendimento, processamento em lote, busca em largura.

Avaliar uma expressão em **notação polonesa reversa** (o operador vem depois dos números) é um uso clássico de pilha:
```
"3 4 + 2 *"  significa  (3 + 4) * 2
lê 3 → empilha       [3]
lê 4 → empilha       [3, 4]
lê + → desempilha 4 e 3, empilha 3+4   [7]
lê 2 → empilha       [7, 2]
lê * → desempilha 2 e 7, empilha 7*2   [14]
fim → resultado = topo = 14
```

---

## Parte B – Conteúdo

### 1. ORM: o que é e por que usar
**ORM** (*Object-Relational Mapper*) traduz entre **classes C#** e **tabelas SQL**. Você escreve LINQ, ele gera o SQL.
- ✅ Produtividade, tipos verificados, proteção contra SQL injection, migrations.
- ⚠️ Esconde o SQL: se você não sabe SQL (ontem!), vai escrever consultas lentas sem perceber.

### 2. Configurando o EF Core com PostgreSQL
```powershell
dotnet add package Npgsql.EntityFrameworkCore.PostgreSQL
dotnet add package Microsoft.EntityFrameworkCore.Design
dotnet tool install --global dotnet-ef
```

**Entidade** (vira tabela):
```csharp
public class Produto
{
    public int Id { get; set; }                 // "Id" vira PK por convenção
    public string Nome { get; set; } = "";
    public decimal Preco { get; set; }
    public int CategoriaId { get; set; }        // FK
    public Categoria Categoria { get; set; } = null!;  // navegação
}

public class Categoria
{
    public int Id { get; set; }
    public string Nome { get; set; } = "";
    public List<Produto> Produtos { get; set; } = [];  // 1:N
}
```

**DbContext** (a "sessão" com o banco):
```csharp
public class LojaDbContext(DbContextOptions<LojaDbContext> options) : DbContext(options)
{
    public DbSet<Produto> Produtos => Set<Produto>();
    public DbSet<Categoria> Categorias => Set<Categoria>();

    protected override void OnModelCreating(ModelBuilder mb)
    {
        mb.Entity<Produto>().Property(p => p.Nome).HasMaxLength(100).IsRequired();
        mb.Entity<Produto>().Property(p => p.Preco).HasPrecision(10, 2);
        mb.Entity<Categoria>().HasIndex(c => c.Nome).IsUnique();
    }
}
```

**Registro na DI** (no `Program.cs`), com a connection string vinda da configuração:
```csharp
builder.Services.AddDbContext<LojaDbContext>(opt =>
    opt.UseNpgsql(builder.Configuration.GetConnectionString("Padrao")));
```
O `DbContext` é registrado como **Scoped**: um por request. (Lembra da tabela do Dia 11?)

### 3. Migrations: versionando o banco
```powershell
dotnet ef migrations add CriarTabelas     # gera o C# com as mudanças do modelo
dotnet ef database update                 # aplica no banco
```
- Cada migration é um arquivo na pasta `Migrations/`, e vai para o Git: é o **histórico do esquema**.
- Mudou uma entidade? Nova migration → `database update`.
- Abra a migration gerada e compare com o `banco.sql` que você escreveu ontem.

### 4. CRUD com EF Core (sempre async)
```csharp
// Listar com filtro (o Where vira WHERE no SQL)
var baratos = await db.Produtos
    .Where(p => p.Preco < 100)
    .OrderBy(p => p.Nome)
    .AsNoTracking()               // só leitura: mais rápido
    .ToListAsync();

// Buscar por id
var produto = await db.Produtos.FindAsync(id);   // null se não existir

// JOIN: carregar a navegação
var comCategoria = await db.Produtos.Include(p => p.Categoria).ToListAsync();

// Criar
db.Produtos.Add(new Produto { Nome = "Mouse", Preco = 89.9m, CategoriaId = 1 });
await db.SaveChangesAsync();      // só aqui o INSERT acontece

// Alterar: busca, altera a propriedade, salva (o EF detecta a mudança: "change tracking")
produto.Preco = 79.9m;
await db.SaveChangesAsync();

// Remover
db.Produtos.Remove(produto);
await db.SaveChangesAsync();
```
- Veja o SQL gerado: em `appsettings.Development.json`, coloque o nível de log `"Microsoft.EntityFrameworkCore.Database.Command": "Information"`.
- ⚠️ **Problema N+1:** percorrer 100 produtos e acessar `p.Categoria` de cada um sem `Include` pode gerar 101 consultas. Use `Include` ou `Select` para trazer só o que precisa.
- O `IQueryable` só executa no `ToListAsync`/`FirstOrDefaultAsync`/... (a execução adiada do Dia 4!). Até lá, você está **montando** o SQL.

### 5. Arquitetura em camadas
Endpoints gordos (validação + regra de negócio + banco, tudo junto) ficam impossíveis de testar e manter. Separe:
```
Endpoint (HTTP)         → recebe o request, chama o serviço, escolhe o status code
   ↓
Service (regra de negócio) → valida, aplica as regras ("não pode concluir tarefa de outro usuário")
   ↓
Repository / DbContext  → conversa com o banco
```
```csharp
public interface IProdutoService
{
    Task<List<ProdutoResponse>> ListarAsync();
    Task<ProdutoResponse?> BuscarAsync(int id);
    Task<ProdutoResponse> CriarAsync(CriarProdutoRequest req);
}

app.MapGet("/produtos/{id:int}", async (int id, IProdutoService service) =>
{
    var p = await service.BuscarAsync(id);
    return p is null ? Results.NotFound() : Results.Ok(p);
});
```
Muita gente usa o `DbContext` direto no service (ele já é um "repositório"). Outros criam `IProdutoRepository`. Os dois são aceitos; o importante é a **regra de negócio não ficar no endpoint**.

### 6. DTOs: não exponha a entidade
**DTO** (*Data Transfer Object*) = o formato do que **entra** e **sai** da API, separado da entidade do banco.
```csharp
public record CriarProdutoRequest(string Nome, decimal Preco, int CategoriaId);
public record ProdutoResponse(int Id, string Nome, decimal Preco, string Categoria);
```
Por quê?
- Segurança: a entidade `Usuario` tem `SenhaHash`. Devolver a entidade **vaza** o hash.
- *Overposting*: se o POST recebe a entidade, o cliente pode mandar `"Id": 1` ou `"EhAdmin": true`.
- Liberdade: dá para mudar o banco sem quebrar quem usa a API.
- Ciclos: `Produto → Categoria → Produtos → ...` quebra a serialização JSON.

### 7. Validação
**DataAnnotations** nos DTOs:
```csharp
public record CriarProdutoRequest(
    [property: Required, StringLength(100, MinimumLength = 2)] string Nome,
    [property: Range(0.01, 1_000_000)] decimal Preco,
    int CategoriaId);
```
No .NET 10, as minimal APIs validam DataAnnotations automaticamente com `builder.Services.AddValidation();`: request inválido → 400 com os erros, sem você escrever `if`. (Se der problema, a alternativa popular é a biblioteca **FluentValidation**.)

Validação de **formato** fica no DTO; validação de **regra de negócio** ("a categoria existe?", "o e-mail já está em uso?") fica no service.

### 8. Tratamento de erros: ProblemDetails
Padrão de corpo de erro em APIs HTTP (RFC 9457):
```json
{ "type": "...", "title": "Not Found", "status": 404, "detail": "Produto 42 não existe." }
```
```csharp
builder.Services.AddProblemDetails();
app.UseExceptionHandler();      // exceção não tratada → 500 em formato ProblemDetails, sem vazar a stack trace
app.UseStatusCodePages();       // 404 e afins também viram ProblemDetails

return Results.Problem(detail: "E-mail já cadastrado.", statusCode: 409);
```
**Nunca** devolva a mensagem/stack trace da exceção para o cliente em produção: ela revela detalhes internos.

### 9. Configuração e segredos
- `appsettings.json`: configuração comum (vai para o Git).
- `appsettings.Development.json`: sobrescreve em desenvolvimento.
- **Variáveis de ambiente**: sobrescrevem tudo. É assim que se configura em produção. (`ConnectionStrings__Padrao` = `ConnectionStrings:Padrao`.)
- **User Secrets**: segredos **locais**, guardados **fora** da pasta do projeto (não vão para o Git):
```powershell
dotnet user-secrets init
dotnet user-secrets set "ConnectionStrings:Padrao" "Host=localhost;Port=5432;Database=tarefas;Username=postgres;Password=postgres"
```
`builder.Configuration.GetConnectionString("Padrao")` lê de todas essas fontes, na ordem de prioridade.

⚠️ Senha em `appsettings.json` commitado = senha vazada. É o equivalente ao `.env` no mundo Node (o Gradatim tem um `.env.local`?).

---

## Checklist
- [ ] Sei o que é um ORM, as vantagens e o risco
- [ ] Sei criar entidades, DbContext e registrar na DI
- [ ] Sei criar e aplicar migrations, e por que elas vão para o Git
- [ ] Sei fazer o CRUD async, usar `Include` e `AsNoTracking`, e o que é N+1
- [ ] Sei explicar as camadas Endpoint → Service → Banco
- [ ] Sei por que usar DTO em vez da entidade
- [ ] Sei a diferença entre validação de formato e de regra de negócio
- [ ] Sei onde guardar a connection string em dev e em produção
