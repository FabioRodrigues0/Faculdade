#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <errno.h>
#include <string.h>
#include <sys/types.h>
#include <sys/socket.h>
#include <netinet/in.h>
#include <arpa/inet.h>

#define MY_PORT 3490
#define BACKLOG 10


int main(void){
  int sockfd, new_fd;
  struct sockaddr_in my_addr;
  struct sockaddr_in cl_addr;
  socklen_t sin_size;

  if((sockfd = socket(AF_INET, SOCK_STREAM, 0)) == -1){
    perror("socket");
    exit(1);
  }

  my_addr.sin_family = AF_INET;
  my_addr.sin_port = htons(MY_PORT);
  my_addr.sin_addr.s_addr = INADDR_ANY;

  if(bind(sockfd, (struct sockaddr *)&my_addr, sizeof(struct sockaddr)) == -1){
    perror("bind");
    exit(1);
  }

  while(1) {
    sin_size = sizeof(struct sockaddr_in);

    if((new_fd = accept(sockfd, (struct sockaddr *)&cl_addr, &sin_size))== -1){
      perror("accept");
      continue;
    }
    printf("server: pedido de ligacao de %s\n", inet_ntoa(cl_addr.sin_addr));
  }

  if(!fork()){
    close(sockfd);
    if(send(new_fd, "Olá Mundo!\n", 14, 0)){
      perror("send");
      close(new_fd);
      exit(0);
    }
  }
  close(new_fd);
  
  return 0;
}
