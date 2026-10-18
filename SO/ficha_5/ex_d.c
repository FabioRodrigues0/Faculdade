#include <dirent.h>
#include <stdio.h>
#include <string.h>
#include <sys/stat.h>

int main(int argc, char *argv[]) {
    const char *path = argc > 1 ? argv[1] : ".";
    DIR *dir = opendir(path);

    if (dir == NULL) {
        perror("opendir");
        return 1;
    }

    printf("%-30s %10s %12s %12s %s\n",
           "Nome", "Blocos", "Bytes reais", "Espaço fisico", "Diferença");
    printf("%-30s %10s %12s %12s %s\n",
           "-----", "------", "-----------", "-------------", "---------");

    struct dirent *dp;
    while ((dp = readdir(dir)) != NULL) {
        if (dp->d_type != DT_REG)
            continue;

        char filepath[4096];
        snprintf(filepath, sizeof(filepath), "%s/%s", path, dp->d_name);

        struct stat st;
        if (stat(filepath, &st) != 0)
            continue;

        long bytes = st.st_size;
        long blocos = st.st_blocks;
        long espaco_fisico = blocos * 512;
        long diferenca = espaco_fisico - bytes;

        printf("%-30s %10ld %12ld %12ld %+ld\n",
               dp->d_name, blocos, bytes, espaco_fisico, diferenca);
    }

    closedir(dir);
    return 0;
}
