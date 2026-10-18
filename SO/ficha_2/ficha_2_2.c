#include <stdio.h>

int main()
{
    char c, *cptr; 
    c = 'a'; 
    cptr = &c;
    
    int i, *iptr;
    i = 0;
    iptr = &i;
    
    double d, *dptr;
    d = 0.0;
    dptr = &d;
    
    float f, *fptr;
    f = 0.0;
    fptr = &f;
    
    long l, *lptr;
    l = 0;
    lptr = &l;
    
    short s, *sptr;
    s = 0;
    sptr = &s;
    
    printf(" %8s | %8s | %24s\n", " ", "tamanho", "tamanho");
    printf(" %8s | %8s | %8s | %8s | %8s |\n", "tipo", " ", "do endereço", "do pointer", "do conteúdo apontado");
    printf(" %8s | %8zu | %11zu | %10zu | %20zu |\n", "char", sizeof(c), sizeof(&c), sizeof(cptr), sizeof(*cptr));
    printf(" %8s | %8zu | %11zu | %10zu | %20zu |\n", "int", sizeof(i), sizeof(&i), sizeof(iptr), sizeof(*iptr));
    printf(" %8s | %8zu | %11zu | %10zu | %20zu |\n", "double", sizeof(d), sizeof(&d), sizeof(dptr), sizeof(*dptr));
    printf(" %8s | %8zu | %11zu | %10zu | %20zu |\n", "float", sizeof(f), sizeof(&f), sizeof(fptr), sizeof(*fptr));
    printf(" %8s | %8zu | %11zu | %10zu | %20zu |\n", "long", sizeof(l), sizeof(&l), sizeof(lptr), sizeof(*lptr));
    printf(" %8s | %8zu | %11zu | %10zu | %20zu |\n", "short", sizeof(s), sizeof(&s), sizeof(sptr), sizeof(*sptr));
    
    return 0;
}