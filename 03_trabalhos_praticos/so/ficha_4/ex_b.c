#define N 3
#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/wait.h>

int main() {
    for (int i = 0; i < N; i++) {
        if (fork() == 0) {
            /* filho: imprime e termina — pai do filho é sempre o processo original */
            printf("Filho %d | PID: %d | PPID: %d\n", i + 1, getpid(), getppid());
            exit(0);
        }
        /* pai: continua o loop e cria o próximo filho */
    }

    for (int i = 0; i < N; i++)
        wait(NULL);

    return 0;
}
