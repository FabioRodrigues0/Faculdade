# Sistemas Operativos — Consulta de Código C

## 0. Includes Essenciais

*Usar quando:* precisares de qualquer coisa — inclui tudo no início para não falhar.

```c
#include <stdio.h>        /* printf, fgets, fopen, fclose, fread, fwrite  */
#include <stdlib.h>       /* exit, malloc                                  */
#include <string.h>       /* strlen, strcpy, strcmp, snprintf, memset      */
#include <unistd.h>       /* fork, getpid, read, write, sleep              */
#include <dirent.h>       /* opendir, readdir, closedir                    */
#include <sys/stat.h>     /* lstat, S_ISREG, S_ISDIR, S_ISLNK             */
#include <sys/ipc.h>      /* IPC_CREAT, IPC_RMID                          */
#include <sys/shm.h>      /* shmget, shmat, shmdt, shmctl                 */
#include <sys/sem.h>      /* semget, semop, semctl                         */
#include <sys/socket.h>   /* socket, bind, listen, accept, connect        */
#include <netinet/in.h>   /* sockaddr_in, htons, INADDR_ANY               */
#include <arpa/inet.h>    /* inet_addr, inet_ntoa                         */
#include <sys/wait.h>     /* wait, waitpid, WNOHANG                       */

/* ── MACROS semáforos (copiar sempre) ──────────────────────────────── */
#define DOWN(s,n) { struct sembuf d = {n,-1,0}; semop(s,&d,1); }
#define UP(s,n)   { struct sembuf u = {n, 1,0}; semop(s,&u,1); }
```

---

## FICHA 5 — Sistema de Ficheiros

### 1. Listar entradas de um diretório

*Usar quando:* "liste os ficheiros de um diretório", "percorra todas as entradas", "utilize **opendir**, **readdir**, **closedir**".

```c
#include <stdio.h>
#include <dirent.h>

int main(int argc, char *argv[]) {
    if (argc != 2) { printf("Uso: %s <dir>\n", argv[0]); return 1; }

    DIR *d = opendir(argv[1]);
    if (!d) { perror("opendir"); return 1; }

    struct dirent *entry;
    while ((entry = readdir(d)) != NULL)
        printf("%s\n", entry->d_name);

    closedir(d);
    return 0;
}
```

---
### 2. Listar tipo e tamanho de cada entrada — lstat

*Usar quando:* "indique o tipo (regular, diretório, symlink...) e tamanho de cada entrada", "utilize **lstat**, **S_ISREG**, **S_ISDIR**, **S_ISLNK**".

```c
#include <stdio.h>
#include <string.h>
#include <dirent.h>
#include <sys/stat.h>

int main(int argc, char *argv[]) {
    if (argc != 2) { printf("Uso: %s <dir>\n", argv[0]); return 1; }

    DIR *d = opendir(argv[1]);
    if (!d) { perror("opendir"); return 1; }

    struct dirent *entry;
    struct stat st;
    char path[1024];

    printf("%-28s  %-10s  %s\n", "Nome", "Tipo", "Bytes");

    while ((entry = readdir(d)) != NULL) {
        snprintf(path, sizeof(path), "%s/%s", argv[1], entry->d_name);
        if (lstat(path, &st) == -1) continue;

        const char *tipo;
        if      (S_ISREG(st.st_mode))  tipo = "regular";
        else if (S_ISDIR(st.st_mode))  tipo = "diretorio";
        else if (S_ISLNK(st.st_mode))  tipo = "symlink";
        else if (S_ISFIFO(st.st_mode)) tipo = "fifo";
        else                           tipo = "outro";

        printf("%-28s  %-10s  %ld\n",
               entry->d_name, tipo, (long)st.st_size);
    }
    closedir(d);
    return 0;
}
```

---
### 3. Pesquisa recursiva de ficheiros

*Usar quando:* "procure um ficheiro a partir do diretório corrente", "devolva o caminho relativo", "pesquisa em profundidade", "navegue na estrutura de diretórios".

```c
#include <stdio.h>
#include <string.h>
#include <dirent.h>
#include <sys/stat.h>

void procurar(const char *dir, const char *alvo) {
    DIR *d = opendir(dir);
    if (!d) return;

    struct dirent *entry;
    struct stat st;
    char path[4096];

    while ((entry = readdir(d)) != NULL) {
        if (strcmp(entry->d_name, ".")  == 0 ||
            strcmp(entry->d_name, "..") == 0) continue;

        snprintf(path, sizeof(path), "%s/%s", dir, entry->d_name);
        if (lstat(path, &st) == -1) continue;

        if (strcmp(entry->d_name, alvo) == 0)
            printf("%s\n", path);          /* caminho relativo encontrado */

        if (S_ISDIR(st.st_mode))
            procurar(path, alvo);          /* desce recursivamente */
    }
    closedir(d);
}

int main(int argc, char *argv[]) {
    if (argc != 2) { printf("Uso: %s <nome>\n", argv[0]); return 1; }
    procurar(".", argv[1]);
    return 0;
}
```

---
### 4. Espaço desperdiçado no sistema de ficheiros

*Usar quando:* "liste o número de blocos de cada ficheiro regular (**S_ISREG**)", "calcule o espaço real vs bytes reais", "**st\_blocks** × 512 = espaço físico alocado".

