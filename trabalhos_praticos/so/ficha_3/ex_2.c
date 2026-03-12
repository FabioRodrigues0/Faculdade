#include <stdio.h>
#include <unistd.h>
#include <sys/wait.h>


int main() {
    pid_t pid = fork();
    
    if(pid == 0) {
        printf("Eu sou o filho, e o meu PID é %d e o meu pai é %d\n", getpid(), getppid());
        sleep(5);
    }
    else {
        wait(NULL);
        printf("Eu sou o Pai, o meu pid é %d e o meu filho tem o pid %d\n", getpid(), pid);
        sleep(10);
    }
    
    return 0;
}