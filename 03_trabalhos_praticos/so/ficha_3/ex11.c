/*
 * ex11.c - Micro-Shell
 *
 * Interpretador de comandos minimalista:
 *   1. Lê uma linha do teclado (stdin).
 *   2. Faz fork() de um processo filho.
 *   3. O filho usa execvp() para executar o comando.
 *   4. O pai aguarda com waitpid() e volta a pedir um comando.
 *
 * Suporta comandos com argumentos (ex: ls -l /tmp).
 * Sair: "exit" ou Ctrl+D (EOF).
 */

#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>
#include <sys/wait.h>

#define MAX_LINE  1024
#define MAX_ARGS  64

/* Divide a linha em tokens e preenche argv[]. Devolve nº de argumentos. */
static int parse(char *linha, char *argv[]) {
    int n = 0;
    char *token = strtok(linha, " \t\n");
    while (token != NULL && n < MAX_ARGS - 1) {
        argv[n++] = token;
        token = strtok(NULL, " \t\n");
    }
    argv[n] = NULL;
    return n;
}

int main(void) {
    char  linha[MAX_LINE];
    char *args[MAX_ARGS];

    printf("micro-shell — 'exit' ou Ctrl+D para sair\n");

    while (1) {
        printf("msh> ");
        fflush(stdout);

        /* Lê linha; termina no EOF (Ctrl+D) */
        if (fgets(linha, sizeof(linha), stdin) == NULL) {
            printf("\n");
            break;
        }

        /* Ignora linhas em branco */
        if (parse(linha, args) == 0)
            continue;

        /* Comando de saída */
        if (strcmp(args[0], "exit") == 0)
            break;

        pid_t pid = fork();

        if (pid < 0) {
            perror("fork");
            continue;
        }

        if (pid == 0) {
            /* Processo filho: substitui imagem com o comando pedido */
            execvp(args[0], args);
            /* Só chega aqui se execvp() falhar */
            perror(args[0]);
            exit(127); /* convenção: comando não encontrado */
        }

        /* Processo pai: aguarda o filho */
        int status;
        waitpid(pid, &status, 0);

        if (WIFEXITED(status)) {
            printf("[msh] processo filho terminou com código %d\n",
                   WEXITSTATUS(status));
        } else if (WIFSIGNALED(status)) {
            printf("[msh] processo filho morto pelo sinal %d\n",
                   WTERMSIG(status));
        }
    }

    printf("msh: a sair.\n");
    return 0;
}
