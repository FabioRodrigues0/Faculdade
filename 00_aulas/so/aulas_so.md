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

%%cb:6 c:1%%
# Aula — 23/04/2026
%%/cb%%

%%cb:6.1 c:2%%
## Ficheiros
%%/cb%%

%%cb:6.1.1 c:3%%
### Extensão
A extensão de um ficheiro define o seu tipo e o comportamento esperado pelo sistema operativo e pelas aplicações. O SO pode usar a extensão para associar automaticamente o ficheiro a um programa.

%%/cb%%

%%cb:6.1.2 c:3%%
### Tipos de Ficheiros
Existem três tipos quanto à estrutura interna:
- Sequências de bytes
- Sequências de registos
- Árvores

%%/cb%%

%%cb:6.1.2.1 c:4%%
#### Bytes
- Estrutura linear 
- cada novo dado é armazenado imediatamente a seguir ao último, independentemente de existir espaço livre antes. 
- É o tipo mais simples e comum nos sistemas Unix.

%%/cb%%

%%cb:6.1.2.2 c:4%%
#### Registos
- Todos os registos têm o mesmo tamanho fixo
- o espaço é dividido igualmente entre eles. Por vezes, partes de um registo podem estar distribuídas por um ou mais blocos físicos.

%%/cb%%

%%cb:6.1.2.3 c:4%%
#### Árvore
- As partes do ficheiro são interligadas por informação armazenada no cabeçalho, permitindo que o sistema reconstrua o ficheiro mesmo que os blocos não estejam contíguos no disco.

%%/cb%%

%%cb:6.1.3 c:3%%
### Modos de Acesso
- **Sequencial**: leitura do início ao fim, por ordem, sem saltar entradas.
  - Adequado para fitas magnéticas, onde o suporte físico já era sequencial.
- **Aleatório**: os dados podem ser lidos em qualquer ordem, através de um ponteiro de posição.
  - Essencial para bases de dados e sistemas de ficheiros modernos.

%%/cb%%

%%cb:6.1.4 c:3%%
### Atributos
Os ficheiros podem ter metadados associados: criador, dono atual, permissões, palavra-passe, data de criação e modificação, tamanho, entre outros. Estes atributos são geridos pelo sistema operativo.

%%/cb%%

%%cb:6.1.5 c:3%%
### Operações
Operações comuns sobre ficheiros: `create`, `delete`, `open`, `close`, `read`, `write`, `seek`, `get attributes`, `set attributes`.

%%/cb%%

%%cb:6.2 c:2%%
## Diretórios
%%/cb%%

%%cb:6.2.1 c:3%%
### Estrutura
Um diretório é também um ficheiro, mas com a função específica de mapear nomes para entradas (outros ficheiros ou diretórios). Pode ter vários níveis, formando uma hierarquia em árvore.

%%/cb%%

%%cb:6.2.2 c:3%%
### Operações
Operações comuns sobre diretórios: `create`, `delete`, `opendir`, `closedir`, `readdir`, `rename`, `link`, `unlink`.

%%/cb%%

%%cb:6.2.3 c:3%%
### Armazenamento de Nomes Longos
Quando o nome de um ficheiro excede o tamanho fixo de uma entrada, o diretório pode usar duas estratégias:

%%/cb%%

%%cb:6.2.3.1 c:4%%
#### Inline
O nome é armazenado diretamente na entrada do diretório, bloco a bloco. Cada entrada contém os atributos e o nome dividido pelos blocos da entrada.
$$
cases(, 
boxed(i n i c i o thin d o thin f i c h e i r o thin 1), 
boxed(f i c h e i r o thin 1 thin a t t r i b u t e s),, 
boxed(p thin r thin o thin j),
boxed(e thin c thin t thin -)
)
$$
$$
cases(, 
boxed(i n i c i o thin d o thin f i c h e i r o thin 2), 
boxed(f i c h e i r o thin 2 thin a t t r i b u t e s),, 
boxed(p thin e thin r thin s), 
boxed(o thin n thin n thin e),
)
$$
$$
cases(, 
boxed(i n i c i o thin d o thin f i c h e i r o thin 3),
boxed(f i c h e i r o thin 3 thin a t t r i b u t e s),, 
boxed(f thin o thin o thin),,
dots.v
)
$$

