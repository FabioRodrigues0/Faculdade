---
date: 25-02-2026
tags:
  - tipo/conceito
  - area/sistemas_digitais
  - conceito/circuitos
  - contexto/ISD
disciplina: ISD
---
# Flip-Flop

### Definição
Circuito sequencial bistavel que armazena **1 bit** de informação. Muda de estado nas transições do sinal de clock (edge-triggered).

### Contexto
Elemento básico de memoria em sistemas digitais. Usado em registos, contadores, e maquinas de estado.

### Funcionamento

#### Flip-Flop D

Armazena o valor de D na transição do clock.

![[flip_flop_d|200]]

| CLK | D | Q | Q̄ |
|-----|---|---|---|
| ↑ | 0 | 0 | 1 |
| ↑ | 1 | 1 | 0 |

> [!info] Q = D na transicao de subida do clock

#### Flip-Flop JK

Mais versátil que o FF-D. Tem modo toggle.

![[flip_flop_jk|200]]

| J | K | Q (proximo) |
|---|---|-------------|
| 0 | 0 | Q (mantem) |
| 0 | 1 | 0 (reset) |
| 1 | 0 | 1 (set) |
| 1 | 1 | Q̄ (toggle) |

#### Sinais de controlo

| Sinal | Funcao |
|-------|--------|
| **PRE/SET** | Forca Q = 1 (assincrono) |
| **CLR/RST** | Forca Q = 0 (assincrono) |
| **CLK** | Sinal de relogio |

### Propriedades

#### Latch vs Flip-Flop

| | Latch | Flip-Flop |
|-|-------|-----------|
| Sensivel a | Nivel (level) | Transicao (edge) |
| Controlo | Enable | Clock |

#### CIs TTL

| CI | Conteudo |
|----|----------|
| 74LS74 | 2x FF-D com PRE e CLR |
| 74LS76 | 2x FF-JK |

### Relacoes
- [[circuitos_ttl]]
- [[maquina_moore]]
- [[maquina_mealy]]
