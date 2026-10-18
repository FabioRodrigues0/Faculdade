#include <fcntl.h>
#include <stdio.h>
#include <stdlib.h>
#include <sys/mman.h>
#include <unistd.h>

#define SHMSZ    27
#define SHM_FILE "tmp.mmap"

int main() {
  char c, *shm, *s;
  int fd;

  fd = open(SHM_FILE, O_RDWR | O_CREAT | O_TRUNC, 0666);
  ftruncate(fd, SHMSZ);
  shm = (char *)mmap(NULL, SHMSZ, PROT_READ | PROT_WRITE, MAP_SHARED, fd, 0);
  close(fd);

  s = shm;
  for (c = 'a'; c <= 'z'; c++)
    *s++ = c;
  *s = '\0';

  while (*shm != '*')
    sleep(1);

  munmap(shm, SHMSZ);
  unlink(SHM_FILE);
  exit(0);
}
