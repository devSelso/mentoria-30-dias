# Dia 14 – Leitura: autenticação, JWT, autorização, CORS e SQL injection

Tempo: ~70 min. Este é o dia mais cobrado em entrevista de back-end. Leia com calma.

---

## Parte A – Lógica: hashing na prática (em C#)
Hoje o `Dictionary` aparece de novo, agora com **chaves calculadas**: você inventa uma "assinatura" que é igual para os itens que devem ficar juntos.
```csharp
// Agrupar palavras pelo tamanho: a "assinatura" é o Length
var grupos = new Dictionary<int, List<string>>();
foreach (var p in new[] { "sol", "mar", "casa", "rio", "bola" })
{
    if (!grupos.ContainsKey(p.Length)) grupos[p.Length] = new List<string>();
    grupos[p.Length].Add(p);
}
// 3: sol, mar, rio | 4: casa, bola
```
Para anagramas, que assinatura deixa `"amor"` e `"roma"` iguais? Esse é o exercício.

---

## Parte B – Conteúdo

### 1. Autenticação vs autorização
- **Autenticação (AuthN):** **quem** é você? (login) → falhou: **401**.
- **Autorização (AuthZ):** o que você **pode** fazer? → falhou: **403** (ou **404**, para não revelar que o recurso existe).

### 2. Senhas: hash, nunca texto puro
- **Criptografia** é reversível (com a chave, você volta ao original).
- **Hash** é de mão única: dá para verificar, mas não para "desfazer".
- Senha se guarda com **hash lento e com salt**: **bcrypt**, **Argon2**, **PBKDF2**.
  - **Salt:** um valor aleatório misturado em cada senha → duas pessoas com a senha "123456" têm hashes **diferentes**, e tabelas pré-calculadas (*rainbow tables*) não funcionam.
  - **Lento de propósito (custo/work factor):** atrapalha quem tenta adivinhar bilhões de senhas por segundo.
- ❌ MD5 e SHA-256 puros **não** servem para senha: são rápidos demais.

```powershell
dotnet add package BCrypt.Net-Next
```
```csharp
string hash = BCrypt.Net.BCrypt.HashPassword("minhaSenha");   // o salt vai dentro do hash
bool ok = BCrypt.Net.BCrypt.Verify("minhaSenha", hash);       // true
```
Na tela de login, a mensagem é **genérica**: "e-mail ou senha inválidos". Dizer "e-mail não encontrado" permite descobrir quem tem conta.

### 3. JWT (JSON Web Token)
Depois do login, o servidor entrega um **token**; o cliente manda esse token em **todo** request: `Authorization: Bearer <token>`. (HTTP é stateless, lembra do Dia 1?)

Formato: `xxxxx.yyyyy.zzzzz`
```
HEADER   {"alg":"HS256","typ":"JWT"}                       (base64url)
PAYLOAD  {"sub":"42","email":"ana@x.com","exp":1765000000} (base64url) ← as "claims"
SIGNATURE HMACSHA256(header + "." + payload, CHAVE_SECRETA)
```
- ⚠️ O payload é **codificado, não criptografado**: qualquer um lê (cole um token em jwt.io). **Nunca** ponha senha ou dado sensível nele.
- A **assinatura** garante que ninguém alterou o conteúdo: mudou um byte do payload → assinatura inválida → 401.
- `exp` (expiração): tokens devem expirar (ex.: 1h). Um token vazado vale até expirar: o JWT não dá para "revogar" facilmente. (Por isso existem *refresh tokens*, um assunto para depois.)
- A **chave secreta** fica na configuração (user-secrets / variável de ambiente), **nunca** no Git, e precisa ser longa (≥ 32 bytes para HS256).

**JWT vs sessão com cookie:** na sessão, o servidor guarda o estado ("sessão abc = usuário 42") e o navegador manda um cookie. No JWT, o estado vai **dentro** do token e o servidor só confere a assinatura. Os dois são válidos; cada um tem trade-offs.

### 4. JWT no ASP.NET Core
```powershell
dotnet add package Microsoft.AspNetCore.Authentication.JwtBearer
```
```csharp
var chave = new SymmetricSecurityKey(Encoding.UTF8.GetBytes(builder.Configuration["Jwt:Chave"]!));

builder.Services
    .AddAuthentication(JwtBearerDefaults.AuthenticationScheme)
    .AddJwtBearer(opt =>
    {
        opt.TokenValidationParameters = new TokenValidationParameters
        {
            ValidateIssuer = true,   ValidIssuer = builder.Configuration["Jwt:Emissor"],
            ValidateAudience = true, ValidAudience = builder.Configuration["Jwt:Audiencia"],
            ValidateLifetime = true,
            ValidateIssuerSigningKey = true, IssuerSigningKey = chave,
        };
    });
builder.Services.AddAuthorization();

var app = builder.Build();
app.UseAuthentication();   // ← ordem importa: primeiro "quem é"
app.UseAuthorization();    // ← depois "o que pode"
```

