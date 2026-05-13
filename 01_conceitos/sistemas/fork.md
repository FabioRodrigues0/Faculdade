---
date: 15-03-2026
tags:
  - tipo/conceito
  - contexto/SO
disciplina:
  - SO
---
# Fork

### Definição
Chamada de sistema em Unix que cria um novo processo filho, que é uma cópia do processo pai.
Sendo que o filho mesmo sendo uma copia do pai não recebe os locks do mesmo.

### Contexto
Sistemas Operativos — criação e gestão de processos em sistemas Unix/Linux.

### Explicação
Para criar um filho chama-se o método `fork()` em sistemas Unix. No momento de criação, pai e filho são iguais, mas podem seguir caminhos diferentes.

### Funcionamento
Ao fazer o `if` do `fork()` criam-se duas zonas: uma do filho e outra do pai.

- **No filho**: `getpid()` dá o PID do próprio filho, `getppid()` dá o PID do pai
- **No pai**: `getpid()` dá o PID do próprio pai, `getppid()` dá o PID do avô (não do pai!)

```c
pid_t pid = fork();
if (pid == 0) {
    // Zona do filho
    // getpid() -> PID do filho
    // getppid() -> PID do pai
} else {
    // Zona do pai
    // getpid() -> PID do pai
    // getppid() -> PID do avô
}
```

### Propriedades
- Filho não herda os locks (processos podem ter bloqueios)
- Se matar o pai, mata os filhos todos em cadeia
- `fork()` retorna 0 no processo filho
- `fork()` retorna o PID do filho no processo pai

### Estados especiais

> ⚠️ Importantes para exame

**Zombie:**
- Filho terminou mas o pai ainda não fez `wait()`
- Não consome CPU
- Continua a ocupar uma entrada na tabela de processos (PCB)

**Orphan:**
- Pai morreu antes do filho
- Filho é adotado pelo `init` (PID 1)

### Relações
- [[processo]]
- [[sinais]]
