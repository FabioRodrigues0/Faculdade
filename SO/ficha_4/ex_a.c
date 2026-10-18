#include <stdio.h>
#include <unistd.h>

int main() {
    if(fork()==0){
        printf("PID Filho: %d | PID do Pai: %d | UID: %d\n",getpid(), getppid(), getuid());
    } else{
        printf("PID Pai: %d | PID do Pai: %d | UID: %d\n", getpid(), getppid(), getuid());
    }
    
    return 0;
}