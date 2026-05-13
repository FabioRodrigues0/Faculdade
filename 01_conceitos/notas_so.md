%%cb:1 c:1%%
# Sistemas Operativos
%%/cb%%

%%cb:1.1 c:2%%
## Definição
São um software onde ele fazem a interligação entre o user e o hardware da maquina.

%%/cb%%

%%cb:1.2 c:2%%
## Tipologias de Sistemas Operativos
%%/cb%%

%%cb:1.3 c:2%%
## Kernel
- É a "espinha dorsal" do sistema operativo, é ele que faz a comunicação com o hardware.
- Esta sempre a ser executado, em Modo Kernel que com isso lhe permite executar instruções privilegiadas e ter acesso restrito á memoria

%%/cb%%

%%cb:1.3.1 c:3%%
### Suas principais responsabilidades constituem:
%%/cb%%

%%cb:1.3.1.1 c:4%%
#### Gestão de Processos
Tem a função de criar, remover, suspender e retomar os processos
Ele gere o Process Control Block (PCB), guardando o estado do CPU durante as trocas de contexto

%%/cb%%

%%cb:1.3.1.2 c:4%%
#### Gestão de Memoria
Gere quais processos são carregados, alocando e retirando lhes espaço de memoria, tem que também garantir que os programas não acedem a memoria que não lhes pertence.

%%/cb%%

%%cb:1.3.1.3 c:4%%
#### Gestão das E/S
Gere as drivers dos dispositivos, buffers locais e interrupções

%%/cb%%

%%cb:1.3.1.4 c:4%%
#### System Call
Atua como intermédio a serviços protegidos pelo kernel

%%/cb%%

%%cb:1.3.2 c:3%%
### O que não faz:
O Espaço do Utilizador é onde os programas comuns e as interfaces residem, operando no Modo Utilizador para evitar que erros em aplicações afetem a integridade do sistema

%%/cb%%

%%cb:1.3.2.1 c:4%%
#### Shell
A shell não consegue aceder ao hardware sem passar pelo kernel e kernel não lê os comandos escritos no terminal isso é a shell que faz sendo que coisas podem depois a shell comunicar com o kernel.

%%/cb%%

%%cb:1.3.2.2 c:4%%
#### Interface Grafica
Componentes como GNOME, KDE ou Windows Desktop são ferramentas para tornar o sistema "user-friendly" e residem fora do Kernel.

%%/cb%%

%%cb:1.3.2.2.1 c:5 label:nota%%
##### Em sistemas de servidor, estas interfaces são frequentemente evitadas para reduzir o consumo de recursos
%%/cb%%

%%cb:1.3.2.3 c:4%%
#### Programas de Aplicação
Compiladores, bases de dados e jogos utilizam os recursos do sistema, mas não os gerem diretamente

%%/cb%%

%%cb:2 c:1%%
# Processos
%%/cb%%

%%cb:2.1 c:2%%
## Processo
%%/cb%%

%%cb:2.1.1 c:3%%
### Definição
Um processo é uma instância de um programa em execução, composto por program-counter, pilhas de execução e espaço de memória alocado.

%%/cb%%

%%cb:2.1.2 c:3 label:rever%%
### PCB (Process Control Block)
Estrutura de dados do kernel que guarda:
- PID
- Estado
- Registos CPU
- Memória
- Ficheiros abertos

%%/cb%%

%%cb:2.1.3 c:3%%
### Explicação
O processo tem associado porções do código que irá executar e dados utilizados pelo processo. O CPU pode parar e correr outros processos enquanto espera que outros terminem o que têm que fazer.

%%/cb%%

%%cb:2.1.4 c:3%%
### Funcionamento
Na transição entre um processo e outro há um tempo morto (context switch).
O CPU alterna entre processos através de escalonamento.

%%/cb%%

%%cb:2.1.5 c:3%%
### Propriedades
- **PID**
- **PPID**
- **UID**
- Pode criar filhos
- Filho começa como cópia do pai

%%/cb%%

%%cb:2.1.6 c:3 label:rever%%
### Conceito importante
CPU não executa vários processos ao mesmo tempo (num core)  
→ alterna rapidamente (time-sharing)

%%/cb%%

%%cb:2.2 c:2%%
## Fork
%%/cb%%

%%cb:2.2.1 c:3%%
### Definição
É um método que cria um novo processo filho (cópia do pai)

%%/cb%%

%%cb:2.2.2 c:3%%
### Funcionamento
- fork() retorna:
  - 0 no filho
  - PID do filho no pai

%%/cb%%

%%cb:2.2.3 c:3 label:rever%%
### Estados importantes
- **Zombie**:
  - Filho terminou
  - Pai não fez wait()
  - Não consome CPU
  - Ocupa entrada na tabela de processos (PCB)

- **Orphan**:
  - Pai morreu
  - Filho é adotado pelo init (PID 1)

%%/cb%%

%%cb:2.3 c:2%%
## Sinais
%%/cb%%

%%cb:2.3.1 c:3%%
### Definição
Eventos assíncronos enviados entre processos

%%/cb%%

%%cb:2.3.2 c:3%%
### Comportamento
Processo pode:
- Capturar (handler)
- Ignorar
- Executar comportamento default

%%/cb%%

