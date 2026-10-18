#include <stdio.h>
#include <sys/wait.h>
#include <unistd.h>
#include <stdlib.h>

int main() {
    setbuf(stdout, NULL);

    pid_t avo = getpid();

    pid_t filho_1 = fork();
    if(filho_1 == 0) {
        sleep(1);
        printf("|-- filho_1 %d\n", getpid());
        pid_t neto_1_1 = fork();
        if(neto_1_1 == 0) {
            printf("|   |-- neto_1_1 %d\n", getpid());
            sleep(3);
            return 0;
        }
        sleep(3);
        return 0;
    }

    pid_t filho_2 = fork();
    if(filho_2 == 0) {
        printf("|\n");
        printf("|-- filho_2 %d\n", getpid());
        pid_t neto_2_1 = fork();
        if(neto_2_1 == 0) {
            printf("    |-- neto_2_1 %d\n", getpid());
            sleep(3);
            return 0;
        }
        sleep(3);
        return 0;
    }

    printf("Avô %d\n", avo);

    sleep(1); // garante que os filhos/netos já fizeram fork antes do pstree

    char command[64];
    snprintf(command, sizeof(command), "pstree -p %d", avo);
    system(command);

    waitpid(filho_1, NULL, 0);
    waitpid(filho_2, NULL, 0);

    return 0;
}
