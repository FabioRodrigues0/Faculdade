#set document(title: "Sistemas Operativos — Resumo Teste 3", author: "Fabio Rodrigues")
#set page(paper: "a4", margin: (x: 1.8cm, y: 2cm))
#set text(lang: "pt", size: 10.5pt, font: "Linux Libertine")
#set heading(numbering: "1.1.")

#show heading.where(level: 1): it => block(
  fill: rgb("#1a2e5a"), radius: 3pt, inset: 6pt, width: 100%,
  text(fill: white, weight: "bold", size: 13pt, it.body)
)
#show heading.where(level: 2): it => block(
  fill: rgb("#e8ecf5"), radius: 2pt, inset: 5pt, width: 100%,
  text(fill: rgb("#1a2e5a"), weight: "bold", size: 11pt, it.body)
)
#show raw.where(block: true): it => block(
  fill: luma(240), radius: 3pt, inset: 8pt, width: 100%,
  text(font: "DejaVu Sans Mono", size: 9pt, it)
)
#show raw.where(block: false): it => text(font: "DejaVu Sans Mono", size: 9.5pt, it)

#align(center)[
  #text(size: 18pt, weight: "bold")[Sistemas Operativos]
  #linebreak()
  #text(size: 13pt, fill: rgb("#1a2e5a"))[Resumo — Aulas 5, 6 e 7 (Teste 3)]
  #linebreak()
  #text(size: 10pt, fill: gray)[Tiago Soares da Costa · ISPGaya · 2025/2026]
]
#line(length: 100%, stroke: rgb("#1a2e5a") + 1.5pt)
#v(0.5em)

// ================================================================
= Sistemas de Ficheiros (Aula 5)

== Armazenamento de Longo Prazo

- Deve armazenar *grandes quantidades* de dados
- Informação deve ser *persistente* (mantém-se após o fim do processo)
- *Múltiplos processos* devem poder aceder de modo concorrente

== Tipos de Ficheiros

#table(
  columns: (auto, 1fr),
  fill: (_, row) => if row == 0 { rgb("#1a2e5a") } else if calc.odd(row) { rgb("#f0f4ff") } else { white },
  table.header(text(fill: white)[*Tipo*], text(fill: white)[*Descrição*]),
  [*Sequência de bytes*], [Linear; novo byte armazenado a seguir ao último. Tipo mais simples — Unix.],
  [*Sequência de registos*], [Registos de tamanho fixo; espaço dividido igualmente.],
  [*Árvore*], [Blocos interligados por cabeçalho; permite reconstrução sem contiguidade.],
)

*Exemplos de extensões:*
#table(
  columns: (auto, 1fr),
  fill: (_, row) => if row == 0 { rgb("#1a2e5a") } else if calc.odd(row) { rgb("#f0f4ff") } else { white },
  table.header(text(fill: white)[*Extensão*], text(fill: white)[*Significado*]),
  [`.c`], [C source program],
  [`.o`], [Object file (not yet linked)],
  [`.bak`], [Backup file],
  [`.html`], [HTML document],
  [`.pdf`], [PDF file],
  [`.zip`], [Compressed archive],
  [`.mp3`], [MPEG layer 3 audio],
)

== Métodos de Acesso

- *Sequencial* — lê do início ao fim, sem saltar entradas. Conveniente para fitas magnéticas.
- *Aleatório* — bytes/registos lidos em qualquer ordem via `seek`. Essencial para bases de dados.

== Atributos de Ficheiros

#table(
  columns: (auto, 1fr),
  fill: (_, row) => if row == 0 { rgb("#1a2e5a") } else if calc.odd(row) { rgb("#f0f4ff") } else { white },
  table.header(text(fill: white)[*Atributo*], text(fill: white)[*Significado*]),
  [Protection], [Quem pode aceder e de que forma],
  [Creator / Owner], [ID do criador / dono atual],
  [Read-only flag], [0 = leitura/escrita; 1 = só leitura],
  [Hidden flag], [0 = normal; 1 = não aparece em listagens],
  [Archive flag], [0 = já foi feito backup; 1 = precisa],
  [Creation time], [Data e hora de criação],
  [Time of last access], [Data e hora do último acesso],
  [Time of last change], [Data e hora da última modificação],
  [Current size], [Número de bytes no ficheiro],
  [Maximum size], [Tamanho máximo possível],
)

