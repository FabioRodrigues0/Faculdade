---
date: 26-02-2026
tags:
  - tipo/conceito
  - area/arquitetura
  - conceito/mips
  - contexto/ACOMP
disciplina: ACOMP
---
# Ponto Flutuante em MIPS

### Definição
O [[mips]] suporta operações com números de ponto flutuante através do **Coprocessador 1** (CP1), que possui registos e instruções dedicadas.

### Contexto
Necessário para operações com números decimais em Assembly MIPS.

### Funcionamento

#### Tipos de Dados

| Tipo | Tamanho | Registos |
|------|---------|----------|
| **float** | 32 bits | 1 registo ($f0-$f31) |
| **double** | 64 bits | 2 registos consecutivos (par) |

#### Registos do Coprocessador 1

| Registos | Uso |
|----------|-----|
| `$f0-$f3` | Valores de retorno |
| `$f12-$f15` | Argumentos / impressao |
| `$f20-$f31` | Persistentes (callee-saved) |

#### Syscalls

| Acao | Codigo `$v0` | Registo |
|------|--------------|---------|
| Print float | 2 | `$f12` |
| Print double | 3 | `$f12` |
| Read float | 6 | Resultado em `$f0` |
| Read double | 7 | Resultado em `$f0` |

#### Instrucoes

```mips
lwc1 $f0, variavel     # Load float
mov.s $f12, $f0        # Move float
add.s $f2, $f0, $f1    # Adicao float
mul.d $f4, $f2, $f0    # Multiplicacao double
```

### Propriedades

> [!warning] Registo de Impressao
> Para imprimir floats/doubles, o valor DEVE estar em `$f12`.

### Exemplos

```mips
.data
PI: .float 3.14159

.text
    li    $v0, 6         # Ler float
    syscall              # Resultado em $f0
    
    lwc1  $f2, PI        # Carregar PI
    mul.s $f12, $f0, $f2 # $f12 = input * PI
    
    li    $v0, 2         # Imprimir float
    syscall
```

### Relacoes
- [[mips]]
- [[registos_mips]]
- [[syscalls_mips]]
- [[instrucoes_mips]]
