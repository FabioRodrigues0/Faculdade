/*
 * ex08.c - Comunicação e Controlo com Sinais (kill)
 *
 * Instala um tratador para SIGINT (Ctrl+C).
 * Em vez de terminar, imprime uma mensagem e incrementa um contador.
 * Termina quando o contador chega a 3 ou ao receber SIGTERM.
 *
 * Enviar SIGTERM de outro terminal:
 *   kill <PID>          (SIGTERM é o sinal por omissão)
 *   kill -SIGTERM <PID>
 */

#include <stdio.h>
#include <stdlib.h>
#include <signal.h>
#include <unistd.h>

static volatile int contador = 0;

void handler_sigint(int sig) {
    (void)sig; /* suprimir aviso de parâmetro não utilizado */
    contador++;
    printf("\nSinal capturado, mas não vou terminar agora! (Ctrl+C: %d/3)\n",
           contador);

    if (contador >= 3) {
        printf("Contador chegou a 3 — a terminar.\n");
        exit(0);
    }
}

void handler_sigterm(int sig) {
    (void)sig;
    printf("\nSIGTERM recebido — a terminar por ordem externa.\n");
    exit(0);
}

int main(void) {
    signal(SIGINT,  handler_sigint);
    signal(SIGTERM, handler_sigterm);

    printf("PID=%d — à espera de sinais.\n", getpid());
    printf("  Ctrl+C     → capturado (termina ao 3.º)\n");
    printf("  kill %d  → SIGTERM termina imediatamente\n\n", getpid());

    while (1) {
        pause(); /* bloqueia até chegar um sinal */
    }

    return 0;
}
