#define N 4
#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/wait.h>

int main() {
    for (int i = 0; i < N - 1; i++) {
        printf("Processo %d | PID: %d | PPID: %d\n", i + 1, getpid(), getppid());

        if (fork() == 0) {
            /* filho continua o loop — torna-se o processo p+1 */
            continue;
        } else {
            /* pai espera pelo filho e termina */
            wait(NULL);
            exit(0);
        }
    }

    /* último processo da série */
    printf("Processo %d | PID: %d | PPID: %d\n", N, getpid(), getppid());
    return 0;
}
