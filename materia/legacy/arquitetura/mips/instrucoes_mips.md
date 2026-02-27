---
date: 26-02-2026
tags:
  - tipo/conceito
  - area/arquitetura
  - conceito/mips
  - contexto/ACOMP
disciplina: ACOMP
---
# Instruções MIPS

### Definição
Conjunto de instruções da arquitetura [[mips]], organizadas em categorias funcionais. Todas as instruções tem 32 bits de tamanho fixo.

### Contexto
Conhecer as instruções e fundamental para programar em Assembly MIPS.

### Funcionamento

#### Load/Store

| Instrucao | Sintaxe | Descricao |
|-----------|---------|-----------|
| `lw` | `lw $t0, offset($s0)` | Load word (4 bytes) |
| `lh` | `lh $t0, offset($s0)` | Load half-word (2 bytes) |
| `lb` | `lb $t0, offset($s0)` | Load byte |
| `sw` | `sw $t0, offset($s0)` | Store word |
| `la` | `la $t0, label` | Load address (pseudo) |
| `li` | `li $t0, immed` | Load immediate (pseudo) |

#### Aritméticas

| Instrucao | Sintaxe | Operacao |
|-----------|---------|----------|
| `add` | `add $d, $s, $t` | `$d = $s + $t` |
| `addi` | `addi $d, $s, imm` | `$d = $s + imm` |
| `sub` | `sub $d, $s, $t` | `$d = $s - $t` |
| `mul` | `mul $d, $s, $t` | `$d = $s * $t` |
| `div` | `div $s, $t` | `lo = $s / $t`, `hi = $s % $t` |

#### Logicas e Shifts

| Instrucao | Sintaxe | Operacao |
|-----------|---------|----------|
| `and` | `and $d, $s, $t` | `$d = $s AND $t` |
| `or` | `or $d, $s, $t` | `$d = $s OR $t` |
| `sll` | `sll $d, $t, n` | `$d = $t << n` |
| `srl` | `srl $d, $t, n` | `$d = $t >> n` |

#### Controlo de Fluxo

| Instrucao | Sintaxe | Condicao |
|-----------|---------|----------|
| `beq` | `beq $s, $t, label` | branch if `$s == $t` |
| `bne` | `bne $s, $t, label` | branch if `$s != $t` |
| `blt` | `blt $s, $t, label` | branch if `$s < $t` (pseudo) |
| `j` | `j label` | Jump incondicional |
| `jal` | `jal label` | Jump and link |
| `jr` | `jr $ra` | Jump para registo |

### Propriedades

- Todas as instruções tem 32 bits
- Arquitetura load/store (operações apenas em registos)
- Pseudo-instruções expandidas pelo assembler

### Exemplos

```mips
.data
    valor: .word 10

.text
main:
    lw   $t0, valor      # Carregar valor
    addi $t1, $t0, 5     # $t1 = $t0 + 5
    mul  $t2, $t0, $t1   # $t2 = $t0 * $t1
    
    li   $v0, 1          # Syscall: print int
    move $a0, $t2
    syscall
```

### Relacoes
- [[mips]]
- [[codificacao_instrucoes_mips]]
- [[condicionais_assembly]]
- [[lacos_repeticao_assembly]]
- [[syscalls_mips]]
