---
date: 26-02-2026
tags:
  - tipo/conceito
  - area/arquitetura
  - conceito/mips
  - contexto/ACOMP
disciplina: ACOMP
---
# Operações de Shift

### Definição
Operações de deslocamento de bits em [[mips]], usadas para manipulação binaria e como alternativa eficiente a multiplicação/divisão por potencias de 2.

### Contexto
Operações fundamentais para manipulação de bits e otimização de código.

### Funcionamento

#### Tipos de Shift

| Instrucao | Sintaxe | Efeito |
|-----------|---------|--------|
| `sll` | `sll $d, $t, n` | Shift left logical (multiplica por $2^n$) |
| `srl` | `srl $d, $t, n` | Shift right logical (divide por $2^n$, unsigned) |
| `sra` | `sra $d, $t, n` | Shift right arithmetic (preserva sinal) |

#### Shift Left (sll)

```
Antes:   0000 0110  (6)
sll 1:   0000 1100  (12)   # 6 * 2
sll 2:   0001 1000  (24)   # 6 * 4
sll 3:   0011 0000  (48)   # 6 * 8
```

#### srl vs sra

| Tipo | Preenchimento | Uso |
|------|---------------|-----|
| `srl` | Zeros | Numeros sem sinal |
| `sra` | Bit de sinal | Numeros com sinal |

### Propriedades

> [!tip] Eficiencia
> Shifts sao muito mais rapidos que multiplicacao/divisao. Sempre que possivel, use shifts para potencias de 2.

| Multiplicador | Shift |
|---------------|-------|
| 2 | `sll $t, $t, 1` |
| 4 | `sll $t, $t, 2` |
| 8 | `sll $t, $t, 3` |
| $2^n$ | `sll $t, $t, n` |

### Exemplos

```mips
# Multiplicar por 10 (8 + 2)
sll  $t1, $t0, 3     # $t1 = $t0 * 8
sll  $t2, $t0, 1     # $t2 = $t0 * 2
add  $t0, $t1, $t2   # $t0 = $t0 * 10

# Endereco em array de words
# endereco = base + (indice * 4)
sll  $t1, $t0, 2     # indice * 4
add  $t2, $s0, $t1   # base + offset
lw   $t3, 0($t2)
```

### Relacoes
- [[multiplicacao_divisao_mips]]
- [[instrucoes_mips]]
- [[mips]]
