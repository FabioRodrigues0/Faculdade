---
date: 26-02-2026
tags:
  - tipo/conceito
  - area/arquitetura
  - conceito/mips
  - contexto/ACOMP
disciplina: ACOMP
---
# Lacos de Repeticao em Assembly

### Definicao
Os lacos de repeticao (loops) em [[mips]] sao implementados atraves de combinacoes de [[condicionais_assembly|branches]] e jumps.

### Contexto
Implementacao de estruturas while, for e do-while em Assembly MIPS.

### Funcionamento

#### Estrutura While

**C:**
```c
while (i < 10) {
    // corpo
    i++;
}
```

**Assembly:**
```mips
while:
    bge  $t0, 10, fim    # Se i >= 10, sai
    # corpo do loop
    addi $t0, $t0, 1     # i++
    j    while
fim:
```

#### Estrutura For

```mips
    move $t0, $zero      # i = 0
for:
    bge  $t0, $t1, fim   # Se i >= n, sai
    # corpo do loop
    addi $t0, $t0, 1     # i++
    j    for
fim:
```

#### Estrutura Do-While

```mips
do_while:
    # corpo do loop
    addi $t0, $t0, 1     # i++
    blt  $t0, 10, do_while  # Se i < 10, repete
```

### Propriedades

> [!tip] Escolha do Branch
> Use a condicao **oposta** ao que mantem o loop para decidir quando **sair**:
> - `while (i < 10)` -> `bge $t0, 10, fim`
> - `while (i != 0)` -> `beq $t0, $zero, fim`

### Exemplos

```mips
# Imprimir 0 ate N
.data
espaco: .asciiz " "

.text
    move $t1, $zero      # contador = 0
loop:
    bgt  $t1, $t0, fim   # Se contador > N, sai
    
    li   $v0, 1
    move $a0, $t1
    syscall              # Imprimir contador
    
    li   $v0, 4
    la   $a0, espaco
    syscall              # Imprimir espaco
    
    addi $t1, $t1, 1
    j    loop
fim:
```

### Relacoes
- [[condicionais_assembly]]
- [[instrucoes_mips]]
- [[mips]]