**Gerando o token no login** (num serviço `TokenService`):
```csharp
var claims = new[]
{
    new Claim(JwtRegisteredClaimNames.Sub, usuario.Id.ToString()),
    new Claim(JwtRegisteredClaimNames.Email, usuario.Email),
};
var token = new JwtSecurityToken(
    issuer: emissor, audience: audiencia, claims: claims,
    expires: DateTime.UtcNow.AddHours(1),
    signingCredentials: new SigningCredentials(chave, SecurityAlgorithms.HmacSha256));
string jwt = new JwtSecurityTokenHandler().WriteToken(token);
```

**Protegendo rotas e descobrindo quem é o usuário:**
```csharp
var tarefas = app.MapGroup("/tarefas").RequireAuthorization();   // sem token válido → 401

tarefas.MapGet("/", async (ClaimsPrincipal user, ITarefaService service) =>
{
    var usuarioId = int.Parse(user.FindFirstValue(ClaimTypes.NameIdentifier)
                              ?? user.FindFirstValue(JwtRegisteredClaimNames.Sub)!);
    return Results.Ok(await service.ListarDoUsuarioAsync(usuarioId));
});
```
⚠️ O ASP.NET costuma **renomear** a claim `sub` para `ClaimTypes.NameIdentifier`; por isso o código tenta os dois.

### 5. Isolamento de dados entre usuários (a falha mais comum!)
Proteger a rota **não basta**. Se `GET /tarefas/7` busca só pelo id, o usuário A lê a tarefa do usuário B trocando o número na URL. Essa falha tem nome: **IDOR** (*Insecure Direct Object Reference*), e é uma das mais comuns do mundo.
```csharp
// ❌ busca só pelo id
db.Tarefas.FirstOrDefaultAsync(t => t.Id == id);
// ✅ busca pelo id E pelo dono
db.Tarefas.FirstOrDefaultAsync(t => t.Id == id && t.UsuarioId == usuarioId);
```
**Toda** consulta filtra pelo usuário logado. O Gradatim resolve isso **no banco**, com Row Level Security: o Postgres acrescenta esse filtro sozinho em toda consulta. Você vai comparar na sessão de projetos do trabalho.

### 6. CORS
O navegador aplica a **Same-Origin Policy**: um JS de `http://localhost:5173` (o React) **não pode ler** a resposta de `http://localhost:5123` (a API), porque a origem (protocolo + domínio + porta) é diferente... a não ser que a API **autorize** com headers CORS.
- Requests "não simples" (com `Authorization`, `PUT`/`DELETE`, JSON) disparam antes um **preflight**: um `OPTIONS` perguntando "posso?".
- CORS é uma proteção **do navegador**: o `curl` e o Postman ignoram. CORS **não** protege a sua API de quem não é navegador.

```csharp
builder.Services.AddCors(opt => opt.AddPolicy("front", p => p
    .WithOrigins("http://localhost:5173", "https://seu-app.vercel.app")
    .AllowAnyHeader()
    .AllowAnyMethod()));

app.UseCors("front");   // antes de UseAuthentication
```
❌ `AllowAnyOrigin()` em produção numa API com login: qualquer site poderia chamar a sua API em nome do usuário.

### 7. SQL injection
Acontece quando o dado do usuário é **concatenado** no SQL e passa a ser interpretado como **código**:
```csharp
// ❌ VULNERÁVEL
var sql = $"SELECT * FROM usuarios WHERE email = '{email}'";
// email digitado:  ' OR '1'='1
// SQL final:       SELECT * FROM usuarios WHERE email = '' OR '1'='1'   → devolve TODOS
```
Solução: **consultas parametrizadas**: o valor vai **separado** do SQL, e o banco o trata sempre como dado.
```csharp
// ✅ LINQ do EF Core: sempre parametrizado
db.Usuarios.Where(u => u.Email == email);

// ✅ SQL à mão, interpolado (o EF transforma em parâmetro)
db.Usuarios.FromSql($"SELECT * FROM usuarios WHERE email = {email}");

// ❌ FromSqlRaw com string montada por concatenação: vulnerável
db.Usuarios.FromSqlRaw("SELECT * FROM usuarios WHERE email = '" + email + "'");
```

---

## Checklist
- [ ] Sei a diferença entre autenticação e autorização (401 vs 403)
- [ ] Sei por que senha usa bcrypt (salt + lento) e não SHA-256
- [ ] Sei as 3 partes do JWT e por que não colocar dado sensível no payload
- [ ] Sei configurar JwtBearer, gerar token e proteger rotas
- [ ] Sei o que é IDOR e como evitar
- [ ] Sei o que é CORS, o preflight, e por que ele não protege contra o curl
- [ ] Sei mostrar um SQL injection e como prevenir