```c
#include <stdio.h>
#include <dirent.h>
#include <sys/stat.h>
#include <string.h>

int main(int argc, char *argv[]) {
    if (argc != 2) { printf("Uso: %s <dir>\n", argv[0]); return 1; }

    DIR *d = opendir(argv[1]);
    if (!d) { perror("opendir"); return 1; }

    struct dirent *entry;
    struct stat st;
    char path[1024];
    long total_bytes = 0, total_fisico = 0;

    printf("%-26s  %8s  %7s  %10s\n", "Ficheiro", "Bytes", "Blocos", "Fisico");

    while ((entry = readdir(d)) != NULL) {
        snprintf(path, sizeof(path), "%s/%s", argv[1], entry->d_name);
        if (lstat(path, &st) == -1) continue;

        if (S_ISREG(st.st_mode)) {
            long fisico = (long)st.st_blocks * 512L; /* st_blocks = blocos de 512 B */
            printf("%-26s  %8ld  %7lld  %10ld\n",
                   entry->d_name, (long)st.st_size,
                   (long long)st.st_blocks, fisico);
            total_bytes  += (long)st.st_size;
            total_fisico += fisico;
        }
    }
    closedir(d);

    printf("\nTotal real   : %ld bytes\n", total_bytes);
    printf("Total fisico : %ld bytes\n", total_fisico);
    printf("Desperdicado : %ld bytes\n", total_fisico - total_bytes);
    return 0;
}
```

---
## FICHA 6 — Sockets TCP

### 5. Servidor ECO TCP concorrente — fork() por cliente

*Usar quando:* "implemente um servidor TCP", "devolva a mensagem recebida (eco)", "atenda múltiplos clientes em simultâneo", "utilize **fork()** e **waitpid(WNOHANG)** para evitar zombies".

```c
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>
#include <sys/wait.h>
#include <sys/socket.h>
#include <netinet/in.h>
#include <arpa/inet.h>

#define PORT    8080
#define BACKLOG 10
#define MAXBUF  1024

int main(void) {
    int sockfd = socket(AF_INET, SOCK_STREAM, 0);

    struct sockaddr_in addr;
    addr.sin_family      = AF_INET;
    addr.sin_port        = htons(PORT);
    addr.sin_addr.s_addr = INADDR_ANY;
    memset(&(addr.sin_zero), '\0', 8);

    bind(sockfd, (struct sockaddr *)&addr, sizeof(addr));
    listen(sockfd, BACKLOG);
    printf("Servidor ECO na porta %d...\n", PORT);

    while (1) {
        struct sockaddr_in cl;
        socklen_t cl_len = sizeof(cl);
        int newfd = accept(sockfd, (struct sockaddr *)&cl, &cl_len);
        if (newfd == -1) continue;

        if (!fork()) {
            close(sockfd);                  /* filho não precisa do listener */
            char buf[MAXBUF];
            int n = recv(newfd, buf, MAXBUF - 1, 0);
            if (n > 0) {
                buf[n] = '\0';
                printf("Recebido de [%s]: %s\n", inet_ntoa(cl.sin_addr), buf);
                send(newfd, buf, n, 0);     /* devolve exatamente o que recebeu */
            }
            close(newfd);
            exit(0);
        }
        close(newfd);
        waitpid(-1, NULL, WNOHANG);         /* limpa zombies sem bloquear */
    }
    return 0;
}
```

---
### 6. Cliente TCP

*Usar quando:* "ligue ao servidor", "envie string do teclado e receba resposta", "utilize **connect**, **send**, **recv**".

```c
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>
#include <sys/socket.h>
#include <netinet/in.h>
#include <arpa/inet.h>

#define PORT      8080
#define SERVER_IP "127.0.0.1"
#define MAXBUF    1024

int main(void) {
    int sockfd = socket(AF_INET, SOCK_STREAM, 0);

    struct sockaddr_in addr;
    addr.sin_family      = AF_INET;
    addr.sin_port        = htons(PORT);
    addr.sin_addr.s_addr = inet_addr(SERVER_IP);
    memset(&(addr.sin_zero), '\0', 8);

    if (connect(sockfd, (struct sockaddr *)&addr, sizeof(addr)) == -1) {
        perror("connect"); exit(1);
    }

    char msg[MAXBUF], resp[MAXBUF];
    printf("Mensagem: ");
    fgets(msg, MAXBUF, stdin);
    msg[strcspn(msg, "\n")] = '\0';     /* remove \n do fgets */

    send(sockfd, msg, strlen(msg), 0);

    int n = recv(sockfd, resp, MAXBUF - 1, 0);
    resp[n] = '\0';
    printf("Resposta: %s\n", resp);

    close(sockfd);
    return 0;
}
```

---
### 7. Transferência de ficheiro por blocos — fread / fwrite

*Usar quando:* "o cliente envia um ficheiro ao servidor", "o servidor guarda-o em disco", "utilize **fread** + **send** no cliente e **recv** + **fwrite** no servidor".

```c
/* ── CLIENTE: abre e envia o ficheiro em blocos de 1024 bytes ─────────── */
FILE *f = fopen("ficheiro.txt", "rb");
if (!f) { perror("fopen"); exit(1); }

char bloco[1024];
int n;
while ((n = fread(bloco, 1, sizeof(bloco), f)) > 0)
    send(sockfd, bloco, n, 0);

fclose(f);
close(sockfd);       /* fechar o socket sinaliza EOF ao servidor */

/* ── SERVIDOR: recebe blocos e escreve no disco ────────────────────────── */
FILE *out = fopen("recebido.txt", "wb");
if (!out) { perror("fopen"); exit(1); }

char buf[1024];
int nb;
/* recv() retorna 0 quando o cliente fecha a ligação */
while ((nb = recv(newfd, buf, sizeof(buf), 0)) > 0)
    fwrite(buf, 1, nb, out);    /* usar nb e não sizeof(buf) para não escrever lixo */

fclose(out);
close(newfd);
```

---
### 8. Protocolo com struct — htonl / ntohl

*Usar quando:* "defina uma struct para operações aritméticas", "o cliente envia dois números e um operador", "o servidor responde com o resultado", "utilize **htonl**/**ntohl** para byte order".

