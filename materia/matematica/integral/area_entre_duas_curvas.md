---
date: 25-02-2026
tags:
  - tipo/conceito
  - contexto/AM1
  - area/matematica
  - conceito/integral
disciplina: AM1
---
# Area entre Duas Curvas

### Definição
Area da região delimitada pelos gráficos de $f(x)$ e $g(x)$ entre os pontos de interseção.

### Contexto
Caso particular de [[areas_com_integrais]].

### Explicação
A area entre duas curvas e o [[integral]] da diferença entre a [[funcao|função]] "de cima" e a "de baixo". E preciso primeiro determinar qual esta por cima testando um ponto.

### Funcionamento

#### Formula
$$A = \int_a^b |f(x) - g(x)| \, dx$$

Ou, sabendo qual esta por cima:
$$A = \int_a^b [\text{superior} - \text{inferior}] \, dx$$

#### Método
1. **Encontrar interseções:** resolver $f(x) = g(x)$ para obter $a$ e $b$
2. **Determinar qual esta por cima:** testar um ponto entre $a$ e $b$
3. **Calcular:** $\int_a^b [\text{cima} - \text{baixo}] \, dx$

### Exemplos

#### Exemplo 1: $y = x^2$ e $y = 2x$

> [!example]- Resolucao
> **Passo 1: Intersecoes**
> $$x^2 = 2x \Rightarrow x(x - 2) = 0 \Rightarrow x = 0 \text{ ou } x = 2$$
> 
> **Passo 2: Qual esta por cima?**
> Testar $x = 1$: $f(1) = 1$, $g(1) = 2$
> A reta $y = 2x$ esta por cima.
> 
> **Passo 3: Calcular**
> $$A = \int_0^2 (2x - x^2) \, dx = \left[x^2 - \frac{x^3}{3}\right]_0^2 = \frac{4}{3}$$

#### Exemplo 2: $y = 4 - x^2$ e $y = x + 2$

> [!example]- Resolucao
> **Passo 1: Intersecoes**
> $$4 - x^2 = x + 2 \Rightarrow x^2 + x - 2 = 0 \Rightarrow x = -2 \text{ ou } x = 1$$
> 
> **Passo 2: Qual esta por cima?**
> Testar $x = 0$: parabola = 4, reta = 2
> A parabola $y = 4 - x^2$ esta por cima.
> 
> **Passo 3: Calcular**
> $$A = \int_{-2}^{1} (2 - x - x^2) \, dx = \frac{9}{2}$$

### Relacoes
- [[areas_com_integrais]]
- [[integral]]
- [[funcao]]
