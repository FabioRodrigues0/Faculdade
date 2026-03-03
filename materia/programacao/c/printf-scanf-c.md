---
date: 2026-02-26
tags:
  - tipo/conceito
  - area/programacao
disciplina:
  - contexto/PC
  - contexto/SO
---
# printf e scanf em C

### Definição
Funções de entrada/saída formatada em C — `printf` para imprimir, `scanf` para ler.

### Contexto
Programação em C — input/output básico.

### Explicação
`scanf` e `printf` funcionam de uma forma muito parecida em termos de código.

**printf**: O primeiro parâmetro é a string que vai ser impressa. Nos sítios onde vão ser postas as variáveis mete-se `%` seguido de uma letra que representa o tipo de dado que irá estar naquele sítio. Os parâmetros seguintes são, pela ordem dos `%` postos, as variáveis que irão preencher esses sítios.

**scanf**: No primeiro parâmetro é igualmente `%` seguido de uma letra que representa o tipo de dado que vai ler. A seguir vem a variável que vai receber esse valor, mas antes da variável tem que estar um `&` (para passar o endereço). O `scanf` pode ler mais do que um valor num só `scanf`.

> [!note] Exceção
> Arrays (como strings `char[]`) não precisam do `&` porque o nome do array já é um endereço.

### Funcionamento
```c
int idade = 20;
printf("Tens %d anos", idade);

int x, y;
scanf("%d %d", &x, &y);
```

### Propriedades
| Letra | Tipo |
|-------|------|
| `%d` | int |
| `%f` | float |
| `%lf` | double |
| `%c` | char |
| `%s` | string |

### Exemplos
```c
float nota;
printf("Introduz a nota: ");
scanf("%f", &nota);
printf("A tua nota é %.2f", nota);
```

### Relações
- [[pointers-c]] — explica porque o `&` é necessário no scanf