```c
/* Estrutura partilhada entre cliente e servidor */
typedef struct { int a; int b; char op; } Operacao;

/* ── CLIENTE ──────────────────────────────────────────────────────────── */
Operacao req;
printf("a op b (ex: 10 + 3): ");
scanf("%d %c %d", &req.a, &req.op, &req.b);
req.a = htonl(req.a);           /* converter para network byte order */
req.b = htonl(req.b);
send(sockfd, &req, sizeof(req), 0);

int res;
recv(sockfd, &res, sizeof(int), 0);
printf("Resultado: %d\n", ntohl(res));

/* ── SERVIDOR (após accept) ────────────────────────────────────────────── */
Operacao op;
recv(newfd, &op, sizeof(op), 0);
op.a = ntohl(op.a);  op.b = ntohl(op.b);   /* converter de volta */

int r = 0;
if      (op.op == '+') r = op.a + op.b;
else if (op.op == '-') r = op.a - op.b;
else if (op.op == '*') r = op.a * op.b;
else if (op.op == '/' && op.b != 0) r = op.a / op.b;
else { int err = -1; send(newfd, &err, sizeof(int), 0); close(newfd); return; }

r = htonl(r);
send(newfd, &r, sizeof(int), 0);
```

---

## FICHA 7 / GRUPO IV — Semáforos + Memória Partilhada + Sockets

### 9. Templates: Memória Partilhada + Semáforos

*Usar quando:* "combine memória partilhada com semáforos", "copie este bloco como base", "inicialize o semáforo a 1 (binário) com **UP** antes de usar **DOWN**".

```c
/* ── Memória Partilhada ─────────────────────────────────────────────── */
// Criar:    int shmid = shmget(CHAVE, sizeof(Tipo), IPC_CREAT | 0644);
// Ligar:    Tipo *ptr = (Tipo *) shmat(shmid, NULL, 0);
// Desligar: shmdt(ptr);
// Remover:  shmctl(shmid, IPC_RMID, 0);

/* ── Semáforos ──────────────────────────────────────────────────────── */
// Criar:    int semid = semget(CHAVE, N_SEMS, IPC_CREAT | 0644);
// Init=1:   UP(semid, 0);            /* semáforo binário inicializado */
// Remover:  semctl(semid, 0, IPC_RMID);

/* Macros */
#define DOWN(s,n) { struct sembuf d = {n,-1,0}; semop(s,&d,1); }
#define UP(s,n)   { struct sembuf u = {n, 1,0}; semop(s,&u,1); }

/* ── Padrão de uso (secção crítica) ─────────────────────────────────── */
DOWN(semid, 0);         /* bloqueia se outro processo estiver na sec. crítica */
    *total += valor;    /* operação na memória partilhada */
UP(semid, 0);           /* liberta o semáforo */
```

---
### 10. Jantar dos Filósofos — 5 filósofos, 5 garfos

*Usar quando:* "5 filósofos e 5 garfos (semáforos)", "evite deadlock e starvation", "estratégia anti-deadlock: filósofo **PAR** apanha garfo esquerdo primeiro, filósofo **ÍMPAR** apanha garfo direito primeiro".

```c
#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/ipc.h>
#include <sys/shm.h>
#include <sys/sem.h>
#include <sys/wait.h>

#define N        5
#define SEM_KEY  9999
#define SHM_KEY  8888
#define MAX_REF  3        /* cada filósofo come MAX_REF vezes */

#define DOWN(s,n) { struct sembuf d = {n,-1,0}; semop(s,&d,1); }
#define UP(s,n)   { struct sembuf u = {n, 1,0}; semop(s,&u,1); }

int main(void) {
    /* N semáforos para garfos + 1 semáforo mutex para memória partilhada */
    int semid = semget(SEM_KEY, N + 1, IPC_CREAT | 0644);
    for (int i = 0; i < N + 1; i++) UP(semid, i);   /* todos inicializados a 1 */

    /* Memória partilhada: contar refeições de cada filósofo */
    int shmid = shmget(SHM_KEY, N * sizeof(int), IPC_CREAT | 0644);
    int *ref  = (int *) shmat(shmid, NULL, 0);
    for (int i = 0; i < N; i++) ref[i] = 0;

    for (int i = 0; i < N; i++) {
        if (fork() == 0) {
            int g_esq = i;
            int g_dir = (i + 1) % N;

            while (ref[i] < MAX_REF) {
                printf("Filosofo %d pensa...\n", i);
                sleep(rand() % 2 + 1);

                /* Anti-deadlock: PAR = esq->dir  |  IMPAR = dir->esq */
                if (i % 2 == 0) { DOWN(semid, g_esq); DOWN(semid, g_dir); }
                else             { DOWN(semid, g_dir); DOWN(semid, g_esq); }

                /* Secção crítica: actualizar contador na memória partilhada */
                DOWN(semid, N);           /* mutex para a memória partilhada */
                    ref[i]++;
                    printf("Filosofo %d come (%d/%d)\n", i, ref[i], MAX_REF);
                UP(semid, N);

                sleep(rand() % 2 + 1);
                UP(semid, g_esq);         /* pousar garfos */
                UP(semid, g_dir);
            }
            printf("Filosofo %d terminou.\n", i);
            shmdt(ref);
            exit(0);
        }
    }

    for (int i = 0; i < N; i++) wait(NULL);
    printf("\nJantar terminado!\n");
    for (int i = 0; i < N; i++)
        printf("  Filosofo %d comeu %d refeicoes.\n", i, ref[i]);

    shmdt(ref);
    shmctl(shmid, IPC_RMID, 0);
    semctl(semid, 0, IPC_RMID);
    return 0;
}
```

---
### 11. Servidor — Cidade Inteligente (shm + sem + TCP)

*Usar quando:* "combine sockets TCP, memória partilhada e semáforos", "o servidor recebe contagens de veículos e acumula na memória partilhada", "o semáforo protege a secção crítica".

