#include <stdio.h>
#include <unistd.h>


int main() {
    if(fork() == 0)
        printf("Filho pid: %d\n", getpid());
    else
        printf("Pai pid: %d\n", getppid());
    
    return 0;
}