== Operações em Ficheiros

- `create` / `delete` — criar / eliminar
- `open` / `close` — abrir / fechar
- `read` / `write` — ler / escrever
- `append` — escrever no fim
- `seek` — mover marcador de posição
- `get attributes` / `set attributes` — ler / modificar metadados
- `rename` — renomear

== Sistemas de Diretórios

Diretório = ficheiro que mapeia nomes para entradas (ficheiros ou outros diretórios).

*Níveis:*
- *1 nível* — root único; colisão de nomes entre utilizadores
- *2 níveis* — root → dir utilizador → ficheiros
- *Hierárquico* — árvore multinível; caminhos absolutos (ex: `/usr/jim`) e relativos

*Operações:*
- `create` / `delete` — criar / eliminar diretório
- `opendir` / `closedir` — abrir / fechar
- `readdir` — ler próxima entrada
- `rename`, `link`, `unlink`

== Implementação de Sistemas de Ficheiros

*Estrutura do disco:*
#table(
  columns: (auto, 1fr),
  fill: (_, row) => if row == 0 { rgb("#1a2e5a") } else if calc.odd(row) { rgb("#f0f4ff") } else { white },
  table.header(text(fill: white)[*Bloco*], text(fill: white)[*Função*]),
  [MBR], [Início do disco; tabela de partições; usado no boot],
  [Boot block], [Início de cada partição; carrega o SO],
  [Super block], [Tamanho da partição, número de blocos],
  [Free space mgmt], [Bitmap ou lista de blocos livres],
  [I-nodes], [Array com metadados de cada ficheiro],
  [Root dir], [Diretório raiz da partição],
  [Files and directories], [Dados dos ficheiros],
)

=== Alocação Contígua
Blocos consecutivos. Simples e rápido, mas causa *fragmentação externa*.

=== Alocação em Listas Encadeadas
Cada bloco aponta para o seguinte (último = 0). Sem fragmentação externa, mas *acesso aleatório lento*.

=== FAT (File Allocation Table)
Ponteiros centralizados em RAM. File A: bloco 4 → FAT[4]=7 → FAT[7]=2 → ... → -1 (fim).

*Tipos:* 8, 10, 12, 16, 32 bits. *Entradas:* $2^("tipo\_fat") - 1$

=== I-nodes (Unix)
Atributos + apontadores para blocos:
- *12 apontadores directos*
- *Single indirect* → bloco com endereços
- *Double indirect* → bloco → bloco → dados
- *Triple indirect* → bloco → bloco → bloco → dados

Vantagem face ao FAT: acesso directo aos blocos, sem tabela centralizada.

=== Implementação de Diretórios
- *(a) Simples:* entradas fixas com nome + atributos inline
- *(b) Com i-node:* entradas com ponteiro para i-node
- *Nomes longos — In-line:* nome armazenado directamente na entrada
- *Nomes longos — In a heap:* nomes agrupados em zona separada no final

== Ficheiros Partilhados (Links)
- Antes do link: C é dono, count = 1
- Após link de B: count = 2
- C remove: count = 1 (B ainda acede)
- Ficheiro eliminado só quando count = 0

== Gestão de Espaço Livre
- *(a) Lista encadeada* — 1 bloco de 1 KB guarda 256 endereços de 32 bits
- *(b) Bitmap* — 1 bit por bloco (0 = livre, 1 = ocupado)

*Quotas:* soft limit (aviso + grace period) e hard limit (bloqueio imediato).

== Backups — Dump Lógico (4 passos com bitmap)
+ Marcar i-nodes *não modificados*
+ A partir da raiz, marcar sub-árvores *modificadas*
+ Marcar diretórios modificados
+ Marcar e copiar *ficheiros modificados*