```c
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>
#include <sys/ipc.h>
#include <sys/shm.h>
#include <sys/sem.h>
#include <sys/socket.h>
#include <netinet/in.h>
#include <arpa/inet.h>

#define PORT     8080
#define BACKLOG  5
#define SHM_KEY  1234
#define SEM_KEY  5678

#define DOWN(s,n) { struct sembuf d = {n,-1,0}; semop(s,&d,1); }
#define UP(s,n)   { struct sembuf u = {n, 1,0}; semop(s,&u,1); }

int main(void) {
    /* ── Memória Partilhada ── */
    int shmid  = shmget(SHM_KEY, sizeof(int), IPC_CREAT | 0644);
    int *total = (int *) shmat(shmid, NULL, 0);
    *total = 0;

    /* ── Semáforo Binário ── */
    int semid = semget(SEM_KEY, 1, IPC_CREAT | 0644);
    UP(semid, 0);                           /* inicializa a 1 */

    /* ── Socket TCP ── */
    int sockfd = socket(AF_INET, SOCK_STREAM, 0);
    struct sockaddr_in addr;
    addr.sin_family      = AF_INET;
    addr.sin_port        = htons(PORT);
    addr.sin_addr.s_addr = INADDR_ANY;
    memset(&(addr.sin_zero), '\0', 8);
    bind(sockfd, (struct sockaddr *)&addr, sizeof(addr));
    listen(sockfd, BACKLOG);
    printf("Servidor Cidade Inteligente na porta %d...\n", PORT);

    while (1) {
        struct sockaddr_in cl;
        socklen_t cl_len = sizeof(cl);
        int newfd = accept(sockfd, (struct sockaddr *)&cl, &cl_len);
        if (newfd == -1) continue;

        int contagem = 0;
        recv(newfd, &contagem, sizeof(int), 0);

        /* ── Secção Crítica ── */
        DOWN(semid, 0);
            *total += contagem;
            printf("Sensor [%s]: +%d veiculos | Total = %d\n",
                   inet_ntoa(cl.sin_addr), contagem, *total);
        UP(semid, 0);

        close(newfd);
    }
    shmdt(total);  shmctl(shmid, IPC_RMID, 0);
    semctl(semid, 0, IPC_RMID);  close(sockfd);
    return 0;
}
```

---
### 12. Cliente — Cidade Inteligente

*Usar quando:* "envie o número de veículos detectados ao servidor via TCP", "leia do teclado e envie como inteiro".

```c
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>
#include <sys/socket.h>
#include <netinet/in.h>
#include <arpa/inet.h>

#define PORT      8080
#define SERVER_IP "127.0.0.1"

int main(void) {
    int sockfd = socket(AF_INET, SOCK_STREAM, 0);

    struct sockaddr_in addr;
    addr.sin_family      = AF_INET;
    addr.sin_port        = htons(PORT);
    addr.sin_addr.s_addr = inet_addr(SERVER_IP);
    memset(&(addr.sin_zero), '\0', 8);

    if (connect(sockfd, (struct sockaddr *)&addr, sizeof(addr)) == -1) {
        perror("connect"); exit(1);
    }

    int contagem;
    printf("Numero de veiculos detectados: ");
    scanf("%d", &contagem);

    send(sockfd, &contagem, sizeof(int), 0);
    printf("Contagem enviada: %d\n", contagem);

    close(sockfd);
    return 0;
}
```

---
## 13. Padrao geral - Recurso limitado em memoria partilhada

*Usar quando:* "controlar bilhetes disponiveis", "vender lugares", "controlar stock", "reservar vagas", "limitar acessos", "total maximo", "nao permitir ultrapassar limite".

Ideia geral:

```text
clientes -> socket TCP -> servidor -> memoria partilhada
                                  -> semaforo protege o acesso
```

A memoria partilhada guarda o estado global:

```c
int bilhetes_disponiveis;
int stock_produto;
int vagas_livres;
int total_vendido;
int saldo_total;
```

Secao critica tipica:

```c
DOWN(semid, 0);

if (*recurso >= pedido) {
    *recurso -= pedido;
    sucesso = 1;
} else {
    sucesso = 0;
}

UP(semid, 0);
```

**Regra importante:** a verificacao e a atualizacao devem estar dentro do semaforo.

Errado:

```c
if (*recurso >= pedido) {
    DOWN(semid, 0);
    *recurso -= pedido;
    UP(semid, 0);
}
```

Certo:

```c
DOWN(semid, 0);

if (*recurso >= pedido) {
    *recurso -= pedido;
}

UP(semid, 0);
```

---
## 14. Servidor - Venda de bilhetes com limite total

*Usar quando:* "controlar volume total de bilhetes", "clientes compram bilhetes", "nao vender acima da lotacao".

