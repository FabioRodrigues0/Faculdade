#include <stdio.h>
#include <unistd.h>
#include <sys/wait.h>

int main() {
    pid_t filho = fork();

    if (filho == 0) {
        execlp("ls", "ls", "-l", NULL);
        perror("execlp");
        return 1;
    } else {
        waitpid(filho, NULL, 0);
    }

    return 0;
}
