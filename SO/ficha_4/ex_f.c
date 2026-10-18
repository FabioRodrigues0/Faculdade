#include <stdio.h>
#include <string.h>
#include <unistd.h>
#include <sys/wait.h>

int main() {
    int fd[2];
    pipe(fd);

    pid_t filho = fork();

    if (filho == 0) {
        close(fd[1]); // filho nao escreve

        char buf[256];
        ssize_t n;
        while ((n = read(fd[0], buf, sizeof(buf) - 1)) > 0) {
            buf[n] = '\0';
            printf("%s", buf);
        }

        close(fd[0]);
    } else {
        close(fd[0]); // pai nao le

        const char *msg1 = "Hello World!\n";
        const char *msg2 = "Goodbye!\n";

        write(fd[1], msg1, strlen(msg1));
        write(fd[1], msg2, strlen(msg2));

        close(fd[1]); // fecha a pipe -> filho recebe EOF
        waitpid(filho, NULL, 0);
    }

    return 0;
}
