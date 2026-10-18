#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>
#include <arpa/inet.h>

#define PORTA 8080
#define MAX_BUF 1024
#define FICHEIRO_DESTINO "recebido.bin"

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

    if (listen(sock_servidor, 1) < 0) {
        perror("listen"); close(sock_servidor); exit(EXIT_FAILURE);
    }

    printf("Servidor à escuta na porta %d...\n", PORTA);

    sock_cliente = accept(sock_servidor, (struct sockaddr *)&endereco_cliente, &tamanho_cliente);
    if (sock_cliente < 0) { perror("accept"); close(sock_servidor); exit(EXIT_FAILURE); }

    printf("Cliente ligado: %s\n", inet_ntoa(endereco_cliente.sin_addr));

    FILE *f = fopen(FICHEIRO_DESTINO, "wb");
    if (!f) { perror("fopen"); exit(EXIT_FAILURE); }

    char buf[MAX_BUF];
    ssize_t n;
    while ((n = recv(sock_cliente, buf, sizeof(buf), 0)) > 0) {
        fwrite(buf, 1, n, f); /* n bytes exactos — não sizeof(buf) */
    }

    fclose(f);
    printf("Ficheiro guardado em '%s'.\n", FICHEIRO_DESTINO);

    close(sock_cliente);
    close(sock_servidor);
    return 0;
}
