---
date: 2026-02-26
tags:
  - tipo/conceito
  - area/programacao
disciplina:
  - contexto/PC
  - contexto/SO
---
# Pointers em C

### Definição
Variável que guarda o endereço de memória de outra variável.

### Contexto
Programação em C — gestão de memória e passagem por referência.

### Explicação
Para apontar para o valor de uma variável primeiro tem que se criar o pointer. Exemplo: se for `int` o tipo, `int*` é um pointer de um valor int.

Para atribuires o endereço de uma variável a um pointer tem que se meter o `&` antes da variável (parecido com o que se faz em scanf). No caso do pointer em si não se mete nada, é como se fosse uma variável normal — mas tens que saber que é um pointer.

Se quiseres fazer ao contrário — atribuir o valor que já está num pointer para uma variável — mete-se o `*` antes do pointer. Se quiseres usar um pointer para dar print do seu valor é preciso meter o `*` antes do pointer no print, porque estás a aceder ao valor apontado.

Ao atribuir uma variável a um pointer, se for alterada a variável depois de outra forma também se altera o valor do pointer pois eles estão interligados. Igualmente se for alterado o valor através do pointer também se altera o valor da variável.

### Funcionamento
```c
int x = 10;
int* ptr = &x;  // ptr aponta para x

int y = *ptr;   // y fica com o valor de x (10)

*ptr = 30;      // x também fica 30
```

### Propriedades
| Operação | Sintaxe | O que faz |
|----------|---------|-----------|
| Declarar pointer | `int* ptr` | Cria pointer para int |
| Obter endereço | `&x` | Dá o endereço de x |
| Dereferência | `*ptr` | Acede ao valor apontado |

### Exemplos
```c
int x = 10;
int* ptr = &x;

x = 20;
printf("%d", *ptr);  // imprime 20

*ptr = 30;
printf("%d", x);     // imprime 30
```

### Relações
- [[printf-scanf-c]] — usa `&` no scanf pela mesma razão
