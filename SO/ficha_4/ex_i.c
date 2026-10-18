#include <stdio.h>
#include <signal.h>
#include <unistd.h>
#include <sys/wait.h>

pid_t pid_pai, pid_filho;

void handler(int sig) {
    // acordar do pause() — a logica esta no ciclo principal
    (void)sig;
}

int main() {
    pid_pai = getpid();

    signal(SIGUSR1, handler);

    pid_filho = fork();

    if (pid_filho == 0) {
        // processo filho
        signal(SIGUSR1, handler);

        for (int i = 20; i >= 2; i -= 2) {
            printf("Filho: %d\n", i);
            fflush(stdout);
            kill(pid_pai, SIGUSR1); // acorda o pai
            pause();               // espera que o pai o acorde
        }
    } else {
        // processo pai
        for (int i = 19; i >= 1; i -= 2) {
            pause();               // espera que o filho o acorde
            printf("Pai: %d\n", i);
            fflush(stdout);
            kill(pid_filho, SIGUSR1); // acorda o filho
        }

        waitpid(pid_filho, NULL, 0);
    }

    return 0;
}
