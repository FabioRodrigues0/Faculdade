---
tags:
  - tipo/teste
  - contexto/AM2
disciplina: AM2
correcao: "[[correcao_teste_1]]"
resolucao: "[[Caderno sem título.pdf]]"
---
# Teste 1 — Análise Matemática II

> [!info] Informação
> **Disciplina:** Análise Matemática II
> **Data:** 2026-03-29
> **Conteúdo:** Tipologia de funções, domínio de funções multivariadas (R² e R³), limites e continuidade, teste dos dois caminhos, limites iterados, derivadas parciais
> **Tipo:** Simulação de Teste (~20 valores)

> [!todo] Progresso — Questões por rever
> - [x] **1.** Classificação de funções — *1 valor* ⚠️ erros nas dimensões
> - [x] **2.** Domínio em R² (3 funções) — *4 valores* ⚠️ erros em a) e c)
> - [ ] **3.** Domínio em R³ — *2 valores*
> - [x] **4.** Limite por substituição + continuidade — *1.5 valores* ⚠️ faltou continuidade
> - [x] **5.** Estudo por caminhos (famílias de retas e parábolas) — *2.5 valores* ⚠️ erro nas retas → conclusão errada
> - [x] **6.** Limites iterados — *2 valores* ✗ abordagem completamente errada
> - [ ] **7.** Continuidade de função por ramos — *2.5 valores*
> - [ ] **8.** Derivadas parciais — *1.5 valores*
> - [ ] **9.** Derivadas parciais (ln, cos) — *2.5 valores*
> - [ ] **10.** Motor de Física — *2.5 valores*

---

**1.** (1 valor) Classifique cada uma das seguintes funções, indicando se é uma **função escalar** ou **função vetorial**, e escreva o seu tipo no formato $f : \mathbb{R}^n \to \mathbb{R}^m$.

a) $f(x, y) = x^2 + 3y - 1$

b) $\vec{f}(t) = (t^3,\; e^t,\; \cos t)$

c) $f(x, y) = \dfrac{x - y}{x + y + 1}$

---

**2.** (4 valores) Determine e esboce o domínio das seguintes funções:

a) $f(x, y) = \sqrt{4 - x^2 - y^2}$

b) $f(x, y) = \dfrac{x + y}{x^2 - y}$

c) $f(x, y) = \ln(x - y^2)$

---

**3.** (2 valores) Seja a função $f : \mathbb{R}^3 \to \mathbb{R}$ definida por:

$$f(x, y, z) = \frac{1}{\sqrt{9 - x^2 - y^2 - z^2}}$$

Determine e descreva o domínio de $f$. Represente geometricamente a região obtida.

---

**4.** (1.5 valores) Calcule o limite seguinte e discuta a continuidade da função nesse ponto:

$$\lim_{(x,y)\to(1,\,2)} \frac{3x^2 y}{x + y}$$

---

**5.** (2.5 valores) Considere a função:

$$f(x, y) = \frac{x^2 - y^2}{x^2 + y^2}, \quad (x, y) \neq (0, 0)$$

Estude o comportamento da função ao longo de diferentes caminhos quando $(x, y) \to (0, 0)$. Com base na nota teórica, construa:

- Uma família de retas que passem pela origem
- Uma família de parábolas que passem pela origem

Conclua sobre a existência do limite.

---

**6.** (2 valores) Calcule os limites iterados da função

$$f(x, y) = \frac{x^2 - y}{x^2 + y}$$

quando $(x, y) \to (0, 0)$:

a) $\displaystyle\lim_{x \to 0}\left[\lim_{y \to 0} f(x, y)\right]$

b) $\displaystyle\lim_{y \to 0}\left[\lim_{x \to 0} f(x, y)\right]$

Compare os resultados e conclua sobre a existência do limite duplo.

---

**7.** (2.5 valores) Verifique se a função abaixo é contínua em $(0, 0)$:

$$f(x, y) = \begin{cases} \dfrac{2xy}{x^2 + y^2}, & (x, y) \neq (0, 0) \\[6pt] 0, & (x, y) = (0, 0) \end{cases}$$

---

**8.** (1.5 valores) Seja a função $f(x, y) = x^3 y - 2xy^2 + 5x$. Calcule $\dfrac{\partial f}{\partial x}$ e $\dfrac{\partial f}{\partial y}$.

---

**9.** (2.5 valores) Dada a função $f(x, y) = x^2 \ln(y) + y\cos(x)$, calcule $\dfrac{\partial f}{\partial x}$ e $\dfrac{\partial f}{\partial y}$.

---

**10.** (2.5 valores) **[Motor de Física]** Num motor de simulação física, a intensidade de interação entre duas partículas é modelada pela função:

$$f(x, y) = \frac{x^2 y}{x^4 + y^2}, \quad (x, y) \neq (0, 0)$$

onde $x$ e $y$ representam, respetivamente, a velocidade e a massa relativa das partículas.

a) Determine o domínio de $f$.

b) Estude o comportamento de $f$ ao longo da família de retas $y = mx$ e ao longo da família de parábolas $y = mx^2$ quando $(x,y) \to (0,0)$.

c) Conclua sobre a existência do limite em $(0, 0)$.
