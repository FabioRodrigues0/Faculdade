---
date: 25-02-2026
tags:
  - tipo/conceito
  - contexto/AM1
  - area/matematica
  - conceito/integral
disciplina: AM1
---
# Area entre Curva e Eixo

### Definição
Area da região delimitada pelo gráfico de $f(x)$, o eixo $x$, e as retas $x = a$ e $x = b$.

### Contexto
Caso particular de [[areas_com_integrais]].

### Explicação
Se a [[funcao|função]] estiver abaixo do eixo $x$, o [[integral]] da negativo. Para obter a area geométrica, usamos o valor absoluto.

### Funcionamento

#### Formula
$$A = \int_a^b |f(x)| \, dx$$

#### Método
1. **Encontrar zeros:** resolver $f(x) = 0$
2. **Determinar sinal:** testar um ponto em cada intervalo
3. **Calcular:**
   - Se $f(x) \geq 0$: usar $\int_a^b f(x) \, dx$
   - Se $f(x) < 0$: usar $-\int_a^b f(x) \, dx$

> [!warning] Atencao ao sinal!
> Se $f(x) < 0$ no intervalo, o integral da **negativo**.
> A area e sempre **positiva**, por isso usamos valor absoluto.

### Exemplos

#### Exemplo: $y = x^2 - 4$ entre $x = -2$ e $x = 2$

> [!example]- Resolucao
> **Passo 1: Zeros**
> $$x^2 - 4 = 0 \Rightarrow x = \pm 2$$
> 
> **Passo 2: Sinal**
> Testar $x = 0$: $f(0) = -4 < 0$ (abaixo do eixo)
> 
> **Passo 3: Calcular**
> $$A = -\int_{-2}^{2} (x^2 - 4) \, dx = -\left[\frac{x^3}{3} - 4x\right]_{-2}^{2} = \frac{32}{3}$$

### Relacoes
- [[areas_com_integrais]]
- [[integral]]
- [[funcao]]
