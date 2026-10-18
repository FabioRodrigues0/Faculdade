#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>
#include <arpa/inet.h>
#include <sys/wait.h>

#define PORTA 8080
#define MAX_BUF 1024

void tratar_cliente(int sock_cliente) {
    char buf[MAX_BUF];
    ssize_t bytes;
    while ((bytes = recv(sock_cliente, buf, sizeof(buf) - 1, 0)) > 0) {
        buf[bytes] = '\0';
        printf("[filho %d] Recebido: %s", getpid(), buf);
        send(sock_cliente, buf, bytes, 0);
    }
}

int main(void) {
    int sock_servidor, sock_cliente;
    struct sockaddr_in endereco_servidor, endereco_cliente;
    socklen_t tamanho_cliente = sizeof(endereco_cliente);

    sock_servidor = socket(AF_INET, SOCK_STREAM, 0);
    if (sock_servidor < 0) { perror("socket"); exit(EXIT_FAILURE); }

    int opcao = 1;
    setsockopt(sock_servidor, SOL_SOCKET, SO_REUSEADDR, &opcao, sizeof(opcao));

    memset(&endereco_servidor, 0, sizeof(endereco_servidor));
    endereco_servidor.sin_family = AF_INET;
    endereco_servidor.sin_addr.s_addr = INADDR_ANY;
    endereco_servidor.sin_port = htons(PORTA);

    if (bind(sock_servidor, (struct sockaddr *)&endereco_servidor, sizeof(endereco_servidor)) < 0) {
        perror("bind"); close(sock_servidor); exit(EXIT_FAILURE);
    }

    if (listen(sock_servidor, 10) < 0) {
        perror("listen"); close(sock_servidor); exit(EXIT_FAILURE);
    }

    printf("Servidor concorrente à escuta na porta %d...\n", PORTA);

    while (1) {
        sock_cliente = accept(sock_servidor, (struct sockaddr *)&endereco_cliente, &tamanho_cliente);
        if (sock_cliente < 0) { perror("accept"); continue; }

        printf("Cliente ligado: %s\n", inet_ntoa(endereco_cliente.sin_addr));

        pid_t pid = fork();
        if (pid < 0) {
            perror("fork"); close(sock_cliente); continue;
        }
        if (pid == 0) {
            /* filho: trata este cliente */
            close(sock_servidor);
            tratar_cliente(sock_cliente);
            close(sock_cliente);
            exit(0);
        }
        /* pai: fecha socket do cliente e volta a escutar */
        close(sock_cliente);
        waitpid(-1, NULL, WNOHANG); /* evitar processos zombie */
    }

    close(sock_servidor);
    return 0;
}
