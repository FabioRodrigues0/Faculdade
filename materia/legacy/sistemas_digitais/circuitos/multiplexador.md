---
date: 25-02-2026
tags:
  - tipo/conceito
  - area/sistemas_digitais
  - conceito/circuitos
  - contexto/ISD
disciplina: ISD
---
# Multiplexador

### Definicao
**MUX** (Multiplexador) e um circuito combinatorio que seleciona **uma de N entradas** e direciona para uma unica saida, baseado em sinais de controlo (selecao).

### Contexto
Usado para selecao de dados, implementacao de funcoes logicas, e transmissao de sinais.

### Funcionamento

#### Formula
$$n = 2^k$$

Onde:
- $n$ = numero de entradas
- $k$ = numero de bits de selecao

#### Tipos de MUX

| Tipo | Entradas | Bits Selecao |
|------|----------|--------------|
| MUX 2:1 | 2 | 1 |
| MUX 4:1 | 4 | 2 |
| MUX 8:1 | 8 | 3 |
| MUX 16:1 | 16 | 4 |

#### Diagrama MUX 4:1

```
I0 ──┐
I1 ──┤ MUX ──► Y
I2 ──┤  4:1
I3 ──┘
     ↑
   S1 S0
```

#### Tabela verdade MUX 4:1

| S1 | S0 | Y |
|----|----|---|
| 0 | 0 | I0 |
| 0 | 1 | I1 |
| 1 | 0 | I2 |
| 1 | 1 | I3 |

#### Expressao booleana
$$Y = \bar{S_1}\bar{S_0}I_0 + \bar{S_1}S_0I_1 + S_1\bar{S_0}I_2 + S_1S_0I_3$$

### Propriedades

#### MUX como gerador de funcoes
Um MUX pode implementar **qualquer funcao booleana**:
1. Variaveis → linhas de selecao
2. Valores da funcao (0/1) → entradas de dados

#### ENABLE (EN)
- EN = 1 → circuito ativo
- EN = 0 → saida = 0

### Exemplos

> [!example]- CIs TTL para MUX
> - **74LS151**: MUX 8:1
> - **74LS153**: 2x MUX 4:1
> - **74LS157**: 4x MUX 2:1

### Relacoes
- [[demultiplexador]]
- [[circuitos_ttl]]
- [[mapa_karnaugh]]