== Consistência — FSCK
Todo o bloco deve aparecer exactamente 1 vez (em uso OU livre):
- *Bloco perdido* → ligar à lista de livres
- *Em livres E num ficheiro* → remover de livres
- *Em 2 ficheiros (grave)* → copiar; associar cópia a um; notificar

== Desempenho e LFS
*Buffer cache* — hash table + LRU/MRU. I-nodes: no início vs grupos de cilindros (melhor localidade).

*LFS:* escritas buffered; escreve periodicamente no fim do log; i-nodes, dados e dirs misturados num segmento.

// ================================================================
= API de Ficheiros em C (Ficha 5)

== opendir / readdir / closedir

```c
#include <dirent.h>
#include <sys/stat.h>
#include <sys/types.h>

DIR *dir = opendir("./subdir");   // abre diretório
struct dirent *entry;

while ((entry = readdir(dir)) != NULL) {
    if (strcmp(entry->d_name, ".") == 0 ||
        strcmp(entry->d_name, "..") == 0) continue;
    printf("%s\n", entry->d_name);
}
closedir(dir);
```

Campos de `struct dirent` relevantes:
- `d_name` — nome da entrada (string)
- `d_type` — tipo (`DT_REG`, `DT_DIR`, `DT_LNK`, ...)

== lstat / stat — Metadados de Ficheiros

```c
struct stat st;
lstat(caminho, &st);   // lstat não segue symlinks; stat segue
```

#table(
  columns: (auto, 1fr),
  fill: (_, row) => if row == 0 { rgb("#1a2e5a") } else if calc.odd(row) { rgb("#f0f4ff") } else { white },
  table.header(text(fill: white)[*Campo*], text(fill: white)[*Descrição*]),
  [`st.st_mode`], [Tipo + permissões do ficheiro],
  [`st.st_size`], [Tamanho em bytes],
  [`st.st_blocks`], [Número de blocos de 512 bytes alocados],
  [`st.st_nlink`], [Número de hard links],
  [`st.st_ino`], [Número do i-node],
)

*Macros para verificar tipo:*
- `S_ISREG(st.st_mode)` — ficheiro regular
- `S_ISDIR(st.st_mode)` — diretório
- `S_ISLNK(st.st_mode)` — symbolic link

== Padrão — Listar Entradas com Informação (exercício b)

```c
DIR *dir = opendir(argv[1]);
struct dirent *entry;
struct stat st;
char caminho[1024];

while ((entry = readdir(dir)) != NULL) {
    if (entry->d_name[0] == '.') continue;
    snprintf(caminho, sizeof(caminho), "%s/%s", argv[1], entry->d_name);
    lstat(caminho, &st);

    const char *tipo;
    if (S_ISREG(st.st_mode))       tipo = "regular";
    else if (S_ISDIR(st.st_mode))  tipo = "directório";
    else if (S_ISLNK(st.st_mode))  tipo = "symlink";
    else                            tipo = "outro";

    printf("%-30s %-12s %lld bytes\n",
           entry->d_name, tipo, (long long)st.st_size);
}
closedir(dir);
```

== Padrão — Navegação Recursiva (exercício c)

```c
void procurar(const char *dir_path, const char *nome_alvo) {
    DIR *dir = opendir(dir_path);
    if (!dir) return;
    struct dirent *entry;
    struct stat st;
    char caminho[1024];

    while ((entry = readdir(dir)) != NULL) {
        if (entry->d_name[0] == '.') continue;
        snprintf(caminho, sizeof(caminho), "%s/%s", dir_path, entry->d_name);
        lstat(caminho, &st);

        if (strcmp(entry->d_name, nome_alvo) == 0)
            printf("%s\n", caminho);

        if (S_ISDIR(st.st_mode))
            procurar(caminho, nome_alvo);   // recursão
    }
    closedir(dir);
}
```

== Espaço Desperdiçado (exercício d)

O espaço físico alocado por um ficheiro é sempre múltiplo do tamanho do bloco (tipicamente 4096 bytes). Um ficheiro de 1 byte ocupa 4096 bytes no disco.

