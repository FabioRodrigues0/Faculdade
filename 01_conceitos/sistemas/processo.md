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

### Funcionamento
![[Aula_3-Processos_Sinais.pdf#page=7&rect=54,43,792,341|Aula_3-Processos_Sinais, p.7]]
![[Aula_3-Processos_Sinais.pdf#page=8&rect=151,33,898,368|Aula_3-Processos_Sinais, p.8]]

Na transição entre um processo e outro há um tempo morto, que deve ser contabilizado.

### Propriedades
- **PID** - ID do processo
- **PPID** - ID do pai do processo
- **UID** - ID do dono do processo
- Um processo pode criar um filho e esse filho pode criar outro filho
- Um filho é uma cópia do processo pai; no momento de criação são iguais, mas podem seguir caminhos diferentes

### Exemplos
(1 ou 2 exemplos concretos)

### Relações
- [[fork]]
- [[sinais]]
