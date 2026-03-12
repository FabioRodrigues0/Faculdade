#include <stdio.h>
#include <unistd.h>

int main() {
    printf("Eu sou um processo com o pid %d e o meu pai com o pid %d", getpid(), getppid());
    return 0;
}
