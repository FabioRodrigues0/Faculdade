#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>
#include <arpa/inet.h>

#define PORTA 8080
#define MAX_BUF 1024

int main(int argc, char *argv[]) {
    if (argc != 2) {
        fprintf(stderr, "Uso: %s <ficheiro>\n", argv[0]);
        exit(EXIT_FAILURE);
    }

    FILE *f = fopen(argv[1], "rb");
    if (!f) { perror("fopen"); exit(EXIT_FAILURE); }

    int sock;
    struct sockaddr_in endereco_servidor;

    sock = socket(AF_INET, SOCK_STREAM, 0);
    if (sock < 0) { perror("socket"); exit(EXIT_FAILURE); }

    memset(&endereco_servidor, 0, sizeof(endereco_servidor));
    endereco_servidor.sin_family = AF_INET;
    endereco_servidor.sin_port = htons(PORTA);
    if (inet_pton(AF_INET, "127.0.0.1", &endereco_servidor.sin_addr) <= 0) {
        perror("inet_pton"); exit(EXIT_FAILURE);
    }

    if (connect(sock, (struct sockaddr *)&endereco_servidor, sizeof(endereco_servidor)) < 0) {
        perror("connect"); close(sock); exit(EXIT_FAILURE);
    }

    char buf[MAX_BUF];
    int lido;
    while ((lido = fread(buf, 1, sizeof(buf), f)) > 0) {
        if (send(sock, buf, lido, 0) < 0) {
            perror("send"); break;
        }
    }

    printf("Ficheiro '%s' enviado.\n", argv[1]);
    fclose(f);
    close(sock);
    return 0;
}
