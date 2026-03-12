#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/wait.h>

int main(){
    pid_t pid;
    if ((pid = fork()) == 0) {
        for(int i = 0; i < 2 ; i++){
            printf("%d..", i);
            sleep(2);
        }
        exit(42);
    }else{
        wait(&pid);
        printf("No pai o estado do filho: %d\n", WEXITSTATUS(pid));
    }

}
