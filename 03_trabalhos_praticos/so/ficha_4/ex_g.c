#include <stdio.h>
#include <unistd.h>
#include <sys/wait.h>

int main() {
    int fd[2];
    pipe(fd);

    pid_t filho = fork();

    if (filho == 0) {
        close(fd[1]); // filho nao escreve

        // redirecionar stdin do filho para a leitura da pipe
        dup2(fd[0], STDIN_FILENO);
        close(fd[0]);

        execlp("more", "more", NULL);
        perror("execlp");
        return 1;
    } else {
        close(fd[0]); // pai nao le

        for (int i = 1; i <= 100; i++) {
            dprintf(fd[1], "Linha %d\n", i);
        }

        close(fd[1]); // sinaliza fim ao filho
        waitpid(filho, NULL, 0); // pai espera pelo filho (more)
    }

    return 0;
}
