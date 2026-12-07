# Dia 1 – Leitura: como a web funciona, terminal e Git

Tempo: ~40 min de leitura. Leia uma parte, escreva o resumo no `notas.md` **com suas palavras**, depois siga para a próxima.

---

## Parte 1 – Cliente e servidor

- **Cliente:** quem **pede**. Navegador, app de celular, o `curl` no terminal, um front-end React.
- **Servidor:** quem **responde**. Um programa rodando num computador ligado 24h, esperando pedidos numa **porta** (ex.: 443 para HTTPS, 5000 para a sua API local).

Toda conversa na web é **pedido → resposta** (request → response). O servidor nunca "puxa assunto": ele só responde.

```
[Navegador] ── request: "GET /perfil" ──▶ [Servidor]
[Navegador] ◀── response: 200 + HTML ─── [Servidor]
```

---

## Parte 2 – O que acontece quando você digita uma URL

Essa é **a** pergunta clássica de entrevista. Você precisa saber contar essa história.

### Anatomia de uma URL
```
https://api.github.com:443/users/devSelso?tab=repos#topo
└─┬─┘   └──────┬─────┘ └┬┘ └──────┬──────┘ └───┬───┘ └─┬─┘
protocolo    domínio   porta   caminho       query   fragmento
```

### A história, passo a passo
1. **DNS:** o computador não sabe onde fica `github.com`; ele precisa de um **IP** (ex.: `140.82.121.4`). Ele pergunta, nesta ordem: cache do navegador → cache do sistema → servidor DNS (do provedor, ou 8.8.8.8 do Google) → que pode consultar a hierarquia (raiz → `.com` → `github.com`). **DNS é a "agenda de contatos" da internet: nome → IP.**
2. **Conexão TCP:** com o IP em mãos, o navegador abre uma conexão com o servidor na porta 443 (o "aperto de mão" em 3 passos: SYN, SYN-ACK, ACK). TCP garante que os dados chegam completos e em ordem.
3. **TLS (o "S" do HTTPS):** cliente e servidor combinam uma chave de criptografia e o servidor prova quem é com um **certificado**. Daí em diante, tudo trafega criptografado.
4. **Request HTTP:** o navegador envia o pedido (método, caminho, headers).
5. **Servidor processa:** roda o código (consulta banco, aplica regra de negócio) e monta a resposta.
6. **Response HTTP:** status code + headers + corpo (HTML, JSON, imagem...).
7. **Renderização:** o navegador lê o HTML, descobre que precisa de CSS, JS e imagens, e faz **mais requests** para cada um. Monta a página.

👉 Abra o DevTools (`F12`) → aba **Network** → recarregue uma página. Cada linha é um request desse passo 7.

---

## Parte 3 – HTTP

HTTP é o **protocolo** (as regras da conversa). É texto. Um request de verdade é assim:

```http
POST /tarefas HTTP/1.1
Host: api.exemplo.com
Content-Type: application/json
Authorization: Bearer eyJhbGciOi...

{ "titulo": "Estudar HTTP" }
```

E a resposta:

```http
HTTP/1.1 201 Created
Content-Type: application/json
Location: /tarefas/42

{ "id": 42, "titulo": "Estudar HTTP", "concluida": false }
```

Partes: **linha inicial** (método + caminho, ou status) → **headers** (metadados: "chave: valor") → linha em branco → **corpo** (opcional).

### Métodos (verbos)
| Método | Para quê | Tem corpo? | Idempotente? |
|---|---|---|---|
| `GET` | Ler um recurso | não | sim |
| `POST` | Criar um recurso | sim | **não** |
| `PUT` | Substituir um recurso inteiro | sim | sim |
| `PATCH` | Alterar parte de um recurso | sim | depende |
| `DELETE` | Remover | geralmente não | sim |

**Idempotente** = fazer 1 vez ou 10 vezes deixa o servidor no mesmo estado. Apagar a tarefa 42 dez vezes → ela continua apagada. Criar (POST) dez vezes → 10 tarefas. Isso importa quando a rede falha e o cliente precisa repetir o pedido.

