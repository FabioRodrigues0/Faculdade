---
date: 2026-02-26
tags:
  - tipo/conceito
  - area/programacao
disciplina:
  - contexto/PC
  - contexto/SO
---
# Header Files em C

### Definição
Ficheiros com extensão `.h` que contêm declarações de funções, estruturas e constantes.

### Contexto
Programação em C — organização de código em múltiplos ficheiros.

### Explicação
Em C ficheiros `.h` mais conhecidos como "header", funcionam para definir estruturas — parecido com interfaces em outras linguagens ou a parte de declaração de uma classe (sem a implementação).

Servem para **declarar** o que existe (funções, estruturas, constantes) enquanto o ficheiro `.c` tem a **implementação**.

### Funcionamento
```c
// calculadora.h (declaração)
int soma(int a, int b);

// calculadora.c (implementação)
#include "calculadora.h"
int soma(int a, int b) {
    return a + b;
}
```

### Propriedades
- Separam declaração de implementação
- Permitem reutilizar código entre ficheiros
- Incluídos com `#include "ficheiro.h"`

### Exemplos
- `stdio.h` — contém declarações de `printf`, `scanf`, etc.
- Headers próprios para organizar projetos grandes

### Relações
- [[prototipos-funcoes-c]]