```c
// Blocos de 512 bytes → converter para bytes reais alocados
long long alocado = (long long)st.st_blocks * 512;
long long desperdicado = alocado - st.st_size;
```

// ================================================================
#pagebreak()
= Memória Partilhada (Aula 6)

== Conceito
Dois ou mais processos mapeiam o mesmo segmento de memória física nos seus espaços de endereçamento, através de ponteiros (`p`, `q`) que apontam para a mesma zona.

== shmget() — Criar/Obter Segmento

```c
#include <sys/ipc.h>
#include <sys/shm.h>

shmid = shmget(chave, tamanho, flags);
```

- `chave` — identificador numérico global
- `tamanho` — bytes do segmento
- `flags` — `IPC_CREAT | 0644` (criar); `0` (obter existente)
- Devolve `shmid` ou `-1` em erro

== shmat() / shmdt() / shmctl()

```c
ptr = shmat(shmid, NULL, 0);      // ligar (NULL = SO escolhe endereço)
shmdt(ptr);                        // desligar (segmento continua no sistema)
shmctl(shmid, IPC_RMID, NULL);    // remover do sistema
```

*Comandos shell:* `ipcs` (listar), `ipcrm -m <shmid>` (remover).

== mmap() — Mapear Ficheiro em Memória

```c
#include <sys/mman.h>

aptr = mmap(NULL, tam, PROT_READ | PROT_WRITE, MAP_SHARED, fd, 0);
munmap(aptr, tam);   // desfazer mapeamento
```

Passos: `open()` → `mmap()` → ler/escrever via ponteiro → `munmap()` → `close()`.

// ================================================================
= Sockets (Aula 6 + Ficha 6)

== Conceito
Interface de comunicação entre processos — mesma ou diferente máquina, sem relação de parentesco. Modelo cliente/servidor.

#table(
  columns: (auto, auto, 1fr),
  fill: (_, row) => if row == 0 { rgb("#1a2e5a") } else if calc.odd(row) { rgb("#f0f4ff") } else { white },
  table.header(
    text(fill: white)[*Tipo*], text(fill: white)[*Protocolo*], text(fill: white)[*Características*]
  ),
  [`SOCK_STREAM`], [TCP], [Bidirecional · Fiável · Ordem garantida · _Analogia: chamada telefónica_],
  [`SOCK_DGRAM`], [UDP], [Sem ligação · Não fiável · Sem ordem · _Analogia: correio postal (CTT)_],
)

== API Completa — Servidor TCP (exercício a)

```c
#include <sys/socket.h>
#include <netinet/in.h>
#include <arpa/inet.h>
#include <unistd.h>

int srv_fd = socket(AF_INET, SOCK_STREAM, 0);

struct sockaddr_in addr;
addr.sin_family      = AF_INET;
addr.sin_port        = htons(8080);       // porta em network byte order
addr.sin_addr.s_addr = INADDR_ANY;        // aceitar qualquer interface

bind(srv_fd, (struct sockaddr *)&addr, sizeof(addr));
listen(srv_fd, 5);                         // fila de espera de 5 ligações

socklen_t cli_len = sizeof(struct sockaddr_in);
struct sockaddr_in cli_addr;
int cli_fd = accept(srv_fd, (struct sockaddr *)&cli_addr, &cli_len);

char buf[1024];
int n = recv(cli_fd, buf, sizeof(buf), 0);
send(cli_fd, buf, n, 0);                   // eco: devolve o que recebeu

close(cli_fd);
close(srv_fd);
```

== API Completa — Cliente TCP (exercício a)

```c
int cli_fd = socket(AF_INET, SOCK_STREAM, 0);

struct sockaddr_in addr;
addr.sin_family      = AF_INET;
addr.sin_port        = htons(8080);
inet_pton(AF_INET, "127.0.0.1", &addr.sin_addr);

connect(cli_fd, (struct sockaddr *)&addr, sizeof(addr));

char msg[] = "olá servidor";
send(cli_fd, msg, strlen(msg), 0);

char resposta[1024];
int n = recv(cli_fd, resposta, sizeof(resposta), 0);
resposta[n] = '\0';
printf("Resposta: %s\n", resposta);

close(cli_fd);
```

