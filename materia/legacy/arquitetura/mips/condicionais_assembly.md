---
date: 26-02-2026
tags:
  - tipo/conceito
  - area/arquitetura
  - conceito/mips
  - contexto/ACOMP
disciplina: ACOMP
---
# Condicionais em Assembly

### Definição
Comandos condicionais (branches) em [[mips]] que permitem alterar o fluxo de execução com base em comparações entre valores.

### Contexto
Implementação de estruturas if-else e condições em Assembly MIPS.

### Funcionamento

#### Instruções de Branch

| Instrucao | Sintaxe | Condicao |
|-----------|---------|----------|
| `beq` | `beq $t1, $t2, label` | branch if equal |
| `bne` | `bne $t1, $t2, label` | branch if not equal |
| `blt` | `blt $t1, $t2, label` | branch if less than (pseudo) |
| `bgt` | `bgt $t1, $t2, label` | branch if greater than (pseudo) |
| `ble` | `ble $t1, $t2, label` | branch if less or equal (pseudo) |
| `bge` | `bge $t1, $t2, label` | branch if greater or equal (pseudo) |

#### Estrutura if-else

```mips
    bne  $t0, $t1, else    # Se a != b, vai para else
    # bloco if
    j    fim
else:
    # bloco else
fim:
```

#### Instrução slt

```mips
slt  $t0, $s0, $s1    # $t0 = 1 se $s0 < $s1, senao $t0 = 0
```

### Propriedades

> [!note] Pseudo-instrucoes
> `blt`, `bgt`, `ble`, `bge` sao pseudo-instrucoes. O assembler converte-as em combinacoes de `slt` + `bne`/`beq`.

### Exemplos

```mips
# Verificar se numero e par
li   $t0, 2
div  $v0, $t0
mfhi $t1              # $t1 = resto

beq  $t1, $zero, e_par
# impar
j    fim

e_par:
# par

fim:
```

### Relacoes
- [[instrucoes_mips]]
- [[lacos_repeticao_assembly]]
- [[multiplicacao_divisao_mips]]
- [[mips]]
