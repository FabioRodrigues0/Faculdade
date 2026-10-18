#include <ctype.h>
#include <stdio.h>
#include <unistd.h>

#define READ 0
#define WRITE 1

int main() {
  char texto[100], str[100];
  int fd[2];

  printf("Escreva um texto");
  if (pipe(fd) == -1) {
    perror("pipe");
    return 1;
  } else {
    if (fork() == 0) {
      close(fd[WRITE]);
      read(fd[READ], texto, sizeof(texto));
      for(int i = 0; texto[i]; i++){
        str[i] = tolower(texto[i]);
      }
      printf("Texto recebido: %s", str);
      close(fd[READ]);
    } else {
      close(fd[READ]);
      fgets(texto, sizeof(texto), stdin);
      write(fd[WRITE], texto, sizeof(texto));
      close(fd[WRITE]);
    }
  }

  return 0;
}