== Servidor Concorrente com fork() (exercício b)

Cada nova ligação cria um processo filho para lidar com aquele cliente. O pai continua a escutar.

```c
while (1) {
    int cli_fd = accept(srv_fd, NULL, NULL);

    pid_t pid = fork();
    if (pid == 0) {
        // filho: só comunica com o cliente
        close(srv_fd);          // filho não precisa do socket de escuta
        tratar_cliente(cli_fd);
        close(cli_fd);
        exit(0);
    }
    // pai: fecha o socket do cliente e continua a escutar
    close(cli_fd);
    waitpid(-1, NULL, WNOHANG); // evitar processos zombie (não bloqueia)
}
```

*`WNOHANG`* — retorna imediatamente se nenhum filho terminou (não bloqueia o servidor).

== Transferência de Ficheiros (exercício c)

*Cliente — enviar ficheiro:*
```c
FILE *f = fopen("ficheiro.txt", "rb");
char buf[1024];
int lido;
while ((lido = fread(buf, 1, sizeof(buf), f)) > 0) {
    send(cli_fd, buf, lido, 0);   // envia exactamente os bytes lidos
}
fclose(f);
```

*Servidor — receber e guardar:*
```c
FILE *f = fopen("recebido.txt", "wb");
char buf[1024];
int n;
while ((n = recv(cli_fd, buf, sizeof(buf), 0)) > 0) {
    fwrite(buf, 1, n, f);         // escreve exactamente n bytes (não mais!)
}
fclose(f);
```

*Porquê usar `n` em `fwrite`?* `recv` devolve o número de bytes realmente recebidos — pode ser menos que o buffer. Usar `sizeof(buf)` escreveria lixo no final do ficheiro.

== Protocolo com Struct + Byte Order (exercício d)

*Byte order* — arquitecturas diferentes guardam inteiros em ordens diferentes (big-endian vs little-endian). Na rede usa-se sempre *network byte order* (big-endian).

#table(
  columns: (auto, auto, 1fr),
  fill: (_, row) => if row == 0 { rgb("#1a2e5a") } else if calc.odd(row) { rgb("#f0f4ff") } else { white },
  table.header(
    text(fill: white)[*Função*], text(fill: white)[*Conversão*], text(fill: white)[*Uso*]
  ),
  [`htons(x)`], [host → network, 16 bits], [portas antes de enviar],
  [`htonl(x)`], [host → network, 32 bits], [inteiros antes de enviar],
  [`ntohs(x)`], [network → host, 16 bits], [portas ao receber],
  [`ntohl(x)`], [network → host, 32 bits], [inteiros ao receber],
)

```c
struct operacao {
    int  a;
    int  b;
    char op;   // '+', '-', '*', '/'
};

// Cliente — serializar e enviar
struct operacao req;
req.a  = htonl(10);
req.b  = htonl(3);
req.op = '+';
send(cli_fd, &req, sizeof(req), 0);

// Servidor — receber e desserializar
struct operacao req;
recv(cli_fd, &req, sizeof(req), 0);
int a = ntohl(req.a);
int b = ntohl(req.b);
// calcular resultado e enviar de volta (também com htonl)
```

// ================================================================
= Semáforos (Aula 7)

== Conceito
Mecanismo de sincronização para controlo de acesso a regiões críticas. Em Unix organizados em *vetores* de semáforos.

== semget() — Criar/Obter Vetor

```c
#include <sys/sem.h>

semid = semget(chave, nsems, flag);
```

- `chave` — identificador global (processos com mesma chave acedem ao mesmo vetor)
- `nsems` — número de semáforos no vetor (começa em posição 0)
- `flag` — `IPC_CREAT | 0644` (criar); `0` (obter existente)

== semctl() — Remover Vetor

```c
semctl(semid, 0, IPC_RMID);   // semnum ignorado com IPC_RMID
```

