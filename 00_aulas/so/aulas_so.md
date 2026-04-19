%%cb:1 c:1%%
# Aula — 26/02/2026
%%/cb%%

%%cb:1.1 c:2%%
## Sistemas Operativos — Introdução

Primeira aula. Abordado como funciona um sistema operativo, as suas funções e propriedades.

Conceitos: Sistema Operativo, kernel.

Fornecidos tutoriais sobre C para ver até à próxima aula (serão feitos scripts em C).
%%/cb%%

%%cb:1.2 c:2%%
## Avaliação

| Teste | Peso | Data |
| ----- | ---- | ---- |
| Teste Escrito 1 | 30% | 9 de Abril |
| Teste Escrito 2 | 32,5% | 30 de Abril |
| Teste Escrito 3 | 32,5% | 18 de Junho |
%%/cb%%

%%cb:2 c:1%%
# Aula — 05/03/2026
%%/cb%%

%%cb:2.1 c:2%%
## Licenças

- Tipos de licença de software
- Comparação Copyright vs Copyleft
%%/cb%%

%%cb:3 c:1%%
# Aula — 12/03/2026
%%/cb%%

%%cb:3.1 c:2%%
## Processos

- **Processo** — composto por program-counter, pilha de execução e espaço de memória alocado.
- CPU pode pausar um processo e correr outros enquanto espera, reduzindo o tempo total de execução.
- Na transição entre processos existe um tempo morto que deve ser contabilizado.
- Um processo tem associado: porções de código a executar e dados utilizados.
  - **PID** — id do processo
  - **PPID** — id do processo pai
  - **UID** — id do dono do processo
%%/cb%%

%%cb:3.2 c:2%%
## fork()

- Para criar um processo filho em sistemas Unix usa-se `fork()`.
- O filho é uma cópia do pai no momento de criação — podem seguir caminhos diferentes.
- O filho não herda locks do pai.
- Se matar o pai, mata todos os filhos em cadeia.
%%/cb%%

%%cb:3.3 c:2%%
## getpid() e getppid()

No bloco `if(fork())`:
- **Bloco do filho**: `getpid()` dá o pid do próprio filho; `getppid()` dá o pid do pai.
- **Bloco do pai**: `getppid()` daria o pid do avô — para obter o pid do pai usa-se `getpid()` nesse bloco.
%%/cb%%

%%cb:3.4 c:2%%
## Sinais

- Sinais são eventos assíncronos enviados de um processo para outro.
- Uso prático: forçar releitura de configurações sem reiniciar o processo.
%%/cb%%

%%cb:4 c:1%%
# Aula — 19/03/2026
%%/cb%%

%%cb:4.1 c:2%%
## Ficheiros — Leitura e Escrita

- `ssize_t` — pode ser positivo ou negativo (indica erro).
- `size_t` — apenas positivo.
%%/cb%%

%%cb:4.2 c:2%%
## Pipes

- São tipicamente **unidirecionais** — escolhe-se para que lado o fluxo corre.
- Para comunicação bidirecional são necessários 2 pipes (um para cada sentido).
- Servem exclusivamente para comunicação entre [[processo|processos]].
%%/cb%%

%%cb:5 c:1%%
# Aula — 26/03/2026
%%/cb%%

%%cb:5.1 c:2%%
Aula de Teste Modelo.
%%/cb%%
