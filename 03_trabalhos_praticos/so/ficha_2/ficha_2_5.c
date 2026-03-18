#include <stdio.h> 
#include <stdlib.h> 
#include <string.h> 
#include <readline/readline.h> 
#include <readline/history.h> 

#define MAXARGS 100 
typedef struct command { 
    char *cmd; // string apenas com o comando 
    int argc; // número de argumentos 
    char *argv[MAXARGS+1]; // vector de argumentos do comando 
}

COMMAND; COMMAND parse(char *linha); 
void print_parse(COMMAND com); 

int main() { 
    char *linha; 
    COMMAND com;
    
    while (1) { 
        if ((linha = readline("run -> $ ")) == NULL) exit(0); 
        if (strlen(linha) != 0) { 
            add_history(linha); 
            com = parse(linha); 
            print_parse(com); 
        } 
        free(linha); 
    } 
}

COMMAND parse(char *linha) {
    COMMAND com;
    char *token;
    int i = 0;
    
    com.cmd = strtok(linha, " \t");
    com.argv[0] = com.cmd;
    i = 1;
    
    while ((token = strtok(NULL, " \t")) != NULL && i < MAXARGS) {
        com.argv[i] = token;
        i++;
    }
    
    com.argv[i] = NULL;
    com.argc = i - 1;
    
    return com;
} 
void print_parse(COMMAND com) {
    int i;
    
    printf("Comando: %s\n", com.cmd);
    printf("Numero de argumentos: %d\n", com.argc);
    
    for (i = 0; i <= com.argc; i++) {
        printf("argv[%d] = %s\n", i, com.argv[i]);
    }
    
    if (strcmp(com.cmd, "exit") == 0) {
        exit(0);
    }
}
