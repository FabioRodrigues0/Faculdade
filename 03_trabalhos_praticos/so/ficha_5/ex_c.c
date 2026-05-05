#include <stdio.h>
#include <string.h>
#include <stdlib.h>
#include <errno.h>
#include <dirent.h>
#include <sys/stat.h>

    // recebe a pasta que irá a começar a procurar
    // e o nome do ficheiro que tem que procurar
int search(const char *dir, const char *name) {
    // abre pasta pelo caminho recebido
    DIR *dirp = opendir(dir);
    if (dirp == NULL)
        return 0;

    struct dirent *dp;
    int found = 0;
    // lê o caminho
    while (!found && (dp = readdir(dirp)) != NULL) {
        if (strcmp(dp->d_name, ".") == 0 || strcmp(dp->d_name, "..") == 0)
            continue;

        char path[4096];
        snprintf(path, sizeof(path), "%s/%s", dir, dp->d_name);

        if (strcmp(dp->d_name, name) == 0) {
            printf("Encontrado: %s\n", path);
            found = 1;
        } else {
            struct stat st;
            if (stat(path, &st) == 0 && S_ISDIR(st.st_mode))
                found = search(path, name);
        }
    }

    closedir(dirp);
    return found;
}

int main(int argc, char *argv[]) {
    if (argc < 2) {
        printf("Uso: %s <nome_ficheiro>\n", argv[0]);
        return 1;
    }

    if (!search(".", argv[1]))
        printf("Não encontrado: %s\n", argv[1]);

    return 0;
}