== semop() — Operar sobre Semáforos

```c
status = semop(semid, semops, nsemops);

struct sembuf {
    short semNum;   // índice do semáforo no vetor
    short semOp;    // operação: <0 bloqueia, >0 liberta
    short SemFlag;
};
```

- `semOp < 0` → *bloqueio* (entra na região crítica; bloqueia se ocupada)
- `semOp > 0` → *liberta* o semáforo

== Macros UP / DOWN / INIT

```c
#define DOWN(sid, n) { struct sembuf d = {n, -1, 0}; semop(sid, &d, 1); }
#define UP(sid, n)   { struct sembuf u = {n,  1, 0}; semop(sid, &u, 1); }
#define INIT(sid, n) UP(sid, n)   // inicializa a 1 (livre)
```

== Padrão de Uso

```c
// Inicializar semáforo (livre = 1)
INIT(semid, 0);

// Entrar na região crítica
DOWN(semid, 0);
    /* código da região crítica */
UP(semid, 0);
// Sair da região crítica
```

== Exemplo — Folha de Cálculo (semáforos de linha e coluna)

```c
// Modificador — bloqueia linha e coluna antes de alterar célula
DOWN(linSems, lin);
    DOWN(colSems, col);
        CELL(s, lin, col)     = novo_valor;
        CELL(s, lin, totalCol) += (novo - antigo);
        CELL(s, totalLin, col) += (novo - antigo);
    UP(colSems, col);
UP(linSems, lin);

// Verificador — bloqueia linha antes de verificar
DOWN(linSems, lin);
    soma = 0;
    for (c = 0; c < NCOLS-1; c++) soma += CELL(s, lin, c);
    if (soma != CELL(s, lin, totalCol)) erros++;
UP(linSems, lin);
```

// ================================================================
= Conversão shmget/shmat → mmap (Ficha 7)

A ficha pede para converter programas que usam `shmget`/`shmat` para usar `mmap`. A lógica do programa não muda — só a forma de alocar e aceder à memória partilhada.

== Comparação lado a lado

#table(
  columns: (1fr, 1fr),
  fill: (_, row) => if row == 0 { rgb("#1a2e5a") } else if calc.odd(row) { rgb("#f0f4ff") } else { white },
  table.header(text(fill: white)[*shmget / shmat*], text(fill: white)[*mmap equivalente*]),
  [`#include <sys/shm.h>`], [`#include <sys/mman.h>\n#include <fcntl.h>`],
  [`id = shmget(KEY, SIZE, IPC_CREAT|0600)`], [`fd = open("/tmp/shm_file", O_RDWR|O_CREAT, 0600)\nftruncate(fd, SIZE)`],
  [`ptr = (int*)shmat(id, 0, 0)`], [`ptr = (int*)mmap(NULL, SIZE, PROT_READ|PROT_WRITE, MAP_SHARED, fd, 0)\nclose(fd)`],
  [`shmdt(ptr)`], [`munmap(ptr, SIZE)`],
  [`shmctl(id, IPC_RMID, 0)`], [`unlink("/tmp/shm_file")`],
)

== Padrão de Conversão — Código

*Antes (shmget):*
```c
#include <sys/ipc.h>
#include <sys/shm.h>
#define SKEY 123
#define SSIZE (NLINS * NCOLS * sizeof(int))

int id = shmget(SKEY, SSIZE, IPC_CREAT | 0600);
int *folha = (int *) shmat(id, 0, 0);

// ... usar folha normalmente ...

shmdt(folha);
shmctl(id, IPC_RMID, 0);
```

*Depois (mmap):*
```c
#include <sys/mman.h>
#include <fcntl.h>
#include <unistd.h>
#define SHM_FILE "/tmp/folha_shm"
#define SSIZE (NLINS * NCOLS * sizeof(int))

int fd = open(SHM_FILE, O_RDWR | O_CREAT | O_TRUNC, 0600);
ftruncate(fd, SSIZE);           // definir tamanho do ficheiro
int *folha = (int *) mmap(NULL, SSIZE,
                           PROT_READ | PROT_WRITE,
                           MAP_SHARED, fd, 0);
close(fd);                      // fd já não é necessário após mmap

// ... usar folha exactamente da mesma forma ...

munmap(folha, SSIZE);
unlink(SHM_FILE);               // apagar ficheiro do disco
```