```c
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>
#include <sys/ipc.h>
#include <sys/shm.h>
#include <sys/sem.h>
#include <sys/socket.h>
#include <netinet/in.h>
#include <arpa/inet.h>

#define PORT     8080
#define BACKLOG  5
#define SHM_KEY  1111
#define SEM_KEY  2222
#define TOTAL_BILHETES 100

#define DOWN(s,n) { struct sembuf d = {n,-1,0}; semop(s,&d,1); }
#define UP(s,n)   { struct sembuf u = {n, 1,0}; semop(s,&u,1); }

int main(void) {
    int shmid = shmget(SHM_KEY, sizeof(int), IPC_CREAT | 0644);
    int *bilhetes = (int *) shmat(shmid, NULL, 0);
    *bilhetes = TOTAL_BILHETES;

    int semid = semget(SEM_KEY, 1, IPC_CREAT | 0644);
    UP(semid, 0);              /* inicializa semaforo a 1 */

    int sockfd = socket(AF_INET, SOCK_STREAM, 0);

    struct sockaddr_in addr;
    addr.sin_family = AF_INET;
    addr.sin_port = htons(PORT);
    addr.sin_addr.s_addr = INADDR_ANY;
    memset(&(addr.sin_zero), '\0', 8);

    bind(sockfd, (struct sockaddr *)&addr, sizeof(addr));
    listen(sockfd, BACKLOG);

    printf("Servidor de bilhetes ativo. Total inicial: %d\n", *bilhetes);

    while (1) {
        struct sockaddr_in cl;
        socklen_t cl_len = sizeof(cl);
        int newfd = accept(sockfd, (struct sockaddr *)&cl, &cl_len);
        if (newfd == -1) continue;

        int pedido;
        int resposta;

        recv(newfd, &pedido, sizeof(int), 0);

        DOWN(semid, 0);

        if (pedido > 0 && *bilhetes >= pedido) {
            *bilhetes -= pedido;
            resposta = 1;  /* compra aceite */
            printf("Cliente [%s] comprou %d. Restam: %d\n",
                   inet_ntoa(cl.sin_addr), pedido, *bilhetes);
        } else {
            resposta = 0;  /* compra recusada */
            printf("Pedido recusado. Pedido=%d | Restam=%d\n", pedido, *bilhetes);
        }

        UP(semid, 0);

        send(newfd, &resposta, sizeof(int), 0);
        close(newfd);
    }

    shmdt(bilhetes);
    shmctl(shmid, IPC_RMID, 0);
    semctl(semid, 0, IPC_RMID);
    close(sockfd);
    return 0;
}
```

---

## 14A. Cenario provavel - Varias bilheteiras + venda por mensagem de texto

*Usar quando:* "varias bilheteiras/clientes", "servidor tem N bilhetes", "nao vender o mesmo bilhete", "converter mensagem para maiusculas", "responder VENDA_CONFIRMADA".

Ideia do enunciado:

```text
Cada bilheteira e um cliente TCP.
O servidor guarda o stock/numero de bilhetes em memoria partilhada.
O semaforo protege o acesso ao stock para evitar duas vendas simultaneas.
O cliente envia texto, por exemplo: "vender 3" ou "comprar 2".
O servidor converte para maiusculas para simular processamento.
Se houver stock, atualiza a memoria e responde "VENDA_CONFIRMADA".
```

### Struct recomendada para memoria partilhada

```c
typedef struct {
    int disponiveis;
    int vendidos;
    int clientes_atendidos;
} EstadoBilhetes;
```

### Funcoes auxiliares uteis

```c
#include <ctype.h>

void para_maiusculas(char *s) {
    for (int i = 0; s[i] != '\0'; i++)
        s[i] = toupper((unsigned char)s[i]);
}

int extrair_numero(const char *msg) {
    int n = 0;
    sscanf(msg, "%*s %d", &n);   /* exemplo: "VENDER 3" -> 3 */
    return n;
}
```

Se o enunciado disser que a mensagem e apenas o numero em texto, usar:

```c
int pedido = atoi(msg);           /* exemplo: "3" -> 3 */
```

### Secao critica correta

```c
DOWN(semid, 0);

estado->clientes_atendidos++;

if (pedido > 0 && estado->disponiveis >= pedido) {
    estado->disponiveis -= pedido;
    estado->vendidos += pedido;
    strcpy(resposta, "VENDA_CONFIRMADA");
} else {
    strcpy(resposta, "BILHETES_INSUFICIENTES");
}

UP(semid, 0);
```

A verificacao `estado->disponiveis >= pedido` e a atualizacao `estado->disponiveis -= pedido` ficam dentro do semaforo. Isto impede que duas bilheteiras vendam os mesmos bilhetes ao mesmo tempo.

---
## 14B. Servidor completo - Bilheteiras TCP + SHM + SEM + texto

*Usar quando:* o cliente envia texto, o servidor converte para maiusculas e responde `VENDA_CONFIRMADA`.

```c
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <ctype.h>
#include <unistd.h>
#include <sys/ipc.h>
#include <sys/shm.h>
#include <sys/sem.h>
#include <sys/socket.h>
#include <netinet/in.h>
#include <arpa/inet.h>

#define PORT     8080
#define BACKLOG  5
#define SHM_KEY  3333
#define SEM_KEY  4444
#define LOTACAO  100
#define MAXBUF   1024

#define DOWN(s,n) { struct sembuf d = {n,-1,0}; semop(s,&d,1); }
#define UP(s,n)   { struct sembuf u = {n, 1,0}; semop(s,&u,1); }

typedef struct {
    int disponiveis;
    int vendidos;
    int clientes_atendidos;
} EstadoBilhetes;

void para_maiusculas(char *s) {
    for (int i = 0; s[i] != '\0'; i++)
        s[i] = toupper((unsigned char)s[i]);
}

int extrair_numero(const char *msg) {
    int n = 0;

    /* Aceita mensagens do tipo "VENDER 3", "COMPRAR 2" ou apenas "3" */
    if (sscanf(msg, "%*s %d", &n) != 1)
        n = atoi(msg);

    return n;
}

int main(void) {
    int shmid = shmget(SHM_KEY, sizeof(EstadoBilhetes), IPC_CREAT | 0644);
    EstadoBilhetes *estado = (EstadoBilhetes *) shmat(shmid, NULL, 0);

    estado->disponiveis = LOTACAO;
    estado->vendidos = 0;
    estado->clientes_atendidos = 0;

    int semid = semget(SEM_KEY, 1, IPC_CREAT | 0644);
    UP(semid, 0);   /* semaforo binario inicializado a 1 */

    int sockfd = socket(AF_INET, SOCK_STREAM, 0);

    struct sockaddr_in addr;
    addr.sin_family = AF_INET;
    addr.sin_port = htons(PORT);
    addr.sin_addr.s_addr = INADDR_ANY;
    memset(&(addr.sin_zero), '\0', 8);

    bind(sockfd, (struct sockaddr *)&addr, sizeof(addr));
    listen(sockfd, BACKLOG);

    printf("Servidor de bilheteiras ativo. Lotacao=%d\n", LOTACAO);

    while (1) {
        struct sockaddr_in cl;
        socklen_t cl_len = sizeof(cl);
        int newfd = accept(sockfd, (struct sockaddr *)&cl, &cl_len);
        if (newfd == -1) continue;

        char msg[MAXBUF];
        char resposta[64];

        int n = recv(newfd, msg, sizeof(msg) - 1, 0);
        if (n <= 0) {
            close(newfd);
            continue;
        }

        msg[n] = '\0';
        para_maiusculas(msg);

        int pedido = extrair_numero(msg);

        DOWN(semid, 0);

        estado->clientes_atendidos++;

        if (pedido > 0 && estado->disponiveis >= pedido) {
            estado->disponiveis -= pedido;
            estado->vendidos += pedido;
            strcpy(resposta, "VENDA_CONFIRMADA");

            printf("Bilheteira [%s]: %s | vendidos=%d | disponiveis=%d\n",
                   inet_ntoa(cl.sin_addr), msg,
                   estado->vendidos, estado->disponiveis);
        } else {
            strcpy(resposta, "BILHETES_INSUFICIENTES");

            printf("Venda recusada [%s]: %s | disponiveis=%d\n",
                   inet_ntoa(cl.sin_addr), msg,
                   estado->disponiveis);
        }

        UP(semid, 0);

        send(newfd, resposta, strlen(resposta), 0);
        close(newfd);
    }

    shmdt(estado);
    shmctl(shmid, IPC_RMID, 0);
    semctl(semid, 0, IPC_RMID);
    close(sockfd);
    return 0;
}
```

