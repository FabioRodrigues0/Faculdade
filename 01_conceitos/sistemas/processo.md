---
date: 15-03-2026
tags:
  - tipo/conceito
  - contexto/SO
disciplina:
  - SO
---
# Processo

### Definição
Um processo é uma instância de um programa em execução, composto por program-counter, pilhas de execução e espaço de memória alocado.

### Contexto
Sistemas Operativos — gestão de processos e recursos do sistema.

### Explicação
O processo tem associado porções do código que irá executar e dados utilizados pelo processo. O CPU pode parar e correr outros processos enquanto espera que outros terminem o que têm que fazer, fazendo com que o tempo de execução total seja menor do que se o CPU estivesse à espera que um processo termine para depois iniciar outro.

### PCB (Process Control Block)
Estrutura de dados do kernel que guarda o estado completo do processo:
- PID e estado atual
- Registos do CPU (guardados durante o context switch)
- Informação de memória
- Ficheiros abertos

### Funcionamento
Na transição entre processos há um tempo morto — **context switch**: o kernel guarda o estado do processo atual no PCB e carrega o do próximo.

O CPU não executa vários processos ao mesmo tempo (num único core) — alterna rapidamente entre eles (**time-sharing**).

O CPU alterna entre processos através do **Scheduler**, que escolhe qual processo em estado Ready passa a Running.

### Estados de um Processo

| Estado | Descrição |
|--------|-----------|
| **New** | O processo está a ser criado |
| **Ready** | Pronto para executar, à espera do CPU |
| **Running** | A ser executado pelo CPU |
| **Waiting** | À espera de um evento externo (I/O, input, disco) |
| **Terminated** | Terminou a execução |

Transições possíveis:
- Running → Waiting (ex: aguarda I/O)
- Waiting → Ready (evento externo concluído)
- Ready → Running (escolhido pelo scheduler)

> ⚠️ Não existe Waiting → Running direto

### Propriedades
- **PID** — ID do processo
- **PPID** — ID do pai do processo
- **UID** — ID do dono do processo
- Um processo pode criar filhos; filho começa como cópia do pai

### Relações
- [[fork]]
- [[sinais]]
- [[pipes]]
