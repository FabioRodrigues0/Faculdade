#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>
#include <arpa/inet.h>

#define PORTA 8080

struct operacao {
    int  a;
    int  b;
    char op; /* '+', '-', '*', '/' */
};

int main(void) {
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

    struct operacao req;
    int a, b;
    char op;

    printf("Operando 1: "); scanf("%d", &a);
    printf("Operador (+, -, *, /): "); scanf(" %c", &op);
    printf("Operando 2: "); scanf("%d", &b);

    req.a  = htonl(a);
    req.b  = htonl(b);
    req.op = op;

    send(sock, &req, sizeof(req), 0);

    int resultado;
    if (recv(sock, &resultado, sizeof(resultado), 0) <= 0) {
        fprintf(stderr, "Erro a receber resultado.\n");
        close(sock); exit(EXIT_FAILURE);
    }
    resultado = ntohl(resultado);

    if (resultado == -1 && op == '/')
        printf("Erro: divisão por zero.\n");
    else
        printf("Resultado: %d %c %d = %d\n", a, op, b, resultado);

    close(sock);
    return 0;
}