---
## 14C. Cliente completo - Bilheteira envia texto e mostra confirmacao

*Usar quando:* "cliente deve ligar ao servidor atraves de IP", "enviar mensagem de texto", "exibir confirmacao no ecra", "handshake TCP".

```c
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>
#include <sys/socket.h>
#include <netinet/in.h>
#include <arpa/inet.h>

#define PORT      8080
#define SERVER_IP "127.0.0.1"
#define MAXBUF    1024

int main(void) {
    int sockfd = socket(AF_INET, SOCK_STREAM, 0);

    struct sockaddr_in addr;
    addr.sin_family = AF_INET;
    addr.sin_port = htons(PORT);
    addr.sin_addr.s_addr = inet_addr(SERVER_IP);
    memset(&(addr.sin_zero), '\0', 8);

    /* connect() faz a ligacao TCP antes da troca de dados: handshake */
    if (connect(sockfd, (struct sockaddr *)&addr, sizeof(addr)) == -1) {
        perror("connect");
        exit(1);
    }

    char msg[MAXBUF];
    char resposta[MAXBUF];

    printf("Mensagem para o servidor (ex: vender 3): ");
    fgets(msg, sizeof(msg), stdin);
    msg[strcspn(msg, "\n")] = '\0';

    send(sockfd, msg, strlen(msg), 0);

    int n = recv(sockfd, resposta, sizeof(resposta) - 1, 0);
    resposta[n] = '\0';

    printf("Confirmacao recebida: %s\n", resposta);

    close(sockfd);
    return 0;
}
```

---
## 14D. Resposta curta para explicar no teste

Se pedirem para justificar o uso de semaforos neste cenario:

```text
Como existem varias bilheteiras a aceder ao mesmo servidor, pode haver concorrencia no acesso ao stock de bilhetes. A memoria partilhada guarda o numero de bilhetes disponiveis e o total vendido. O semaforo garante exclusao mutua na secao critica, impedindo que duas bilheteiras leiam o mesmo valor de stock e vendam os mesmos bilhetes em simultaneo.
```

---
## 15. Cliente - Compra de bilhetes

*Usar quando:* "cliente pede N bilhetes", "cliente envia quantidade", "servidor responde se aceitou ou recusou".

```c
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>
#include <sys/socket.h>
#include <netinet/in.h>
#include <arpa/inet.h>

#define PORT      8080
#define SERVER_IP "127.0.0.1"

int main(void) {
    int sockfd = socket(AF_INET, SOCK_STREAM, 0);

    struct sockaddr_in addr;
    addr.sin_family = AF_INET;
    addr.sin_port = htons(PORT);
    addr.sin_addr.s_addr = inet_addr(SERVER_IP);
    memset(&(addr.sin_zero), '\0', 8);

    if (connect(sockfd, (struct sockaddr *)&addr, sizeof(addr)) == -1) {
        perror("connect");
        exit(1);
    }

    int pedido;
    int resposta;

    printf("Quantidade de bilhetes a comprar: ");
    scanf("%d", &pedido);

    send(sockfd, &pedido, sizeof(int), 0);
    recv(sockfd, &resposta, sizeof(int), 0);

    if (resposta == 1)
        printf("Compra aceite.\n");
    else
        printf("Compra recusada. Bilhetes insuficientes.\n");

    close(sockfd);
    return 0;
}
```

---
## 16. Variante - Bilhetes com struct

*Usar quando:* o enunciado pede mais do que uma variavel: disponiveis, vendidos, clientes atendidos, lotacao, etc.

```c
typedef struct {
    int disponiveis;
    int vendidos;
    int clientes_atendidos;
} EstadoBilhetes;
```

Criar memoria partilhada:

```c
int shmid = shmget(SHM_KEY, sizeof(EstadoBilhetes), IPC_CREAT | 0644);
EstadoBilhetes *estado = (EstadoBilhetes *) shmat(shmid, NULL, 0);

estado->disponiveis = 100;
estado->vendidos = 0;
estado->clientes_atendidos = 0;
```

