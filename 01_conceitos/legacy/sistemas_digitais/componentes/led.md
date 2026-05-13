---
date: 25-02-2026
tags:
  - tipo/conceito
  - area/sistemas_digitais
  - conceito/componentes
  - contexto/ISD
disciplina: ISD
---
# LED

### Definição
**LED** (Light Emitting Diode) e um diodo semicondutor (PN) que emite luz quando sujeito a energia elétrica. O processo chama-se **eletroluminescencia**.

### Contexto
Componente fundamental em sistemas digitais para indicação visual de estados lógicos.

### Explicação
A cor da luz e determinada pelo **material semicondutor**, não pela cor da capsula plastica.

### Funcionamento

#### Identificação dos terminais
- **Anodo (+)**: perna mais longa, eletrodo maior no interior
- **Catodo (-)**: perna mais curta, corte na capsula

```
Simbolo:
  ──►|──
  (+)   (-)
 Anodo  Catodo
```

#### Tensao por cor

| Cor | Tensao Vf (tipica) |
|-----|-------------------|
| Vermelho | 1.8 - 2.0V |
| Amarelo/Verde | 2.0 - 2.2V |
| Azul/Branco | 3.0 - 3.6V |

#### Calculo da [[resistencia]] limitadora

$$R = \frac{V_s - V_f}{I_f}$$

Onde:
- $V_s$ = tensao da fonte (ex: 5V)
- $V_f$ = tensao do LED
- $I_f$ = corrente (tipico 20mA = 0.020A)

> [!example]- Exemplo: LED vermelho com 5V
> $$R = \frac{5 - 2}{0.020} = 150\Omega$$
> Usar 150Ω ou 180Ω (valor comercial)

### Propriedades

- Consumo reduzido de energia
- Vida longa (se bem dimensionado)
- Polaridade importa (ligacao incorreta pode danificar)

### Relacoes
- [[resistencia]]
- [[circuitos_ttl]]