%%/cb%%

%%cb:6.2.3.2 c:4%%
#### In a Heap (Zona de Nomes Separada)
- As entradas do diretório contêm os atributos e um ponteiro para o nome
- Todos os nomes estão agrupados numa zona separada no final. Mais eficiente para nomes de comprimento variável.
$$
& cases(, 
boxed(i n i c i o thin d o thin f i c h e i r o thin 1), 
boxed(f i c h e i r o thin 1 thin a t t r i b u t e s),,
boxed(i n i c i o thin d o thin f i c h e i r o thin 2), 
boxed(f i c h e i r o thin 2 thin a t t r i b u t e s),, 
boxed(i n i c i o thin d o thin f i c h e i r o thin 3), 
boxed(f i c h e i r o thin 3 thin a t t r i b u t e s),,) , \

& cases(, 
boxed(p) thin boxed(r) thin boxed(o) thin boxed(j), 
boxed(e) thin boxed(c) thin boxed(t) thin boxed(-), 
boxed(p) thin boxed(e) thin boxed(r) thin boxed(s), 
boxed(o) thin boxed(n) thin boxed(n) thin boxed(e), 
boxed(f) thin boxed(o) thin boxed(o) thin,)
$$

%%/cb%%

%%cb:6.2.4 c:3%%
### Pastas Partilhadas
%%/cb%%

%%cb:6.2.4.1 c:4%%
#### Links
É possível criar uma ligação (*link*) entre duas pastas para acederem ao mesmo ficheiro físico. Ambas têm acesso de leitura e escrita. Apenas o dono pode eliminar o ficheiro; os outros utilizadores só podem remover o seu próprio link. Se o dono eliminar o ficheiro, os links restantes ficam inválidos (*dangling links*).

%%/cb%%

%%cb:6.3 c:2%%
## Partições e Alocação de Espaço
%%/cb%%

%%cb:6.3.1 c:3%%
### Alocação Contígua
Os blocos de um ficheiro ocupam posições consecutivas no disco. Simples e eficiente para leitura sequencial, mas provoca fragmentação externa, os espaços deixados por ficheiros eliminados não são reutilizados facilmente.

%%/cb%%

%%cb:6.3.2 c:3%%
### Desfragmentação
Processo de reorganização do disco para eliminar os espaços fragmentados, compactando os ficheiros. Demorado, mas recupera espaço perdido e melhora o desempenho de leitura.

%%/cb%%

%%cb:6.3.2.1 c:4%%
#### Lista Ligada (Alocação por Blocos)
Para evitar espaços vazios, surgiu a alocação por blocos ligados: cada bloco aponta para o seguinte, permitindo que um ficheiro ocupe blocos não contíguos. O acesso aleatório é lento, pois obriga a percorrer toda a cadeia.

%%/cb%%

%%cb:6.3.3 c:3%%
### FAT (File Allocation Table)
Tentativa de melhorar a alocação por blocos ligados. A tabela FAT centraliza os ponteiros em vez de cada bloco apontar para o seguinte, existe uma tabela em memória com toda a cadeia de blocos de cada ficheiro, tornando o acesso mais rápido.

%%/cb%%

%%cb:6.3.3.1 c:4%%
#### Variantes
- **FAT12**: 12 bits por entrada com disquetes e volumes muito pequenos
- **FAT16**: 16 bits por entrada e discos até ~2 GB
- **FAT32**: 32 bits por entrada e discos até ~2 TB

%%/cb%%

%%cb:6.3.3.2 c:4%%
#### Número de Entradas numa FAT
$$
2^("tipo FAT" - 1)
$$

Algumas entradas são reservadas (por exemplo, para blocos defeituosos ou marcadores de fim de ficheiro).

%%/cb%%

