---
date: 18-02-2026
tags:
  - tipo/conceito
  - contexto/AM1
  - area/matematica
  - conceito/derivada
disciplina: AM1
---
# Derivada

### Definição
A derivada de $f$ no ponto $a$ é o [[limites|limite]]:
$$f'(a) = \lim_{h \to 0} \frac{f(a+h) - f(a)}{h}$$

Representa a **taxa de variação instantânea** (declive da [[reta_tangente|reta tangente]]).

### Contexto
(Em que disciplina ou área surge)

### Explicação / Intuição
(Explicação em linguagem própria)

### Estrutura / Funcionamento

#### Derivadas Básicas

| Função | Derivada |
| ------ | -------- |
| $k$ (constante) | $0$ |
| $x^n$ | $n \cdot x^{n-1}$ |
| $e^x$ | $e^x$ |
| $\ln(x)$ | $\frac{1}{x}$ |
| $\sin(x)$ | $\cos(x)$ |
| $\cos(x)$ | $-\sin(x)$ |

#### Regras de Derivação

##### Regra do Produto
$$(f \cdot g)' = f' \cdot g + f \cdot g'$$

##### Regra do Quociente
$$\left(\frac{f}{g}\right)' = \frac{f' \cdot g - f \cdot g'}{g^2}$$

##### [[regra_da_cadeia|Regra da Cadeia]]
$$[f(g(x))]' = f'(g(x)) \cdot g'(x)$$

> [!warning] Derivadas Compostas — Não esquecer!
> - $[\ln(f(x))]' = \frac{f'(x)}{f(x)}$ ← **NÃO é** $\frac{1}{f(x)}$
> - $[e^{f(x)}]' = e^{f(x)} \cdot f'(x)$
> - $[\sqrt{f(x)}]' = \frac{f'(x)}{2\sqrt{f(x)}}$

### Propriedades / Características
(Lista estruturada)

### Exemplos / Casos de Uso

#### Aplicações
- **[[reta_tangente|Reta tangente]]:** $y - f(a) = f'(a)(x - a)$
- **Extremos:** $f'(x) = 0$ → pontos críticos → $f''(x)$ para classificar
- **[[ponto_inflexao|Pontos de inflexão]]:** $f''(x) = 0$

### Relações
- [[integral|Integral]]
- [[reta_tangente|Reta Tangente]]
- [[ponto_inflexao|Ponto de Inflexão]]
- [[limites|Limites]]
- [[continuidade|Continuidade]]
- [[maximo|Máximo]]
- [[minimo|Mínimo]]
- [[monotonia|Monotonia]]
- [[concavidade|Concavidade]]
- [[regra_da_cadeia|Regra da Cadeia]]
