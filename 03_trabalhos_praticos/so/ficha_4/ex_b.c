#define N 3
#include <stdio.h>
#include <unistd.h>
#include <sys/wait.h>

void printPID(int num_f,int pid, int ppid){
    printf("-----\n");
    printf("Filho %d:\n", num_f);
    printf("  PID: %d\n", pid);
    printf("  PPID: %d\n", ppid);
    printf("-----\n");    
}

int main(){
    for (int i = 0; i < N; i++) {
        if(fork() == 0){
            printPID(i+1, getpid(), getppid());
        }else{
            break;
        }
    }
    return 0;
}