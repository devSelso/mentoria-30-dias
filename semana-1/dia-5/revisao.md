# Dia 5 (sexta) – Revisão + CLI de tarefas com JSON

Sexta não tem conteúdo novo. O objetivo é **consolidar** e **refazer o que errou**.

## 1. Revisão sem consulta (45 min)
Responda por escrito no `notas.md`, **sem olhar nada**. Depois confira com o mentor.

**Web e Git**
1. O que acontece quando você digita uma URL e aperta Enter?
2. Diferença entre GET, POST, PUT, PATCH e DELETE. O que é idempotência?
3. 200, 201, 204, 400, 401, 403, 404, 500: o que significa cada um?
4. Working directory, staging e commit. O que faz `git pull`?

**C#**
5. Quanto vale `7 / 2`? E `7 % 2`? E `7.0 / 2`?
6. `decimal` vs `double`: qual usar para dinheiro e por quê?
7. `int.Parse` vs `int.TryParse`.
8. Tipo de valor vs tipo de referência, com exemplo.
9. O que é uma closure?
10. Caso base: o que é e o que acontece sem ele?

**Estruturas e Big O**
11. Big O de: um laço; dois laços aninhados; `Dictionary.ContainsKey`; `List.Contains`.
12. Quando usar `Stack`? E `Queue`?
13. Como transformar uma solução O(n²) em O(n)?

## 2. Refazer o que errou (1h)
O mentor lista, a partir do `PROGRESSO.md`, os exercícios em que você travou ou errou esta semana. Refaça **do zero, sem olhar a versão antiga**. Depois compare as duas.

## 3. Lógica de revisão (45 min)
1. Leia uma frase e mostre a **palavra mais longa**.
2. Leia N números e mostre o **maior**, o **menor** e a **média** (cuidado com a divisão inteira!).
3. Dado um array, diga se ele tem algum número **repetido**. Faça em O(n²) e depois em O(n).

## 4. Projeto: CLI de tarefas com persistência (1h30)
Hoje a CLI passa a **salvar** as tarefas: fechou o programa, abriu de novo, as tarefas continuam lá.

Pesquise na doc e use:
- `System.Text.Json`: `JsonSerializer.Serialize(lista)` e `JsonSerializer.Deserialize<List<Tarefa>>(texto)`
- `File.WriteAllText(caminho, texto)`, `File.ReadAllText(caminho)`, `File.Exists(caminho)`

Requisitos:
- Ao iniciar: se `tarefas.json` existir, carregar; se não, começar com a lista vazia.
- Depois de **cada** alteração (adicionar, concluir, remover): salvar.
- O próximo id deve continuar de onde parou (pense: como descobrir o maior id já usado?).
- JSON corrompido não pode quebrar o programa (`try/catch`).
- Ponha o `tarefas.json` no `.gitignore`? Discuta com o mentor: é dado ou é código?

Desafios opcionais:
- Separar em classes: `Tarefa` (modelo), `RepositorioTarefas` (ler/salvar arquivo) e `Program` (menu). **Isso é arquitetura em camadas**, e você vai usar de novo no back-end.
- Editar o título de uma tarefa.
- Listar ordenando por data de criação.

Escreva um `README.md` em `semana-1/cli-tarefas/` com: o que é, como rodar e o que você aprendeu.

## 5. Extra: projetos do trabalho (30 min)
Abra [projetos-trabalho.md](../projetos-trabalho.md).

## 6. Fechamento
- Explique a CLI como se fosse numa entrevista: "me mostra um projeto seu".
- Atualize o `PROGRESSO.md` com o mentor (pontos fracos da semana).
- Commit e push.