== Conversão dos Ficheiros da Ficha 7

=== aula\_7-exer\_shm\_server.c → mmap

```c
#include <fcntl.h>
#include <stdio.h>
#include <stdlib.h>
#include <sys/mman.h>
#include <unistd.h>

#define SHMSZ    27
#define SHM_FILE "/tmp/shm_abc"

int main() {
    char c, *shm, *s;

    int fd = open(SHM_FILE, O_RDWR | O_CREAT | O_TRUNC, 0666);
    ftruncate(fd, SHMSZ);
    shm = (char *) mmap(NULL, SHMSZ, PROT_READ | PROT_WRITE, MAP_SHARED, fd, 0);
    close(fd);

    s = shm;
    for (c = 'a'; c <= 'z'; c++)
        *s++ = c;
    *s = '\0';

    while (*shm != '*')
        sleep(1);

    munmap(shm, SHMSZ);
    unlink(SHM_FILE);
    exit(0);
}
```

=== aula\_7-exerc\_shm\_client.c → mmap

```c
#include <fcntl.h>
#include <stdio.h>
#include <stdlib.h>
#include <sys/mman.h>
#include <unistd.h>

#define SHMSZ    27
#define SHM_FILE "/tmp/shm_abc"

int main() {
    char *shm, *s;

    int fd = open(SHM_FILE, O_RDWR);     // só abrir — servidor já criou
    shm = (char *) mmap(NULL, SHMSZ, PROT_READ | PROT_WRITE, MAP_SHARED, fd, 0);
    close(fd);

    for (s = shm; *s != '\0'; s++)
        putchar(*s);
    putchar('\n');
    *shm = '*';

    munmap(shm, SHMSZ);
    exit(0);
}
```

=== aula\_7-sema.c → mmap (folha de cálculo)

Só muda a alocação da memória partilhada. Semáforos, `CELL()`, e toda a lógica ficam iguais.

```c
// REMOVER:
//   id = shmget(SKEY, SSIZE, IPC_CREAT|0600);
//   folha = (int *) shmat(id, 0, 0);

// SUBSTITUIR POR:
#define SHM_FILE "/tmp/folha_shm"
int fd = open(SHM_FILE, O_RDWR | O_CREAT | O_TRUNC, 0600);
ftruncate(fd, SSIZE);
folha = (int *) mmap(NULL, SSIZE, PROT_READ | PROT_WRITE, MAP_SHARED, fd, 0);
close(fd);

// --- resto do main igual ---

// REMOVER no fim:
//   shmdt(folha);
//   shmctl(id, IPC_RMID, 0);

// SUBSTITUIR POR:
munmap(folha, SSIZE);
unlink(SHM_FILE);
```

*Nota:* o `fork()` herda o mapeamento mmap automaticamente — não é preciso nada especial.

== Erros Comuns na Conversão

#table(
  columns: (1fr, 1fr),
  fill: (_, row) => if row == 0 { rgb("#1a2e5a") } else if calc.odd(row) { rgb("#f0f4ff") } else { white },
  table.header(text(fill: white)[*Erro*], text(fill: white)[*Correcto*]),
  [`nmap(...)` (typo)], [`mmap(...)`],
  [Manter `shmget`/`shmat` E adicionar mmap], [Substituir um pelo outro, não ambos],
  [`open(...)` dentro de um loop], [`open()` uma vez antes do loop],
  [`write(fd, ""+c, 1)` para definir tamanho], [`ftruncate(fd, tamanho)`],
  [Não fazer `ftruncate`], [Obrigatório — sem ele o ficheiro tem 0 bytes e mmap dá `SIGBUS`],
  [`O_RDWR` no servidor (que cria)], [`O_RDWR | O_CREAT | O_TRUNC` no servidor; `O_RDWR` só no cliente],
)

