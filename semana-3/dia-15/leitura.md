# Dia 15 (sexta) – Leitura: testes com xUnit e ligando o React à API

Sexta: o bloco de lógica vira **revisão da semana** (veja `exercicios.md`). Leitura: ~50 min.

---

## 1. Por que testar
- Mudar o código **sem medo** (refatorar, atualizar biblioteca).
- O teste **documenta** o comportamento esperado.
- Em entrevista: "como você garante que o seu código funciona?" → "testes automatizados" é a resposta esperada.

**Pirâmide de testes:**
```
        /\        E2E (Playwright: navegador de verdade)    → poucos, lentos, caros
       /  \
      /----\      Integração (API + banco, HTTP de verdade) → alguns
     /      \
    /--------\    Unitários (uma classe/método isolado)     → muitos, rápidos
```

## 2. xUnit: o básico
```powershell
dotnet new xunit -o semana-3/api-tarefas.Tests
cd semana-3/api-tarefas.Tests
dotnet add reference ../api-tarefas/api-tarefas.csproj
dotnet test
```
```csharp
public class CalculadoraTests
{
    [Fact]                                   // um caso
    public void Somar_DoisPositivos_RetornaSoma()
    {
        // Arrange (prepara)
        var calc = new Calculadora();
        // Act (executa)
        var resultado = calc.Somar(2, 3);
        // Assert (confere)
        Assert.Equal(5, resultado);
    }

    [Theory]                                 // o mesmo teste com vários dados
    [InlineData(0, false)]
    [InlineData(4, true)]
    [InlineData(-3, false)]
    public void EhPar_VariosValores(int n, bool esperado)
    {
        Assert.Equal(esperado, Util.EhPar(n));
    }

    [Fact]
    public void Sacar_SemSaldo_LancaExcecao()
    {
        var conta = new Conta("Ana");
        Assert.Throws<InvalidOperationException>(() => conta.Sacar(100));
    }
}
```
- **AAA:** Arrange, Act, Assert. Um comportamento por teste.
- Nome do teste = `Metodo_Cenario_ResultadoEsperado`. Quando falhar, o nome diz o que quebrou.
- Teste também os **casos de erro e de borda** (vazio, zero, negativo, null, limite).

## 3. Testes unitários do service: isolando dependências
O `TarefaService` depende de `ITarefaRepositorio`. No teste unitário, você não quer um banco: crie uma implementação **falsa** (*fake*) em memória.
```csharp
class RepositorioFalso : ITarefaRepositorio
{
    public List<Tarefa> Tarefas { get; } = [];
    // implementa os métodos usando a lista
}

[Fact]
public async Task Criar_TituloVazio_LancaErroDeValidacao()
{
    var service = new TarefaService(new RepositorioFalso());
    await Assert.ThrowsAsync<ValidationException>(() => service.CriarAsync(new("", null), usuarioId: 1));
}
```
É aqui que a **interface + DI** do Dia 11 se paga. (Bibliotecas como **NSubstitute** ou **Moq** criam esses falsos automaticamente.)

## 4. Testes de integração: a API de verdade, em memória
O `WebApplicationFactory` sobe a sua API inteira **dentro do teste** e te dá um `HttpClient`:
```powershell
dotnet add package Microsoft.AspNetCore.Mvc.Testing
```
```csharp
public class TarefasApiTests(WebApplicationFactory<Program> factory)
    : IClassFixture<WebApplicationFactory<Program>>
{
    [Fact]
    public async Task GetTarefas_SemToken_Retorna401()
    {
        var client = factory.CreateClient();
        var resposta = await client.GetAsync("/tarefas");
        Assert.Equal(HttpStatusCode.Unauthorized, resposta.StatusCode);
    }

    [Fact]
    public async Task Registrar_Login_CriarTarefa_FluxoCompleto()
    {
        var client = factory.CreateClient();
        // 1. registrar  2. logar e pegar o token
        // 3. client.DefaultRequestHeaders.Authorization = new("Bearer", token);
        // 4. POST /tarefas → 201   5. GET /tarefas → contém a tarefa
    }
}
```
- Nas versões anteriores do .NET, era preciso adicionar `public partial class Program { }` no fim do `Program.cs` para o teste enxergar o `Program`. No .NET 10, isso não é mais necessário; se o compilador reclamar, adicione.
- **Banco nos testes:** use um banco **separado** (ex.: `tarefas_test`), configurado só para os testes, nunca o seu banco de desenvolvimento. Dá para trocar a connection string com `factory.WithWebHostBuilder(b => b.UseSetting("ConnectionStrings:Padrao", "..."))` e recriar o banco no começo (`db.Database.EnsureDeleted()` + `Migrate()`). Em empresas, é comum usar **Testcontainers** (sobe um Postgres no Docker só para o teste).

## 5. Ligando o React à API
**URL da API em variável de ambiente** (no projeto React):
```
# .env.local  (não vai para o Git)
VITE_API_URL=http://localhost:5123
```
```ts
const API = import.meta.env.VITE_API_URL;
```
Só variáveis que começam com `VITE_` chegam ao front, e **tudo que vai para o front é público**: nunca ponha segredos ali.

**Um único lugar para chamar a API**, que coloca o token e trata o 401:
```ts
export async function api<T>(caminho: string, opcoes: RequestInit = {}): Promise<T> {
  const token = localStorage.getItem("token");
  const r = await fetch(`${API}${caminho}`, {
    ...opcoes,
    headers: {
      "Content-Type": "application/json",
      ...(token ? { Authorization: `Bearer ${token}` } : {}),
      ...opcoes.headers,
    },
  });
  if (r.status === 401) { /* token inválido ou expirado: deslogar e mandar para o /login */ }
  if (!r.ok) throw new Error(`Erro ${r.status}`);
  return r.status === 204 ? (undefined as T) : r.json();
}
```

**Onde guardar o token?**
| Onde | Prós | Contras |
|---|---|---|
| `localStorage` | simples | se houver XSS, o script malicioso lê o token |
| Cookie `HttpOnly` (setado pela API) | o JS não consegue ler (protege de XSS) | precisa de configuração de cookie/CORS com credenciais e proteção contra CSRF |

Para estudo, o `localStorage` serve. Em entrevista, mostre que você **conhece o trade-off**.

**Rota protegida no React:** um componente que, se não houver token, redireciona para `/login` (`<Navigate to="/login" />`).

⚠️ Esconder a tela no front **não é segurança**: quem protege os dados é a **API** (com 401/403 e o filtro por usuário). O front só melhora a experiência.

---

## Checklist
- [ ] Sei explicar a pirâmide de testes
- [ ] Sei escrever testes com `[Fact]`, `[Theory]` e o padrão AAA
- [ ] Sei testar um service com um repositório falso (e por que a interface ajuda)
- [ ] Sei o que o `WebApplicationFactory` faz e como isolar o banco de teste
- [ ] Sei configurar a URL da API com `VITE_API_URL`
- [ ] Sei o trade-off de guardar o token no `localStorage` vs cookie HttpOnly
- [ ] Sei por que esconder uma tela não é segurança
