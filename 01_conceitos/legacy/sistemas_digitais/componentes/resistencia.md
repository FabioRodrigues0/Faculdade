---
date: 25-02-2026
tags:
  - tipo/conceito
  - area/sistemas_digitais
  - conceito/componentes
  - contexto/ISD
disciplina: ISD
---
# Resistência

### Definição
Componente eletrônico passivo que limita o fluxo de corrente elétrica. A energia e dissipada como calor.

### Contexto
Usado em sistemas digitais para limitar corrente em [[led|LEDs]], criar pull-up/pull-down, e divisores de tensão.

### Funcionamento

#### Código de cores (4 faixas)

| Faixa | Significado |
|-------|-------------|
| 1a | 1o digito |
| 2a | 2o digito |
| 3a | Multiplicador |
| 4a | Tolerancia |

#### Tabela de cores

| Cor | Valor | Multiplicador | Tolerancia |
|-----|-------|---------------|------------|
| Preto | 0 | x1 | - |
| Castanho | 1 | x10 | ±1% |
| Vermelho | 2 | x100 | ±2% |
| Laranja | 3 | x1k | - |
| Amarelo | 4 | x10k | - |
| Verde | 5 | x100k | - |
| Azul | 6 | x1M | - |
| Violeta | 7 | - | - |
| Cinzento | 8 | - | - |
| Branco | 9 | - | - |
| Ouro | - | x0.1 | ±5% |
| Prata | - | x0.01 | ±10% |

> [!example]- Exemplo: Amarelo-Violeta-Laranja-Prata
> - 4, 7, x1000, ±10%
> - Valor: **47kΩ ±10%**

#### Resistencias SMD
- **122** → 12 x 10² = 1.2kΩ
- **1R6** → 1.6Ω (R indica virgula)
- **R22** → 0.22Ω

### Propriedades

#### Tipos
- **Carvão**: mais comum, barato
- **Filme metálico**: mais preciso
- **Bobinado**: para altas potencias

### Relações
- [[led]]
- [[circuitos_ttl]]
