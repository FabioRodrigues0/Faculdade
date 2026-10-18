#include <stdio.h> 
#define SIZE 10 
#define SUCCESS 1 
void show_vetor(char *a); 
    
int main() { 
    static char v[SIZE] = {'a', 'b', 'c', 'd', 'e', 'f', 'g', 'h', 'i', 'j'};
    
    show_vetor(v);
    
    return SUCCESS; 
} 
void show_vetor(char *a) { 
    /* imprima aqui os valores e endereços de cada elemento do vetor */ 
    for (int i = 0; i < SIZE; i++) {
        printf("valor: %c endereco: %p\n", a[i], &a[i]);
    }
}