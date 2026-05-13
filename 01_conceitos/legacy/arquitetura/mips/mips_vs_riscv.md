---
date: 26-02-2026
tags:
  - tipo/conceito
  - area/arquitetura
  - conceito/mips
  - contexto/ACOMP
disciplina: ACOMP
---
# MIPS vs RISC-V

### Definição
Comparação entre as arquiteturas [[mips]] e [[risc_v]], duas arquiteturas RISC com objetivos e historias diferentes.

### Contexto
Analise comparativa util para compreender a evolucao das arquiteturas RISC.

### Funcionamento

#### Comparacao Geral

| Aspecto | MIPS | RISC-V |
|---------|------|--------|
| Origem | Stanford, 1981 | Berkeley, 2010 |
| Licenca | Proprietaria | Open-source |
| ISA | Fixo e monolitico | Modular (base + extensoes) |
| Modelo memoria | Estrito | Relaxado |
| Branches | Comparacao separada | Diretos |

#### Nivel Hardware

| Aspecto | MIPS | RISC-V |
|---------|------|--------|
| Campos imediatos | 16 bits | 12 bits |
| Branches | `slt` + `bne` | `blt` direto |
| Implementacoes | Proprietarias | Customizaveis |

#### Nivel Software

| Aspecto | MIPS | RISC-V |
|---------|------|--------|
| Ecossistema | Maduro, em declinio | Em expansao |
| Ferramentas | MARS, SPIM | GNU, LLVM, Spike |
| Aplicacoes | Ensino, legados | IoT, IA, pesquisa |

### Propriedades

#### Nomes de Registos

| Funcao | MIPS | RISC-V |
|--------|------|--------|
| Zero | `$zero` | `x0`/`zero` |
| Return addr | `$ra` | `x1`/`ra` |
| Stack ptr | `$sp` | `x2`/`sp` |
| Argumentos | `$a0-$a3` | `a0-a7` |

### Exemplos

**Adicao:**
```mips
# MIPS
add $s0, $s1, $s2
```
```assembly
# RISC-V
add x10, x11, x12
```

**Branch se menor:**
```mips
# MIPS (2 instrucoes)
slt  $t0, $s0, $s1
bne  $t0, $zero, label
```
```assembly
# RISC-V (1 instrucao)
blt  x10, x11, label
```

### Relacoes
- [[mips]]
- [[risc_v]]
- [[isa]]
- [[codificacao_instrucoes_mips]]
