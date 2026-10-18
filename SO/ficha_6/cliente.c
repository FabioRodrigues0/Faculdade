#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>
#include <arpa/inet.h>

#define PORTA 8080
#define MAX_BUF 1024

int main(void) {
    int sock;
    struct sockaddr_in endereco_servidor;
    char buf[MAX_BUF];

    // Criar socket TCP
    sock = socket(AF_INET, SOCK_STREAM, 0);
    if (sock < 0) {
        perror("socket");
        exit(EXIT_FAILURE);
    }

    // Configurar endereço do servidor
    memset(&endereco_servidor, 0, sizeof(endereco_servidor));
    endereco_servidor.sin_family = AF_INET;
    endereco_servidor.sin_port = htons(PORTA);

    // Converter endereço IP de texto para binário
    if (inet_pton(AF_INET, "127.0.0.1", &endereco_servidor.sin_addr) <= 0) {
        perror("inet_pton");
        close(sock);
        exit(EXIT_FAILURE);
    }

    // Estabelecer ligação ao servidor
    if (connect(sock, (struct sockaddr *)&endereco_servidor, sizeof(endereco_servidor)) < 0) {
        perror("connect");
        close(sock);
        exit(EXIT_FAILURE);
    }

    printf("Ligado ao servidor. Escreva mensagens (Ctrl+D para sair):\n");

    // Ler input do utilizador e enviar ao servidor
    while (fgets(buf, sizeof(buf), stdin) != NULL) {
        ssize_t bytes_enviados = send(sock, buf, strlen(buf), 0);
        if (bytes_enviados < 0) {
            perror("send");
            break;
        }

        // Receber eco do servidor
        ssize_t bytes_recebidos = recv(sock, buf, sizeof(buf) - 1, 0);
        if (bytes_recebidos <= 0) {
            if (bytes_recebidos == 0)
                printf("Servidor desligou.\n");
            else
                perror("recv");
            break;
        }

        buf[bytes_recebidos] = '\0';
        printf("Eco do servidor: %s", buf);
    }

    close(sock);
    return 0;
}
