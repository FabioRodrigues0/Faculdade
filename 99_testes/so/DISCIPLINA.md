---
tags:
  - contexto/SO
  - area/sistemas_operativos
---

# Sistemas Operativos (SO)

## Informação Geral

- **Código:** 88655
- **Sigla:** SO
- **Nome completo:** Sistemas Operativos
- **Curso:** Engenharia Informática - Licenciatura
- **Instituição:** ISPGAYA
- **Professor:** Tiago Soares da Costa

## Avaliação

| Momento | Peso | Data |
|---------|------|------|
| Teste Escrito 1 | 30% | 9 de Abril de 2026 |
| Teste Escrito 2 | 32.5% | 30 de Abril de 2026 |
| Teste Escrito 3 | 32.5% | 18 de Junho de 2026 |

## Conteúdo Programático

### Aula 1 — Introdução aos Sistemas Operativos
- Definição e funções de um sistema operativo
- Kernel: papel e responsabilidades (gestão de memória, escalonamento de processos, hardware)
- Shell: interface com o utilizador, distinta do kernel

### Aula 2 — Licenciamento de Software
- **Software Livre (Free Software):** foco na liberdade ética do utilizador — usar, estudar, modificar, redistribuir
- **Open-Source:** foco na metodologia de desenvolvimento colaborativo
- **Copyright vs Copyleft**
- **Licenças Permissivas** (MIT, BSD, Apache): poucas restrições na redistribuição, permitem uso em software proprietário
- **Copyleft forte** (GPL): derivados têm de manter a mesma licença; não pode ligar a bibliotecas proprietárias
- **Copyleft fraco** (LGPL): pode ser ligado a bibliotecas proprietárias
- **Modelos de distribuição:** perpetual, subscrição (SaaS — Software as a Service), OEM

### Aula 3 — Processos e Sinais
- **Processo:** programa em execução — program counter, pilha, espaço de memória
- **PCB (Process Control Block):** estrutura de dados com toda a informação sobre um processo
- **Identificadores:** PID (processo), PPID (processo pai), UID (dono)
- **Estados de um processo:** Ready → Running → Waiting → Ready (nunca Waiting → Running diretamente)
- **fork():** cria um processo filho como cópia do pai no momento da criação
  - No ramo filho: `getpid()` dá o PID do filho, `getppid()` dá o PID do pai
  - No ramo pai: `getpid()` dá o PID do pai, `getppid()` daria o avô
  - Filho não herda locks do pai
- **Processo Zombie:** terminou mas o pai ainda não consultou o seu estado com `wait()`/`waitpid()`
- **Processo Órfão:** pai terminou antes do filho; filho é adotado pelo processo init (PID 1)
- **Sinais:** mecanismo de IPC assíncrono para notificar processos de eventos
  - `SIGTERM`: pedido de terminação — pode ser capturado/ignorado
  - `SIGKILL`: terminação forçada — não pode ser capturado nem ignorado
  - `SIGINT`: interrupção (Ctrl+C) — pode ser capturado
  - `SIGUSR1`, `SIGUSR2`: sinais definidos pelo utilizador
  - `SIGPIPE`: enviado quando se escreve num pipe sem leitores

### Aula 4 — Ficheiros e Pipes
- **Leitura/escrita de ficheiros:** `open()`, `read()`, `write()`, `close()`; `ssize_t` (pode ser negativo, indica erro)
- **Pipes:**
  - Mecanismo de comunicação **unidirecional** entre processos relacionados
  - Para comunicação bidirecional são precisos **2 pipes** (um para cada sentido)
  - Criação: `pipe(int fd[2])` — preenche array com 2 descritores: `fd[0]` leitura, `fd[1]` escrita
  - Se o pipe está vazio e a extremidade de escrita está aberta: `read()` **bloqueia** o processo
  - Se a extremidade de escrita está fechada e o pipe está vazio: `read()` retorna 0 (EOF)
  - Escrever num pipe sem leitores gera `SIGPIPE`

## Formato dos Testes

> [!important] Estrutura do Teste Modelo (base para todos os testes escritos)
> Cada teste tem **duas componentes separadas**, realizadas no mesmo dia ou em dias consecutivos.

### Componente Teórica — 10 valores | 45 minutos | Sem Consulta

#### Grupo I — Escolha Múltipla (5 valores)
- 10 questões × 0.5 valores
- 4 opções por questão, apenas uma correta
- **Sem penalização** por resposta errada
- Temas: licenciamento, processos, sinais, pipes, kernel/shell

#### Grupo II — Verdadeiro / Falso (3 valores)
- 6 afirmações × 0.5 valores
- **Justificação obrigatória em qualquer dos casos** (verdadeiro OU falso)
- Afirmações frequentemente sobre: licenças, kernel vs shell, estados de processos, pipes, sinais

#### Grupo III — Resposta Aberta (2 valores)
- 2 questões × 1 valor
- Tipo comparativo/discursivo: "Compare X com Y", "Discuta como X influencia Y"
- Espera-se resposta estruturada com argumentos concretos

### Componente Prática — 10 valores | 1h15 | Com Consulta

#### Grupo IV — Programação em C
- 3 exercícios de crescente complexidade:
  - **Exercício simples (3 val):** pipe pai→filho, manipulação de string (`fgets`, `toupper`)
  - **Exercício de sinais (3 val):** programa controlado por sinais (`SIGUSR1`, `SIGUSR2`, `SIGINT`)
  - **Exercício complexo (4 val):** múltiplos filhos com papéis distintos, `waitpid()` em ciclo, exit status, reporte de terminação por sinal

## Estilo das Questões

### Escolha Múltipla — Padrões
```
"Qual a diferença fundamental entre X e Y?"
"O que caracteriza X?"
"Qual a principal diferença entre X e Y?"
"O que define X?"
"O que acontece se X?"
"Qual a função de X?"
```

### Verdadeiro/Falso — Padrões
- Afirmações sobre definições técnicas com um pormenor errado
- Afirmações que confundem dois conceitos relacionados (ex: shell ≠ kernel)
- Afirmações sobre comportamentos de processos/sinais/pipes

### Resposta Aberta — Padrões
```
"Compare a utilização de X com a utilização de Y. Em que situações é preferível X?"
"Discuta como X pode influenciar Y. Refira-se a Z e W."
```

### Exercícios Práticos — Padrões
- Enunciado com requisitos detalhados em bullet points
- Especificam funções/bibliotecas a usar (dicas explícitas: `fgets`, `toupper`, `waitpid`)
- Especificam comportamento esperado para cada sinal
- Pedem output específico no terminal ("O Filho [PID] terminou com o código de saída [X]")

## Ficheiros de Referência

### Provas Modelo
- `Prova_Modelo-Teórica.pdf` — Componente teórica (Grupos I, II, III) — 10 valores
- `Prova_Modelo-Pratica.pdf` — Componente prática (Grupo IV) — 10 valores

### Material Teórico
- `Aula_1-Introducao_aos_Sistemas_Operativos.pdf`
- `Aula_2-Licenciamento_Componentes_SO.pdf`
- `Aula_3-Processos_Sinais.pdf`
- `Aula_4-Pipes.pdf`
- `Aula_1-Tutoriais_C.pdf`

### Fichas de Exercício
- `Ficha-Aula_2.pdf`, `Ficha-Aula_3.pdf`, `Ficha-Aula_4.pdf`
