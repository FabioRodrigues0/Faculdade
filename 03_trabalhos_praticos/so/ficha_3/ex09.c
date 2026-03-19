/*
 * ex09.c - Substituição Dinâmica com execve
 *
 * Define um ambiente personalizado e usa execve() para lançar
 * ex09_child, que imprime MY_VAR com getenv().
 *
 * Nota: execve() substitui completamente a imagem do processo;
 * ao contrário de execlp(), permite passar um envp[] próprio,
 * independente do ambiente herdado do pai.
 */

#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>

int main(void) {
    /* Ambiente personalizado passado ao programa filho */
    char *envp[] = {
        "MY_VAR=SistemasOperativos",
        "OUTRO_VAR=Ficha3",
        NULL   /* array deve terminar com NULL */
    };

    /* Argumentos para o programa filho (argv[0] = nome do programa) */
    char *argv[] = {
        "./ex09_child",
        NULL
    };

    printf("[PAI] A lançar ex09_child com execve()...\n");
    printf("[PAI] Ambiente passado: MY_VAR=SistemasOperativos\n\n");

    execve("./ex09_child", argv, envp);

    /* Só chega aqui se execve() falhar */
    perror("execve");
    return 1;
}
