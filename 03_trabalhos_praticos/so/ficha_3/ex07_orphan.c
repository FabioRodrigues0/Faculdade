/*
 * orphan.c - Demonstração de processo Órfão
 *
 * O pai termina antes do filho. O filho imprime o seu PPID antes e
 * depois do pai morrer. O init (PID=1) ou o systemd passa a ser o
 * novo pai (processo de adoção).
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
        /* Processo filho */
        printf("[FILHO] PID=%d — PPID antes do pai morrer: %d\n",
               getpid(), getppid());

        /* Aguarda o pai terminar */
        sleep(2);

        /* Após o pai terminar, o filho é adotado pelo init/systemd */
        printf("[FILHO] PID=%d — PPID depois do pai morrer: %d\n",
               getpid(), getppid());
        printf("[FILHO] O novo pai (processo de adoção) é o PID=%d (init/systemd)\n",
               getppid());

        sleep(2); /* mantém o filho vivo para observação */
        printf("[FILHO] a terminar.\n");
        exit(0);
    }

    /* Processo pai: termina imediatamente, antes do filho */
    printf("[PAI]   PID=%d — filho criado com PID=%d\n", getpid(), pid);
    printf("[PAI]   a terminar antes do filho...\n");
    exit(0);
}
