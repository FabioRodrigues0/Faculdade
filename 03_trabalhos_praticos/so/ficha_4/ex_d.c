#define N 10
#include <stdio.h>
#include <sys/wait.h>
#include <unistd.h>
#include <string.h>


int writeFibonaci(int anterior, int atual) {
  int seguinte = anterior + atual;
  return seguinte;
}

int main() {
  pid_t filho = fork();
  char fibo[100] = "";
  int seguinte = 0, anterior = 0;
  
  if (filho == 0) {
    strcat(fibo, "0");
    for (int i = 0; i < N; i++) {
      if (i == 0) {
        seguinte = writeFibonaci(i, i);
        anterior = i;
        sprintf(fibo, ",%d", seguinte);
      } else {
        seguinte = writeFibonaci(anterior, seguinte);
        anterior = seguinte;
        sprintf(fibo, ",%d", seguinte);
      }
    }
  } else {
    printf("%s",fibo);
    waitpid(filho, NULL, 0);
  }
  printf("%s", fibo);
  return 0;
}
