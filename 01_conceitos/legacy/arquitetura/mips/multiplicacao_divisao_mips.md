---
date: 26-02-2026
tags:
  - tipo/conceito
  - area/arquitetura
  - conceito/mips
  - contexto/ACOMP
disciplina: ACOMP
---
# Multiplicação e Divisão em MIPS

### Definição
Operações de multiplicação e divisão em [[mips]] que utilizam registos especiais (`hi` e `lo`) devido ao tamanho potencial dos resultados.

### Contexto
Operacoes aritmeticas fundamentais em Assembly MIPS.

### Funcionamento

#### Multiplicacao

```mips
mul $s0, $t0, $t1    # $s0 = $t0 * $t1 (32 bits)

mult $t0, $t1        # hi:lo = $t0 * $t1 (64 bits)
mflo $s0             # Parte baixa
mfhi $s1             # Parte alta
```

#### Divisao

```mips
div $t0, $t1         # lo = $t0 / $t1 (quociente)
                     # hi = $t0 % $t1 (resto)
mflo $s0             # Quociente
mfhi $s1             # Resto
```

#### Registos Especiais

| Registo | Apos `mult` | Apos `div` |
|---------|-------------|------------|
| `lo` | Parte baixa do produto | Quociente |
| `hi` | Parte alta do produto | Resto |

### Propriedades

- `mul` para resultados de 32 bits
- `mult` para resultados de 64 bits
- Divisao por zero causa comportamento indefinido

> [!tip] Multiplicacao por potencias de 2
> Use [[shift_operations|shift left]] para multiplicar por $2^n$:
> - `sll $t0, $t0, 3` equivale a `$t0 * 8`

### Exemplos

```mips
# Verificar se numero e par
li   $t1, 2
div  $t0, $t1
mfhi $t2             # $t2 = resto

beq  $t2, $zero, e_par
# impar
```

### Relacoes
- [[instrucoes_mips]]
- [[shift_operations]]
- [[condicionais_assembly]]
- [[mips]]
