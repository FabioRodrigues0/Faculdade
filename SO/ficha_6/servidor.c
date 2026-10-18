#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>
#include <arpa/inet.h>

#define PORTA 8080
#define MAX_BUF 1024

int main(void) {
    int sock_servidor, sock_cliente;
    struct sockaddr_in endereco_servidor, endereco_cliente;
    socklen_t tamanho_cliente = sizeof(endereco_cliente);
    char buf[MAX_BUF];

    // Criar socket TCP
    sock_servidor = socket(AF_INET, SOCK_STREAM, 0);
    if (sock_servidor < 0) {
        perror("socket");
        exit(EXIT_FAILURE);
    }

    // Permitir reutilizar a porta imediatamente após terminar
    int opcao = 1;
    setsockopt(sock_servidor, SOL_SOCKET, SO_REUSEADDR, &opcao, sizeof(opcao));

    // Configurar endereço do servidor
    memset(&endereco_servidor, 0, sizeof(endereco_servidor));
    endereco_servidor.sin_family = AF_INET;
    endereco_servidor.sin_addr.s_addr = INADDR_ANY;
    endereco_servidor.sin_port = htons(PORTA);

    // Associar socket ao endereço e porta
    if (bind(sock_servidor, (struct sockaddr *)&endereco_servidor, sizeof(endereco_servidor)) < 0) {
        perror("bind");
        close(sock_servidor);
        exit(EXIT_FAILURE);
    }

    // Colocar socket em modo de escuta (máx. 1 ligação pendente)
    if (listen(sock_servidor, 1) < 0) {
        perror("listen");
        close(sock_servidor);
        exit(EXIT_FAILURE);
    }

    printf("Servidor à escuta na porta %d...\n", PORTA);

    // Aceitar ligação do cliente
    sock_cliente = accept(sock_servidor, (struct sockaddr *)&endereco_cliente, &tamanho_cliente);
    if (sock_cliente < 0) {
        perror("accept");
        close(sock_servidor);
        exit(EXIT_FAILURE);
    }

    printf("Cliente ligado: %s\n", inet_ntoa(endereco_cliente.sin_addr));

    // Receber mensagem, imprimir e devolver (eco)
    ssize_t bytes;
    while ((bytes = recv(sock_cliente, buf, sizeof(buf) - 1, 0)) > 0) {
        buf[bytes] = '\0';
        printf("Recebido: %s", buf);

        // Devolver exatamente o que foi recebido
        if (send(sock_cliente, buf, bytes, 0) < 0) {
            perror("send");
            break;
        }
    }

    if (bytes == 0)
        printf("Cliente desligou.\n");
    else if (bytes < 0)
        perror("recv");

    close(sock_cliente);
    close(sock_servidor);
    return 0;
}