%%cb:6.3.4 c:3%%
### I-nodes (Unix)
Estrutura de metadados associada a cada ficheiro nos sistemas Unix. Contém atributos (dono, permissões, tamanho, datas) e apontadores diretos e indiretos para os blocos de dados.

A diferença face ao FAT: os i-nodes apontam diretamente para os blocos de dados, sem percorrer uma tabela centralizada. Muito mais eficiente para acesso aleatório.

%%/cb%%

%%cb:6.3.4.1 c:4%%
#### I-nodes em Diretórios
Os diretórios também têm i-nodes associados. O i-node de um diretório aponta para os blocos que contêm as entradas (pares nome → i-node dos ficheiros dentro dele).

%%/cb%%

%%cb:6.4 c:2%%
## Ficheiros Partilhados
%%/cb%%

%%cb:6.4.1 c:3%%
### Hard Links e Links Simbólicos
Permite ter o mesmo ficheiro acessível a partir de dois ou mais caminhos.
- **Hard link**: aponta diretamente para o mesmo i-node; o ficheiro só é eliminado quando todos os hard links são removidos.
- **Link simbólico** (*symlink*): aponta para um caminho; se o original for eliminado, o symlink fica inválido.

%%/cb%%

%%cb:6.5 c:2%%
## Cotas de Espaço em Disco
%%/cb%%

%%cb:6.5.1 c:3%%
### Definição e Âmbito
Mecanismo para reservar e limitar o espaço em disco de utilizadores ou grupos. O sistema operativo verifica as cotas no momento de cada escrita.

%%/cb%%

%%cb:6.5.2 c:3%%
### Limites
- **Soft limit**: aviso ao utilizador; ainda pode escrever durante um período de carência (*grace period*).
- **Hard limit**: bloqueio imediato, sem excepções; a escrita falha quando o limite é atingido.

%%/cb%%

%%cb:6.6 c:2%%
## Backups
%%/cb%%

%%cb:6.6.1 c:3%%
### Dump Total (*Full Backup*)
Cópia completa de todos os dados num dado momento.
- Demorado e ocupa mais espaço em armazenamento.
- Restauro simples, basta um único backup.

%%/cb%%

%%cb:6.6.2 c:3%%
### Incremental
Copia apenas as alterações desde o último backup (total ou incremental), de forma semelhante ao controlo de versões.
- Rápido e ocupa pouco espaço.
- Restauro mais complexo, requer o dump total seguido de todos os incrementais por ordem cronológica.

%%/cb%%

%%cb:7 c:1%%
# Aula — 30/04/2026
%%/cb%%

%%cb:7.1 c:2%%
## Memória Partilhada
%%/cb%%

%%cb:7.1.1 c:3%%
### Conceito
%%/cb%%

%%cb:7.1.2 c:3%%
### shmget()
`shmid = shmget(chave, tamanho, flags)`

só cria a interface, não cria o espaço em memoria

%%/cb%%

%%cb:7.1.3 c:3%%
### shmat()
`ptr = shmat(shmid, endereco_real, flags)`

este sim já cria o espaço

endereco_real: termos que meter a 0 ou null para ser o sistema decidir onde criar

%%/cb%%

%%cb:7.1.4 c:3%%
### shmdt()
`shmdt(ptr)`

serve para desligar o que tinha sido anteriormente pelo shmat

%%/cb%%

%%cb:7.1.5 c:3%%
### shmctl()
`shmctl(shmid, cmd, buffer)`

e este remove a memoria partilhada

%%/cb%%

%%cb:7.1.6 c:3%%
### Comandos do SO (`ipcs`, `ipcrm`)
serve para saber quais os espaços de memoria partilhadas que foram criados

%%/cb%%

%%cb:7.1.7 c:3%%
### para prevenir a atomicidade do ficheiro e dos seus comandos, iremos abordar mais tarde os "semaforos" para previnir outro user tentar ler quando outro esta a escrever e vice versa
%%/cb%%

%%cb:7.2 c:2%%
## Mapeamento de Memória em Ficheiros
%%/cb%%

