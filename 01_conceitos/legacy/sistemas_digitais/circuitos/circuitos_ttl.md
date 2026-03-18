---
date: 25-02-2026
tags:
  - tipo/conceito
  - area/sistemas_digitais
  - conceito/circuitos
  - contexto/ISD
disciplina: ISD
---
# Circuitos TTL

### Definição
**TTL** (Transistor-Transistor Logic) e uma família de circuitos integrados digitais que usa transistores bipolares. A serie **74LS** (Low-power Schottky) e a mais usada em laboratório.

### Contexto
Família padrão para circuitos digitais em laboratório. Alimentação: **VCC = 5V**.

### Funcionamento

#### Níveis lógicos TTL

| Parametro | Valor |
|-----------|-------|
| LOW (entrada) | 0V - 0.8V |
| HIGH (entrada) | 2.0V - 5V |
| LOW (saida) | max 0.4V |
| HIGH (saida) | min 2.7V |

#### CIs comuns - Portas logicas

| CI | Funcao | Conteudo |
|----|--------|----------|
| 74LS00 | NAND | 4x NAND 2 entradas |
| 74LS02 | NOR | 4x NOR 2 entradas |
| 74LS04 | NOT | 6x inversores |
| 74LS08 | AND | 4x AND 2 entradas |
| 74LS32 | OR | 4x OR 2 entradas |
| 74LS86 | XOR | 4x XOR 2 entradas |

#### CIs comuns - MUX/DEMUX

| CI | Funcao |
|----|--------|
| 74LS151 | [[multiplexador|MUX]] 8:1 |
| 74LS153 | 2x MUX 4:1 |
| 74LS138 | [[demultiplexador|DEMUX]] 1:8 |
| 74LS139 | 2x DEMUX 1:4 |

#### CIs comuns - Flip-Flops

| CI | Funcao |
|----|--------|
| 74LS74 | 2x [[flip_flop|FF-D]] |
| 74LS76 | 2x FF-JK |

#### Pinout tipico (DIP-14)

```
	   ┌──U──┐
 Pin 1   │     │ Pin 14 (VCC = +5V)
 Pin 2   │     │ Pin 13
 Pin 3   │     │ Pin 12
 Pin 4   │     │ Pin 11
 Pin 5   │     │ Pin 10
 Pin 6   │     │ Pin 9
 Pin 7   │     │ Pin 8
(GND)    └─────┘
```

> [!important] Regra padrao
> Pino 7 = GND, Pino 14 = VCC (+5V)

### Propriedades

#### Familias TTL

| Familia | Prefixo | Caracteristica |
|---------|---------|----------------|
| Standard | 74xx | Original |
| **Low-power Schottky** | **74LSxx** | **Mais usada** |
| FAST | 74Fxx | Muito rapida |

#### Ligacao de [[led]] a TTL

```
Saida TTL ── R(330Ω) ── LED ── GND
```

### Relacoes
- [[led]]
- [[resistencia]]
- [[multiplexador]]
- [[demultiplexador]]
- [[flip_flop]]
