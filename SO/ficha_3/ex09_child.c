/*
 * ex09_child.c - Programa filho para o exercício 9
 *
 * Lê a variável de ambiente MY_VAR e imprime o seu valor.
 * É executado pelo ex09 através de execve().
 */

#include <stdio.h>
#include <stdlib.h>

int main(void) {
    const char *val = getenv("MY_VAR");

    if (val != NULL) {
        printf("MY_VAR = %s\n", val);
    } else {
        printf("MY_VAR não está definida no ambiente.\n");
    }

    return 0;
}
