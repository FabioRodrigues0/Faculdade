#include <fcntl.h>
#include <stdio.h>
#include <stdlib.h>
#include <sys/ipc.h>
#include <sys/mman.h>
#include <sys/shm.h>
#include <sys/types.h>
#include <sys/wait.h>
#include <unistd.h>

#define SHMSZ 27

#define N 6
#define SIZE 4 * 1024 * sizeof(int)
int a[N];
int *b;

int main() {
  char c, *shm, *s;
  int chave = 5678, shmid, fd;

  shmid = shmget(chave, SHMSZ, (IPC_CREAT | 0666));
  shm = (char *)shmat(shmid, NULL, 0);

  s = shm;
  /* escreve info em memória */
  for (c = 'a'; c <= 'z'; c++)
    *s++ = c;
    /* adicçao ao fichiero original, com a tentativa de criar um nmap */
    fd = open("tmp.nmap", O_RDWR);
    lseek(fd, SIZE, SEEK_SET);
    write(fd, ""+c, 1);
  *s = '\0';

  b = (int *)nmap(0, (N + 1) * sizeof(int), PROT_WRITE | PROT_READ, MAP_SHARED,
                  fd, 0);
  /* termina o que foi adicionado  */
  while (*shm != '*') {
    sleep(1);
  }
  shmdt(shm);
  /* liberta segmento */
  exit(0);
}
