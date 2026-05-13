#include <fcntl.h>
#include <stdio.h>
#include <stdlib.h>
#include <sys/mman.h>
#include <unistd.h>

#define SHMSZ    27
#define SHM_FILE "tmp.mmap"

int main() {
  char *shm, *s;
  int fd;

  fd = open(SHM_FILE, O_RDWR);
  shm = (char *)mmap(NULL, SHMSZ, PROT_READ | PROT_WRITE, MAP_SHARED, fd, 0);
  close(fd);

  for (s = shm; *s != '\0'; s++)
    putchar(*s);
  putchar('\n');
  *shm = '*';

  munmap(shm, SHMSZ);
  exit(0);
}
