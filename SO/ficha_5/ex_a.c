#include <dirent.h>
#include <stdio.h>

int main(int argc, char *argv[]) {


    const char *path = argc > 1 ? argv[1] : ".";
    DIR *dir = opendir(path);
    struct dirent *dir_read;

    if (dir == NULL)
        return 1;

    while ((dir_read = readdir(dir)) != NULL) {
        printf("%s\n", dir_read->d_name);
    }

    closedir(dir);
    return 0;
}