%%cb:7.2.1 c:3%%
### Conceito
%%/cb%%

%%cb:7.2.2 c:3%%
### mmap()
`aptr = mmap(endereço, tam, prot, flags, fd, offset)`

%%/cb%%

%%cb:7.3 c:2%%
## Sockets
%%/cb%%

%%cb:7.3.1 c:3%%
### Conceito
neste caso em vez de usar a memoria usa-se a rede para a comunicação

É um canal entre um processo e outro

%%/cb%%

%%cb:7.3.2 c:3%%
### Tipos (`SOCK_STREAM` vs `SOCK_DGRAM`)
Sock_stream usa o tcp para garantir que o sinal chega ao destino
mais fiaveis, pode ser bidirecional, com ordem de comunicaçao garantida.
Sock_dram usao udp envia os dados, nao quer saber nem garante a ordem dos mesmos nem que se realmente chegou.

%%/cb%%

%%cb:7.3.2.1 c:4%%
#### DGRAM
como posso vir so a enviar posso nem precisar do bind

%%/cb%%

%%cb:7.3.2.1.1 c:5%%
##### sendTo()
%%/cb%%

%%cb:7.3.2.1.2 c:5%%
##### recvFrom()
%%/cb%%

%%cb:7.3.2.2 c:4%%
#### Stream
já posso ter que precisar mas não e todos os casos

tem dois modos:
- passivo
- ativo
  
tem 5 passos

%%/cb%%

%%cb:7.3.2.2.1 c:5 label:rever%%
##### ver PDF para adicionar os passos
%%/cb%%

%%cb:7.3.2.2.2 c:5%%
##### listen()
fica a escuta e depois cria a coneçao, mas apos criar a coneçao desliga a escuta para nao haver mais do que um liga ao mesmo

%%/cb%%

%%cb:7.3.2.2.2.1 c:6%%
###### unica que não faz para o programa
%%/cb%%

%%cb:7.3.2.2.3 c:5%%
##### accept()
%%/cb%%

%%cb:7.3.2.2.4 c:5%%
##### connect()
%%/cb%%

%%cb:7.3.2.2.5 c:5%%
##### send()
%%/cb%%

%%cb:7.3.2.2.6 c:5%%
##### recv()
%%/cb%%

%%cb:7.3.2.3 c:4%%
#### Em qual quer dos casos quando terminal fecham a conecçao
%%/cb%%

%%cb:7.3.3 c:3%%
### criaçao de um socket
int socid = socket(domain, type, protocol)

protocol: tambem é dado como 0 para que o sistema defina isso

%%/cb%%

%%cb:7.3.3.1 c:4%%
#### interface
int status = bind(socid, &addrport, size)

%%/cb%%

%%cb:7.3.4 c:3%%
### Exemplo
%%/cb%%

%%cb:7.3.4.1 c:4%%
### Servidor
%%/cb%%

%%cb:7.3.5 c:4%%
### Cliente
%%/cb%%

%%cb:7.3.4.2 c:4%%
### API — Servidor
%%/cb%%

%%cb:7.3.4.2.1 c:5%%
##### htons()
para converter para o tipo short

%%/cb%%

%%cb:7.3.4.3 c:4%%
### API — Cliente
%%/cb%%

%%cb:8 c:1%%
# Aula - 04/05/2026
%%/cb%%

%%cb:8.1 c:2%%
## Semaforos
Será preciso criar um vetor de semaforos

%%/cb%%

%%cb:8.1.1 c:3%%
### Adicionar
semget(chave, quantidade_vec, flag)

flag - se vai ser para escrita e leitura

%%/cb%%

%%cb:8.1.2 c:3%%
### Remover
semctl(semid, ,comando)

%%/cb%%

%%cb:8.1.3 c:3%%
### operaçao sobre o semaforo
semop(semid, semops, nsemops)

```c
struct sembuf {

}
```

%%/cb%%

%%cb:__new__1777914148912 c:4%%
#### se der abaixo de zero falhou
%%/cb%%