== Pontos Críticos da Conversão

- `ftruncate()` é *obrigatório* — sem ele o ficheiro tem tamanho 0 e o mmap falha com `SIGBUS`
- `close(fd)` depois do `mmap` — o mapeamento mantém-se mesmo após fechar o fd
- `MAP_SHARED` — alterações visíveis por outros processos (equivalente ao shm); `MAP_PRIVATE` cria cópia local
- `unlink()` no fim — remove o ficheiro; sem isto o ficheiro fica no disco entre execuções
- A macro `CELL(s,r,c)` e os semáforos *não mudam* — só a alocação da memória muda
- O processo filho herda o mapeamento após `fork()` (tal como herdava o shmat)

== Verificar se mmap falhou

```c
if (folha == MAP_FAILED) {
    perror("mmap");
    exit(1);
}
```

// ================================================================
= Jantar dos Filósofos (Ficha 7 — Exercício 2)

== Problema

5 filósofos à volta de uma mesa redonda. Cada um tem um garfo à esquerda e um à direita (5 garfos no total). Para comer precisa dos *dois* garfos. Só pode apanhar um de cada vez.

*Risco de deadlock:* todos apanham o garfo esquerdo ao mesmo tempo → ninguém consegue o direito → bloqueio eterno.

*Risco de starvation:* um filósofo nunca consegue os dois garfos porque os vizinhos monopolizam.

== Conceitos

#table(
  columns: (auto, 1fr),
  fill: (_, row) => if row == 0 { rgb("#1a2e5a") } else if calc.odd(row) { rgb("#f0f4ff") } else { white },
  table.header(text(fill: white)[*Conceito*], text(fill: white)[*Descrição*]),
  [*Deadlock*], [2 ou mais processos ficam presos à espera de um recurso que a outra parte detém],
  [*Starvation*], [Um ou mais processos nunca obtêm acesso ao recurso (outros monopolizam)],
)

== Solução com Semáforos

Um semáforo por garfo (vetor de 5). Cada filósofo é um processo filho criado com `fork()`.

```c
#include <sys/sem.h>
#include <sys/shm.h>   // ou mmap
#define N 5

// macros UP/DOWN/INIT (ver secção anterior)

// garfos: vetor de N semáforos, cada um inicializado a 1 (disponível)
int garfos = semget(KEY, N, IPC_CREAT | 0600);
for (int i = 0; i < N; i++) INIT(garfos, i);

void filosofo(int id) {
    int esq = id;
    int dir = (id + 1) % N;

    while (1) {
        printf("Filósofo %d a pensar...\n", id);
        sleep(rand() % 3 + 1);

        // apanhar garfos (ordem importa para evitar deadlock)
        if (id % 2 == 0) {        // par: esquerdo primeiro
            DOWN(garfos, esq);
            DOWN(garfos, dir);
        } else {                   // ímpar: direito primeiro
            DOWN(garfos, dir);
            DOWN(garfos, esq);
        }

        printf("Filósofo %d a comer...\n", id);
        sleep(rand() % 2 + 1);

        UP(garfos, esq);          // pousar garfos
        UP(garfos, dir);
    }
}

int main() {
    // criar semáforos e lançar N processos filhos
    for (int i = 0; i < N; i++) {
        if (fork() == 0) {
            filosofo(i);
            exit(0);
        }
    }
    for (int i = 0; i < N; i++) wait(NULL);
    semctl(garfos, 0, IPC_RMID);
}
```

*Porquê a ordem alternada resolve o deadlock?* Quebra a simetria — um filósofo apanha o garfo direito primeiro, impedindo que todos fiquem à espera do mesmo lado.

// ================================================================
#line(length: 100%, stroke: rgb("#1a2e5a") + 1pt)
#align(center)[
  #text(size: 9pt, fill: gray)[
    Resumo — Aulas 5, 6 e 7 · Sistemas Operativos · ISPGaya 2025/2026
  ]
]