### Status codes (decore as famílias)
| Família | Significado | Os que você mais vai ver |
|---|---|---|
| **1xx** | informativo | (raro no dia a dia) |
| **2xx** | deu certo | `200 OK`, `201 Created`, `204 No Content` |
| **3xx** | redirecionamento | `301 Moved Permanently`, `304 Not Modified` |
| **4xx** | **erro do cliente** (o pedido está errado) | `400 Bad Request`, `401 Unauthorized` (não sei quem você é), `403 Forbidden` (sei quem você é, mas você não pode), `404 Not Found`, `409 Conflict`, `422 Unprocessable Entity` |
| **5xx** | **erro do servidor** (o código quebrou) | `500 Internal Server Error`, `502 Bad Gateway`, `503 Service Unavailable` |

Pegadinha de entrevista: **401 vs 403**. 401 = não autenticado. 403 = autenticado, mas sem permissão.

### HTTP é stateless
Cada request é independente: o servidor **não lembra** do request anterior. Para saber "quem é você" em todo pedido, o cliente manda alguma prova toda vez: um **cookie** de sessão ou um **token** (JWT) no header `Authorization`. Você vai implementar isso no Dia 14.

---

## Parte 4 – Terminal (PowerShell)

O terminal é uma conversa por texto com o sistema operacional. **Todo comando roda na pasta atual**, por isso olhe o prompt (`PS C:\...>`) antes de rodar qualquer coisa.

| Comando | O que faz |
|---|---|
| `pwd` | mostra a pasta atual |
| `ls` | lista o conteúdo (`ls -Force` mostra os ocultos, como `.git`) |
| `cd pasta` / `cd ..` | entra numa pasta / volta uma |
| `mkdir nome` | cria uma pasta |
| `ni arquivo.txt` | cria um arquivo vazio |
| `cat arquivo` | mostra o conteúdo |
| `cls` | limpa a tela |
| `Tab` | **autocompleta** nomes (use sempre!) |
| `↑` | comando anterior |
| `Ctrl+C` | interrompe o comando que está rodando |

---

## Parte 5 – Git

Git é um **sistema de controle de versão**: guarda o histórico do projeto em "fotos" (commits) e permite voltar no tempo, trabalhar em paralelo (branches) e colaborar.

### As 3 áreas
```
working directory  ──git add──▶  staging area  ──git commit──▶  repositório (.git)
(seus arquivos)                  (o que vai no                   (histórico de commits)
                                  próximo commit)
```
- **Working directory:** os arquivos como estão agora no disco.
- **Staging area:** a "caixa" do que vai entrar no próximo commit. Serve para você escolher o que vai junto.
- **Commit:** a foto salva no histórico, com autor, data, mensagem e um id (hash, ex.: `d588250`).

### Local x remoto
- **Repositório local:** a pasta `.git` no seu computador.
- **Remoto (`origin`):** uma cópia no GitHub. `origin` é só um **apelido** para a URL.
- `git push` envia seus commits para o remoto. `git pull` traz os commits do remoto (de outro computador, por exemplo). `git clone` baixa um repositório inteiro pela primeira vez.

### Branches
Uma **branch** é uma linha do tempo paralela. `main` é a principal. Em empresa, cada tarefa geralmente vira uma branch → **pull request** → revisão → merge na `main`.

```powershell
git switch -c minha-feature   # cria a branch e muda para ela
git switch main               # volta para a main
git merge minha-feature       # traz as mudanças da branch para a main
```

### Boas mensagens de commit (Conventional Commits)
`tipo: descrição curta no imperativo`. Tipos comuns: `feat` (funcionalidade), `fix` (correção), `docs`, `refactor`, `test`, `chore` (manutenção).
Ex.: `feat: adiciona filtro por categoria`, `fix: corrige divisão inteira no cálculo da média`.

### `.gitignore`
Lista o que o Git deve **ignorar**: pastas geradas (`bin/`, `obj/`, `node_modules/`) e **segredos** (`.env`, senhas). Nunca suba senha ou chave para o GitHub: depois de enviado, considere vazado.

---

## Checklist
- [ ] Sei contar o que acontece entre digitar uma URL e a página aparecer (DNS → TCP → TLS → HTTP → render)
- [ ] Sei a diferença entre GET, POST, PUT, PATCH e DELETE, e o que é idempotência
- [ ] Sei as famílias de status code e a diferença entre 401 e 403
- [ ] Sei por que HTTP é "stateless" e como o servidor sabe quem eu sou
- [ ] Sei explicar working directory, staging e commit, e o que é `origin`
