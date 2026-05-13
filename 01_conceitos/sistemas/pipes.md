---
date: 26-04-2026
tags:
  - tipo/conceito
  - contexto/SO
disciplina:
  - SO
---
# Pipes

### Definição
Mecanismo de comunicação entre processos (IPC), normalmente unidirecional — os dados escritos numa extremidade são lidos na outra (FIFO: primeiro a entrar, primeiro a sair).

### Descritores
Ao criar um pipe cria-se um array `fd` de tamanho 2:
- `fd[0]` → leitura
- `fd[1]` → escrita

**Uso correto (crítico):**
- Quem escreve → fecha `fd[0]`
- Quem lê → fecha `fd[1]`

Motivo: evita bloqueios e permite detectar EOF.

### Bloqueios

| Situação | Comportamento |
|----------|---------------|
| Ler pipe vazio com escritor aberto | Processo bloqueia à espera de dados |
| Escrever sem leitor | Enviado `SIGPIPE` |
| Todos os descritores de escrita fechados | `read()` retorna 0 (EOF) |

### dup e dup2

> ⚠️ Para exame

- `dup()` → duplica um descritor, escolhendo automaticamente o número
- `dup2(old, new)` → força o descritor para um número específico

Usados para redirecionar `stdin`/`stdout` e para pipes com `exec`.

### Limitações
- Buffer limitado
- Unidirecional (para bidirecional precisam-se de 2 pipes)
- Normalmente usado em conjunto com `fork()`

### Relações
- [[processo]]
- [[fork]]
