#include <signal.h>
#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <stdbool.h>
#include <sys/wait.h>

#define READ 0
#define WRITE 1
#define N_F 3

volatile sig_atomic_t S = 0;

void handler(int sig) {
    S = 2;
}

int main(){
    pid_t filho[N_F];

    for(int i = 0; i < N_F; i++){
        if ((filho[i] = fork()) == 0) {
          if (i == 0) {
            signal(SIGINT, handler);
            while(S == 0){
                printf("Trabalhando..\n");
                sleep(1);
            }
            if (S == 2) {
                printf("Recebi o sinal, a fechar..\n");
            }
            exit(0);
          } else if (i == 1) {
              sleep(5);
              kill(filho[0], SIGINT);
              exit(0);
          } else if (i == 2) {
              exit(42);
          }
        }
    }

    for(int i = 0; i < N_F; i++){
        waitpid(filho[i], NULL, 0);
        printf("Filho %d terminou.\n", i+1);
    }
}
