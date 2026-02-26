---
date: 26-02-2026
tags:
  - tipo/conceito
  - area/arquitetura
  - conceito/mips
  - contexto/ACOMP
disciplina: ACOMP
---
# Codificacao de Instrucoes MIPS

### Definicao
Todas as instrucoes [[mips]] tem exatamente 32 bits. A [[isa]] define tres formatos de codificacao, cada um otimizado para diferentes tipos de operacoes.

### Contexto
Compreender a codificacao e essencial para entender como o hardware interpreta as instrucoes.

### Funcionamento

#### Formato R-Type (Register)

Usado para operacoes entre [[registos_mips|registos]].

| Campo | opcode | rs | rt | rd | shamt | func |
|-------|--------|----|----|----| ------|------|
| Bits | 6 | 5 | 5 | 5 | 5 | 6 |

- **opcode**: Codigo da operacao (0 para R-type)
- **rs, rt**: Registos fonte
- **rd**: Registo destino
- **shamt**: Shift amount
- **func**: Especifica a operacao

#### Formato I-Type (Immediate)

Usado para imediatos e load/store.

| Campo | opcode | rs | rt | immediate |
|-------|--------|----|----|-----------|
| Bits | 6 | 5 | 5 | 16 |

- **immediate**: Valor de 16 bits (-32768 a 32767)

#### Formato J-Type (Jump)

Usado para saltos incondicionais.

| Campo | opcode | address |
|-------|--------|---------|
| Bits | 6 | 26 |

### Propriedades

| Formato | Uso Principal | Exemplos |
|---------|---------------|---------|
| R-type | Operacoes entre registos | `add`, `sub`, `and`, `sll` |
| I-type | Imediatos, load/store, branches | `addi`, `lw`, `beq` |
| J-type | Jumps | `j`, `jal` |

> [!note] Consistencia
> O `opcode` ocupa sempre os bits 31-26 em todos os formatos, simplificando a descodificacao.

### Exemplos

**`add $t0, $s1, $s2`** (R-type):
- opcode=0, rs=17, rt=18, rd=8, shamt=0, func=32

**`addi $t0, $s1, 100`** (I-type):
- opcode=8, rs=17, rt=8, imm=100

### Relacoes
- [[mips]]
- [[instrucoes_mips]]
- [[isa]]
- [[risc_v]]
