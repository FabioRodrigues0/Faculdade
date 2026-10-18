#include <stdio.h>
#include <signal.h>
#include <unistd.h>

void handler(int sig) {
    if (sig == SIGTSTP) {
        printf("\n[CTRL-Z recebido] SIGTSTP ignorado — o processo continua.\n");
        fflush(stdout);
    } else if (sig == SIGINT) {
        printf("\n[CTRL-C recebido] SIGINT ignorado — o processo continua.\n");
        fflush(stdout);
    }
}

int main() {
    printf("PID: %d\n", getpid());
    fflush(stdout);

    signal(SIGTSTP, handler);
    signal(SIGINT, handler);

    while (1) {
        pause(); // bloqueia ate receber um sinal
    }

    return 0;
}
