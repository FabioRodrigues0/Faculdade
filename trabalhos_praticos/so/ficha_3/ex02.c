#include <stdio.h>
#include <unistd.h>
#include <sys/wait.h>


int main() {
    pid_t pid = fork();

    if (pid == 0) {
        printf("Eu sou um filho com o pid %d e o meu pai com o pid %d\n", getpid(), getppid());
    }else{
        printf("Eu sou o pai com o pid %d e o meu filho é %d\n", getpid(), pid);
        waitpid(pid, NULL, 0);
    }
    return 0;
}
