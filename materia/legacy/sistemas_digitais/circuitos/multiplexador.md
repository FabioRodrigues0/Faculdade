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

### Definição
**MUX** (Multiplexador) e um circuito combinatório que seleciona **uma de N entradas** e direciona para uma unica saída, baseado em sinais de controlo (seleção).

### Contexto
Usado para seleção de dados, implementação de funções logicas, e transmissão de sinais.

### Funcionamento

#### Formula
$$n = 2^k$$

Onde:
- $n$ = numero de entradas
- $k$ = numero de bits de seleção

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

#### MUX como gerador de funções
Um MUX pode implementar **qualquer função booleana**:
1. Variáveis → linhas de seleção
2. Valores da função (0/1) → entradas de dados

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
- [[materia/legacy/sistemas_digitais/circuitos/mapa_karnaugh]]
