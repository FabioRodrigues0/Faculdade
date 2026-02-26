---
date: 26-02-2026
tags:
  - tipo/conceito
  - area/arquitetura
  - conceito/mips
  - contexto/ACOMP
disciplina: ACOMP
---
# Registos MIPS

### Definicao
A arquitetura [[mips]] possui 32 registos de 32 bits para uso geral, cada um com um numero (`$0` a `$31`) e um nome simbolico que indica a sua convencao de uso.

### Contexto
Conhecer os registos e suas convencoes e essencial para programar em Assembly MIPS.

### Funcionamento

#### Tabela de Registos

| Nome | Numero | Utilizacao | Preservado |
|------|--------|------------|------------|
| `$zero` | `$0` | Constante 0 (sempre) | - |
| `$at` | `$1` | Reservado ao assembler | Nao |
| `$v0-$v1` | `$2-$3` | Valores de retorno de funcoes | Nao |
| `$a0-$a3` | `$4-$7` | Argumentos 1, 2, 3 e 4 de funcoes | Nao |
| `$t0-$t7` | `$8-$15` | Temporarios (caller-saved) | Nao |
| `$s0-$s7` | `$16-$23` | Persistentes (callee-saved) | Sim |
| `$t8-$t9` | `$24-$25` | Temporarios adicionais | Nao |
| `$k0-$k1` | `$26-$27` | Reservados ao kernel do S.O. | - |
| `$gp` | `$28` | Ponteiro para dados globais | Sim |
| `$sp` | `$29` | Ponteiro da stack | Sim |
| `$fp` | `$30` | Ponteiro da frame | Sim |
| `$ra` | `$31` | Endereco de retorno | Sim |

#### Registos Especiais de Multiplicacao/Divisao

| Registo | Uso |
|---------|-----|
| `hi` | Parte alta do resultado / resto da divisao |
| `lo` | Parte baixa do resultado / quociente |

Acesso via `mfhi` e `mflo` (move from hi/lo).

### Propriedades

> [!important] Convencao Caller/Callee
> - **`$t0-$t9`** (temporarios): A funcao chamada pode modificar livremente
> - **`$s0-$s7`** (persistentes): A funcao chamada deve preservar (guardar na stack e restaurar)

### Exemplos

```mips
# Funcao que usa $s0 (deve preservar)
funcao:
    addi $sp, $sp, -4    # reservar espaco na stack
    sw   $s0, 0($sp)     # guardar $s0
    # ... usar $s0 livremente ...
    lw   $s0, 0($sp)     # restaurar $s0
    addi $sp, $sp, 4     # libertar espaco
    jr   $ra
```

### Relacoes
- [[mips]]
- [[funcoes_mips]]
- [[memoria_mips]]
- [[ponto_flutuante_mips]]