%%cb:2.3.3 c:3 label:rever%%
### Sinais importantes
- SIGKILL → termina imediatamente (não pode ser capturado nem ignorado)
- SIGTERM → pedido de terminação (pode ser tratado)
- SIGINT → Ctrl+C
- SIGCHLD → filho terminou
- SIGUSR1 → custom
- SIGSTOP → para processo (não pode ser capturado nem ignorado)

%%/cb%%

%%cb:2.3.4 c:3 label:rever%%
### Nota crítica (exame)
- SIGKILL não pode ser tratado
- SIGTERM pode ser tratado

%%/cb%%

%%cb:2.4 c:2%%
## Pipes
%%/cb%%

%%cb:2.4.1 c:3%%
### O que são
Comunicação entre processos (IPC), normalmente unidirecional

%%/cb%%

%%cb:2.4.2 c:3%%
### Como funcionam:
Os dados escritos numa extremidade são lidos na outra, seguindo uma lógica de "primeiro a entrar, primeiro a sair"

%%/cb%%

%%cb:2.4.3 c:3%%
### Bloqueios nos Pipes
%%/cb%%

%%cb:2.4.3.1 c:4%%
### Write Aberto
Se tentar-se ler um pipe vazio e existir pelo menos um descritor de escrita aberto, o processo bloqueia à espera de dados.

%%/cb%%

%%cb:2.4.3.2 c:4%%
### SIGPIPE
- Enviado quando se escreve num pipe sem leitor

%%/cb%%

%%cb:2.4.3.3 c:4%%
### EOF
- read() retorna 0 quando TODOS os descritores de escrita estão fechados

%%/cb%%

%%cb:2.4.4 c:3%%
### Descritores
Ao se criar "fd" convem criar o array de tamanho 2 para poder ter a leitura e escrita.

- fd[0] → leitura
- fd[1] → escrita

%%/cb%%

%%cb:2.4.4.1 c:4%%
### Uso correto (CRÍTICO)
- Quem escreve $\to$ fecha fd[0] 
- Quem lê $\to$ fecha fd[1] 

Motivo:
- Evita bloqueios
- Permite EOF

%%/cb%%

%%cb:2.4.5 c:3 label:rever%%
### Limitações
- Buffer limitado
- Unidirecional
- Normalmente usado com fork()

%%/cb%%

%%cb:2.4.6 c:3 label:rever%%
### dup vs dup2
- dup() → escolhe descritor automaticamente
- dup2(old, new) → força descritor específico

Usado para:
- Redirecionar stdin/stdout
- Pipes + exec

%%/cb%%

%%cb:2.5 c:2%%
## Estados de Processo
%%/cb%%

%%cb:2.5.1 c:3%%
### Estados
Representam as diferentes fases do ciclo de vida de um processo.
Exemplo:
- um processo entra em "waiting input" quando entra nesta fase o CPU muda para outro processo para não se ficar sem fazer nada durante o tempo que o user tem que dar o input, o processo "waiting input" assim que acabar de ser dado o input ele volta a estar como sendo "ready" e depois continua a partir de onde estava a execução

%%/cb%%

%%cb:2.5.1.1 c:4%%
#### New
Quando o processo esta a ser criado

%%/cb%%

%%cb:2.5.1.2 c:4%%
#### Ready
Quando um processo esta pronto a ser executado e fica a espera de ser escolhido pelo cpu para ser executado

%%/cb%%

%%cb:2.5.1.3 c:4%%
#### Running
Quando o processo esta a ser executado

%%/cb%%

%%cb:2.5.1.4 c:4%%
#### Waiting
Quando o processo está à espera de um evento externo 
Exemplo: I/O, input do utilizador, acesso a disco, etc.

%%/cb%%

%%cb:2.5.1.5 c:4%%
#### Terminated
Quando processo terminou o que tinha que executar

%%/cb%%

%%cb:2.5.2 c:3%%
### Transições Possíveis
- Running → Waiting (I/O)
- Waiting → Ready
- Ready → Running

⚠️ Não existe: Waiting → Running direto

%%/cb%%

%%cb:2.6 c:2%%
## Scheduler
%%/cb%%

%%cb:2.6.1 c:3%%
### Função
É o mecanismo que deve escolher, entre os vários processos que se encontram no estado "Pronto a executar" (Ready), qual será o próximo a passar para o estado "Em execução" (Running)

%%/cb%%

%%cb:2.6.2 c:3%%
### Ligação aos estados
Escolhe processos no estado Ready

%%/cb%%

%%cb:3 c:1%%
# Licenciamento de Software
%%/cb%%

%%cb:3.1 c:2%%
## Licenca de Software
%%/cb%%

%%cb:3.1.1 c:3%%
### Definicao
Contrato legal de uso de software

%%/cb%%

%%cb:3.1.2 c:3 label:rever%%
### Regra importante
Open-source NÃO significa sem regras  
→ depende da licença

%%/cb%%

%%cb:3.2 c:2%%
## Software Proprietário
%%/cb%%

%%cb:3.2.1 c:3%%
### Definição
Código fechado

%%/cb%%

%%cb:3.2.2 c:3 label:rever%%
### Nota exame
- Custos de licença
- Auditorias legais

%%/cb%%

%%cb:3.3 c:2%%
## Software Livre (FOSS)
%%/cb%%

%%cb:3.3.1 c:3%%
### Definição
Código aberto e modificável

%%/cb%%

%%cb:3.3.2 c:3 label:rever%%
### Tipos de licença
- GPL → obriga a abrir código derivado
- MIT/BSD → permite código fechado

%%/cb%%