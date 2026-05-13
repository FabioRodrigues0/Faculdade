---
date: 25-02-2026
tags:
  - tipo/conceito
  - area/sistemas_digitais
  - conceito/circuitos
  - contexto/ISD
disciplina: ISD
---
# Demultiplexador

### Definição
**DEMUX** (Demultiplexador) e um circuito combinatório que direciona **uma entrada para uma de N saídas**, baseado em sinais de controlo. E o inverso do [[multiplexador]].

### Contexto
Usado para distribuição de dados e decodificação de endereços.

### Funcionamento

#### Formula
$$n = 2^k$$

Onde:
- $n$ = numero de saídas
- $k$ = numero de bits de seleção

#### Diagrama DEMUX 1:4

```
         ┌──► Y0
         ├──► Y1
IN ──► DEMUX ──► Y2
       1:4  └──► Y3
            ↑
          S1 S0
```

#### Tabela verdade DEMUX 1:4

| S1 | S0 | Saida ativa |
|----|----|-------------|
| 0 | 0 | Y0 = IN |
| 0 | 1 | Y1 = IN |
| 1 | 0 | Y2 = IN |
| 1 | 1 | Y3 = IN |

> [!important] Apenas **uma saída ativa** de cada vez
> As restantes saidas = 0

### Propriedades

#### MUX vs DEMUX

| | MUX | DEMUX |
|-|-----|-------|
| Funcao | n → 1 | 1 → n |
| Uso | Selecao | Distribuicao |

### Exemplos

> [!example]- CIs TTL para DEMUX
> - **74LS138**: DEMUX 1:8 (decodificador 3-para-8)
> - **74LS139**: 2x DEMUX 1:4 (decodificador 2-para-4)

### Relacoes
- [[multiplexador]]
- [[circuitos_ttl]]
