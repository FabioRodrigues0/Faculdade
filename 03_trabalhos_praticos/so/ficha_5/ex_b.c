#include <dirent.h>
#include <stdio.h>

int main(int argc, char *argv[]) {


    const char *path = argc > 1 ? argv[1] : ".";
    DIR *dir = opendir(path);
    struct dirent *dir_read;

    if (dir == NULL)
        return 1;

    while ((dir_read = readdir(dir)) != NULL) {
        const char *tipo;
        switch (dir_read->d_type) {
            case DT_REG: tipo = "ficheiro";       break;
            case DT_DIR: tipo = "diretorio";      break;
            case DT_LNK: tipo = "link simbolico"; break;
            default:     tipo = "outro";          break;
        }
        printf("%-30s [%s]\n", dir_read->d_name, tipo);
    }

    closedir(dir);
    return 0;
}
