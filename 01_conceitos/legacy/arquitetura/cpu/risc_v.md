---
date: 26-02-2026
tags:
  - tipo/conceito
  - area/arquitetura
  - conceito/cpu
  - contexto/ACOMP
disciplina: ACOMP
---
# RISC-V

### Definição
RISC-V (pronuncia-se "risk five") e uma [[isa|arquitetura de conjunto de instrucoes]] RISC moderna, **open-source** e **modular**, criada em 2010 na Universidade de Berkeley.

### Contexto
Alternativa moderna ao [[mips]], ganhando adoção em IoT, embedded, e educação.

### Funcionamento

#### Características

| Aspecto      | Descrição                      |
| ------------ | ------------------------------ |
| Tipo         | RISC                           |
| Licenca      | Open-source (sem royalties)    |
| Modularidade | ISA base + extensoes opcionais |
| Tamanhos     | 32, 64 ou 128 bits             |

#### Modularidade

| Base        | Extensão | Descricao              |
| ----------- | -------- | ---------------------- |
| RV32I/RV64I | -        | Base (inteiros)        |
| -           | M        | Multiplicacao/divisao  |
| -           | F        | Float 32-bit           |
| -           | D        | Double 64-bit          |
| -           | C        | Instrucoes comprimidas |

Exemplo: **RV64IMFD** = 64 bits + Mult + Float + Double

#### Registos

| Registo | ABI Name | Descricao |
|---------|----------|-----------|
| x0 | zero | Sempre zero |
| x1 | ra | Return address |
| x2 | sp | Stack pointer |
| x10-x17 | a0-a7 | Argumentos |
| x18-x27 | s2-s11 | Saved registers |

### Propriedades

#### Vantagens sobre MIPS

- Open-source (sem custos de licenciamento)
- Branches comparativos diretos (`blt x10, x11, label`)
- Modularidade e extensibilidade
- Ecossistema em crescimento

> [!info] MIPS -> RISC-V
> A propria MIPS Technologies anunciou transicao para RISC-V.

### Exemplos

**Branch condicional:**
```assembly
# RISC-V: uma instrucao
blt x10, x11, label

# MIPS: duas instrucoes
slt $t0, $s0, $s1
bne $t0, $zero, label
```

### Relacoes
- [[mips]]
- [[mips_vs_riscv]]
- [[isa]]
- [[codificacao_instrucoes_mips]]
