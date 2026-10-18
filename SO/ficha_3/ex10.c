/*
 * ex10.c - UID Real vs UID Efetivo (SetUID)
 *
 * Imprime o UID Real e o UID Efetivo do processo.
 *
 * Passos para observar o efeito do bit SetUID:
 *   gcc -o ex10 ex10.c
 *   sudo chown root:root ex10
 *   sudo chmod u+s ex10
 *   ./ex10          ← executar como utilizador normal
 *
 * Sem SetUID: UID Real == UID Efetivo (ambos o do utilizador)
 * Com SetUID: UID Real  = utilizador normal
 *             UID Efetivo = 0 (root, dono do ficheiro)
 *
 * Utilidade prática:
 *   Permite que um programa execute com privilégios elevados (root)
 *   apenas enquanto necessário, sem dar uma shell root ao utilizador.
 *   Exemplos reais: passwd(1), sudo(8), ping(8).
 */

#include <stdio.h>
#include <unistd.h>

int main(void) {
    uid_t uid_real    = getuid();
    uid_t uid_efetivo = geteuid();

    printf("UID Real    (getuid)  = %d\n", uid_real);
    printf("UID Efetivo (geteuid) = %d\n", uid_efetivo);

    if (uid_real == uid_efetivo) {
        printf("\nOs UIDs são iguais: o bit SetUID NÃO está ativo,\n"
               "ou o programa não pertence ao root.\n");
    } else {
        printf("\nOs UIDs são DIFERENTES: o bit SetUID está ativo!\n"
               "O processo corre com privilégios do dono do ficheiro (UID=%d),\n"
               "mas foi lançado pelo utilizador com UID=%d.\n",
               uid_efetivo, uid_real);
        printf("\nUtilidade prática: o programa pode aceder a recursos\n"
               "protegidos (ex: /etc/shadow) sem dar acesso root permanente\n"
               "ao utilizador.\n");
    }

    return 0;
}
