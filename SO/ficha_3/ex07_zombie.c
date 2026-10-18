/*
 * zombie.c - Demonstração de processo Zombie
 *
 * O filho termina imediatamente com exit(0), mas o pai entra num
 * ciclo infinito sem nunca chamar wait(). O filho fica em estado
 * defunct (zombie) na tabela de processos.
 *
 * Para observar: ps aux | grep Z
 */

#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>

int main(void) {
    pid_t pid = fork();

    if (pid < 0) {
        perror("fork");
        exit(1);
    }

    if (pid == 0) {
        /* Processo filho: termina imediatamente */
        printf("[FILHO] PID=%d, PPID=%d — a terminar com exit(0)\n",
               getpid(), getppid());
        exit(0);
    }

    /* Processo pai: ciclo infinito, nunca chama wait() */
    printf("[PAI]   PID=%d — filho criado com PID=%d\n", getpid(), pid);
    printf("[PAI]   Noutro terminal execute: ps aux | grep Z\n");
    printf("[PAI]   O filho ficará em estado defunct (zombie).\n");
    printf("[PAI]   Prima Ctrl+C para terminar o pai.\n");

    while (1) {
        sleep(1);
    }

    return 0;
}