Secao critica:

```c
DOWN(semid, 0);

estado->clientes_atendidos++;

if (pedido > 0 && estado->disponiveis >= pedido) {
    estado->disponiveis -= pedido;
    estado->vendidos += pedido;
    resposta = 1;
} else {
    resposta = 0;
}

UP(semid, 0);
```

Print de controlo:

```c
printf("Vendidos: %d | Disponiveis: %d | Clientes: %d\n",
       estado->vendidos,
       estado->disponiveis,
       estado->clientes_atendidos);
```

---
## 17. Variante - Stock de produto

*Usar quando:* "armazem", "produto", "stock", "clientes compram unidades", "nao permitir stock negativo".

```c
typedef struct {
    int stock;
    int vendidos;
} Produto;
```

Secao critica:

```c
DOWN(semid, 0);

if (quantidade > 0 && produto->stock >= quantidade) {
    produto->stock -= quantidade;
    produto->vendidos += quantidade;
    resposta = 1;
} else {
    resposta = 0;
}

UP(semid, 0);
```

Resposta textual:

```c
if (resposta == 1)
    send(newfd, "COMPRA_OK", strlen("COMPRA_OK"), 0);
else
    send(newfd, "STOCK_INSUFICIENTE", strlen("STOCK_INSUFICIENTE"), 0);
```

---
## 18. Variante - Estacionamento com vagas limitadas

*Usar quando:* "parque de estacionamento", "controlar lugares disponiveis", "entrada/saida de carros".

```c
typedef struct {
    int vagas_livres;
    int carros_dentro;
} Parque;

typedef struct {
    char tipo;   /* 'E' entrada, 'S' saida */
} PedidoParque;
```

Secao critica:

```c
DOWN(semid, 0);

if (pedido.tipo == 'E') {
    if (parque->vagas_livres > 0) {
        parque->vagas_livres--;
        parque->carros_dentro++;
        resposta = 1;
    } else {
        resposta = 0;
    }
}
else if (pedido.tipo == 'S') {
    if (parque->carros_dentro > 0) {
        parque->vagas_livres++;
        parque->carros_dentro--;
        resposta = 1;
    } else {
        resposta = 0;
    }
}

UP(semid, 0);
```

---
## 19. Variante - Banco / saldo partilhado

*Usar quando:* "conta bancaria", "levantamento", "deposito", "saldo", "nao permitir saldo negativo".

```c
typedef struct {
    int saldo;
    int num_operacoes;
} Conta;

typedef struct {
    char tipo;     /* 'D' deposito, 'L' levantamento */
    int valor;
} Operacao;
```

Secao critica:

```c
DOWN(semid, 0);

conta->num_operacoes++;

if (op.tipo == 'D') {
    conta->saldo += op.valor;
    resposta = 1;
}
else if (op.tipo == 'L') {
    if (conta->saldo >= op.valor) {
        conta->saldo -= op.valor;
        resposta = 1;
    } else {
        resposta = 0;
    }
}

UP(semid, 0);
```

---
## 20. Dashboard / leitor local da memoria partilhada

*Usar quando:* "processo dashboard", "leitor local", "mostrar total atual", "ler memoria partilhada sem corromper dados".

```c
#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/ipc.h>
#include <sys/shm.h>
#include <sys/sem.h>

#define SHM_KEY 1234
#define SEM_KEY 5678

#define DOWN(s,n) { struct sembuf d = {n,-1,0}; semop(s,&d,1); }
#define UP(s,n)   { struct sembuf u = {n, 1,0}; semop(s,&u,1); }

int main(void) {
    int shmid = shmget(SHM_KEY, sizeof(int), 0644);
    int *total = (int *) shmat(shmid, NULL, 0);

    int semid = semget(SEM_KEY, 1, 0644);

    while (1) {
        DOWN(semid, 0);
            printf("Total atual: %d\n", *total);
        UP(semid, 0);

        sleep(2);
    }

    shmdt(total);
    return 0;
}
```

Para uma struct:

```c
DOWN(semid, 0);

printf("Disponiveis: %d | Vendidos: %d\n",
       estado->disponiveis,
       estado->vendidos);

UP(semid, 0);
```

---
## 21. Servidor concorrente com fork + memoria partilhada

*Usar quando:* "atender varios clientes em simultaneo", "servidor concorrente", "use fork()".

Padrao geral:

```c
while (1) {
    int newfd = accept(sockfd, (struct sockaddr *)&cl, &cl_len);
    if (newfd == -1) continue;

    if (fork() == 0) {
        close(sockfd);

        /* recv do pedido */
        /* DOWN */
        /* atualizar memoria partilhada */
        /* UP */
        /* send resposta */

        close(newfd);
        exit(0);
    }

    close(newfd);
    waitpid(-1, NULL, WNOHANG);
}
```

Exemplo aplicado a bilhetes:

```c
if (fork() == 0) {
    close(sockfd);

    int pedido, resposta;
    recv(newfd, &pedido, sizeof(int), 0);

    DOWN(semid, 0);

    if (pedido > 0 && estado->disponiveis >= pedido) {
        estado->disponiveis -= pedido;
        estado->vendidos += pedido;
        resposta = 1;
    } else {
        resposta = 0;
    }

    UP(semid, 0);

    send(newfd, &resposta, sizeof(int), 0);

    close(newfd);
    shmdt(estado);
    exit(0);
}

close(newfd);
waitpid(-1, NULL, WNOHANG);
```

---
## 22. Respostas em texto em vez de inteiro

*Usar quando:* o enunciado pede mensagens como "PONG_CONFIRMADO", "COMPRA_CONFIRMADA", "ERRO", etc.

Servidor:

```c
char resposta[64];

if (sucesso)
    strcpy(resposta, "COMPRA_CONFIRMADA");
else
    strcpy(resposta, "BILHETES_INSUFICIENTES");

send(newfd, resposta, strlen(resposta), 0);
```

Cliente:

```c
char resposta[64];

int n = recv(sockfd, resposta, sizeof(resposta) - 1, 0);
resposta[n] = '\0';

printf("Resposta do servidor: %s\n", resposta);
```

---
## 23. Converter mensagem para maiusculas

*Usar quando:* "converter a mensagem recebida para maiusculas antes de processar".

Adicionar include:

```c
#include <ctype.h>
```

Funcao:

```c
void para_maiusculas(char *s) {
    for (int i = 0; s[i] != '\0'; i++)
        s[i] = toupper((unsigned char)s[i]);
}
```

Uso:

```c
char msg[1024];

int n = recv(newfd, msg, sizeof(msg) - 1, 0);
msg[n] = '\0';

para_maiusculas(msg);

printf("Mensagem em maiusculas: %s\n", msg);

send(newfd, "PONG_CONFIRMADO", strlen("PONG_CONFIRMADO"), 0);
```

---
## 24. Cliente envia struct em vez de apenas int

*Usar quando:* o pedido tem quantidade + nome/evento/tipo.

```c
typedef struct {
    int quantidade;
    char evento[50];
} PedidoBilhetes;
```

Cliente:

```c
PedidoBilhetes p;

printf("Evento: ");
fgets(p.evento, sizeof(p.evento), stdin);
p.evento[strcspn(p.evento, "\n")] = '\0';

printf("Quantidade: ");
scanf("%d", &p.quantidade);

send(sockfd, &p, sizeof(p), 0);
```

Servidor:

```c
PedidoBilhetes p;

recv(newfd, &p, sizeof(p), 0);

printf("Pedido: %d bilhetes para %s\n", p.quantidade, p.evento);
```

---
## 25. Mini-template universal para o Grupo IV

Este padrao adapta-se a bilhetes, stock, estacionamento, banco, sensores, etc.

```c
recv(newfd, &pedido, sizeof(pedido), 0);

DOWN(semid, 0);

if (/* condicao valida */) {
    /* atualizar memoria partilhada */
    resposta = 1;
} else {
    resposta = 0;
}

UP(semid, 0);

send(newfd, &resposta, sizeof(resposta), 0);
```

Condicoes comuns:

```c
/* bilhetes */       estado->disponiveis >= pedido
/* stock */          produto->stock >= quantidade
/* estacionamento */ parque->vagas_livres > 0
/* banco */          conta->saldo >= valor
/* sensores */       contagem > 0
```

Atualizacoes comuns:

```c
/* bilhetes */
estado->disponiveis -= pedido;
estado->vendidos += pedido;

/* stock */
produto->stock -= quantidade;
produto->vendidos += quantidade;

/* estacionamento */
parque->vagas_livres--;
parque->carros_dentro++;

/* banco */
conta->saldo -= valor;

/* sensores */
*total += contagem;
```

---
## 26. Como reconhecer o padrao no enunciado

| Frase no enunciado | O que usar |
|--------------------|------------|
| "recurso partilhado" | memoria partilhada |
| "varios clientes" | socket TCP + talvez fork |
| "nao aceder ao mesmo tempo" | semaforo |
| "evitar corrupcao de dados" | secao critica |
| "total acumulado" | `*total += valor` |
| "nao ultrapassar limite" | `if (disponivel >= pedido)` |
| "controlar bilhetes/stock/vagas" | struct em memoria partilhada |
| "cliente envia pedido" | `send()` |
| "servidor responde confirmacao" | `send()` de resposta |

---
## 27. Esqueleto minimo para ganhar pontos

Mesmo que o codigo nao fique perfeito, tenta mostrar sempre estes elementos:

```c
shmget();
shmat();
semget();
DOWN(semid, 0);
UP(semid, 0);
socket();
bind();
listen();
accept();
recv();
send();
```

Fluxo minimo do servidor:

```c
recv(newfd, &pedido, sizeof(int), 0);

DOWN(semid, 0);

/* validar e atualizar memoria partilhada */

UP(semid, 0);

send(newfd, &resposta, sizeof(int), 0);
```

---
## 28. Referências Rápidas

### Templates memória partilhada

| Operação | Função |
|----------|--------|
| Criar segmento | `shmget(CHAVE, sizeof(T), IPC_CREAT \| 0644)` |
| Ligar ao processo | `(T *) shmat(shmid, NULL, 0)` |
| Desligar | `shmdt(ptr)` |
| Remover | `shmctl(shmid, IPC_RMID, 0)` |

### Templates semáforos

| Operação | Função |
|----------|--------|
| Criar | `semget(CHAVE, N, IPC_CREAT \| 0644)` |
| Inicializar a 1 | `UP(semid, 0)` |
| Bloquear (wait) | `DOWN(semid, n)` |
| Libertar (signal) | `UP(semid, n)` |
| Remover | `semctl(semid, 0, IPC_RMID)` |

### Sequência socket servidor TCP

```
socket() → bind() → listen() → accept() → recv()/send() → close()
```

### Sequência socket cliente TCP

```
socket() → connect() → send()/recv() → close()
```

### Regra de ouro dos semáforos

```
semOp < 0  →  DOWN  →  bloqueia se semáforo = 0
semOp > 0  →  UP    →  liberta, acorda processos à espera
```

### Ficheiros — macros de tipo (lstat)

| Macro | Verdadeiro se... |
|-------|-----------------|
| `S_ISREG(st.st_mode)` | ficheiro regular |
| `S_ISDIR(st.st_mode)` | diretório |
| `S_ISLNK(st.st_mode)` | symbolic link |
| `S_ISFIFO(st.st_mode)` | named pipe (FIFO) |

> `st.st_blocks × 512` = espaço físico alocado em bytes

