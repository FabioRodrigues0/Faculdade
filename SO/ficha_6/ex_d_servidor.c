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

    printf("Servidor de cálculo à escuta na porta %d...\n", PORTA);

    sock_cliente = accept(sock_servidor, (struct sockaddr *)&endereco_cliente, &tamanho_cliente);
    if (sock_cliente < 0) { perror("accept"); close(sock_servidor); exit(EXIT_FAILURE); }

    struct operacao req;
    if (recv(sock_cliente, &req, sizeof(req), 0) <= 0) {
        fprintf(stderr, "Erro a receber operação.\n");
        close(sock_cliente); close(sock_servidor); exit(EXIT_FAILURE);
    }

    int a = ntohl(req.a);
    int b = ntohl(req.b);
    int resultado;

    switch (req.op) {
        case '+': resultado = a + b; break;
        case '-': resultado = a - b; break;
        case '*': resultado = a * b; break;
        case '/':
            if (b == 0) { resultado = -1; break; } /* código de erro */
            resultado = a / b; break;
        default:
            fprintf(stderr, "Operador desconhecido: %c\n", req.op);
            resultado = -1;
    }

    printf("Pedido: %d %c %d = %d\n", a, req.op, b, resultado);

    int resultado_net = htonl(resultado);
    send(sock_cliente, &resultado_net, sizeof(resultado_net), 0);

    close(sock_cliente);
    close(sock_servidor);
    return 0;
}
