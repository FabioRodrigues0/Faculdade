---
tags:
  - tipo/teste
  - contexto/AM2
disciplina: AM2
correcao: "[[correcao_teste_2]]"
resolucao: "[[Teste2.pdf]]"
---
# Teste 2 — Análise Matemática II

> [!info] Informação
> **Disciplina:** Análise Matemática II
> **Data:** 2026-03-31
> **Conteúdo:** Tipologia de funções, domínio em R² e R³, limites e continuidade, estudo por caminhos, limites iterados, continuidade de função por ramos, derivadas parciais
> **Tipo:** Simulação de Teste (~20 valores)

> [!todo] Progresso — Questões por rever
> - [x] **1.** Classificação de funções — *1 valor* ✓
> - [x] **2.** Domínio em R² (3 funções) — *4 valores* ⚠️ faltam esboços nas 3 alíneas; c) incompleto no Df
> - [x] **3.** Domínio em R³ — *2 valores* ⚠️ raio marcado errado no esboço (4 em vez de 2); falta descrição verbal
> - [x] **4.** Limite por substituição + continuidade — *1.5 valores* ⚠️ faltou verificar condição 3 (lim = f(ponto))
> - [x] **5.** Estudo por caminhos — *2.5 valores* ⚠️ erro sistemático de fatorização no denominador (ambas as famílias)
> - [x] **6.** Limites iterados — *2 valores* ✗ abordagem errada (mesmo erro do teste 1)
> - [x] **7.** Continuidade de função por ramos — *2.5 valores* ✗ erro de fatorização nas parábolas → conclusão errada
> - [ ] **8.** Derivadas parciais — *1.5 valores*
> - [ ] **9.** Derivadas parciais (exp, sin) — *2.5 valores*
> - [ ] **10.** Sistema de Recomendação — *2.5 valores*

---

**1.** (1 valor) Classifique cada uma das seguintes funções, indicando se é uma **função escalar** ou **função vetorial**, e escreva o seu tipo no formato $f : \mathbb{R}^n \to \mathbb{R}^m$.

a) $f(x, y) = x^2 - 3xy + y^3$

b) $\vec{f}(t) = (\cos t,\; \sin t,\; t^2)$

c) $f(x, y, z) = x + y - z$

---

**2.** (4 valores) Determine e esboce o domínio das seguintes funções:

a) $f(x, y) = \dfrac{\sqrt{y - x^2}}{x + y - 1}$

b) $f(x, y) = \ln(x^2 + y^2 - 9)$

c) $f(x, y) = \dfrac{\sqrt{x + 2y}}{x - y}$

---

**3.** (2 valores) Seja a função $f : \mathbb{R}^3 \to \mathbb{R}$ definida por:

$$f(x, y, z) = \ln(4 - x^2 - y^2 - z^2)$$

Determine e descreva o domínio de $f$. Represente geometricamente a região obtida.

---

**4.** (1.5 valores) Calcule o limite seguinte e discuta a continuidade da função nesse ponto:

$$\lim_{(x,y)\to(2,\,-1)} \frac{x^2 - 3y}{x + y + 1}$$

---

**5.** (2.5 valores) Considere a função:

$$f(x, y) = \frac{x^2 y^2}{x^2 + y^2}, \quad (x, y) \neq (0, 0)$$

Estude o comportamento da função ao longo de diferentes caminhos quando $(x, y) \to (0, 0)$. Com base na nota teórica, construa:

- Uma família de retas que passem pela origem
- Uma família de parábolas que passem pela origem

Conclua sobre a existência do limite.

---

**6.** (2 valores) Calcule os limites iterados da função

$$f(x, y) = \frac{xy}{x^2 + y^2}, \quad (x, y) \neq (0, 0)$$

quando $(x, y) \to (0, 0)$:

a) $\displaystyle\lim_{x \to 0}\left[\lim_{y \to 0} f(x, y)\right]$

b) $\displaystyle\lim_{y \to 0}\left[\lim_{x \to 0} f(x, y)\right]$

Compare os resultados e conclua sobre a existência do limite duplo.

---

**7.** (2.5 valores) Verifique se a função abaixo é contínua em $(0, 0)$:

$$f(x, y) = \begin{cases} \dfrac{4x^2 y}{x^2 + y^2}, & (x, y) \neq (0, 0) \\[6pt] 0, & (x, y) = (0, 0) \end{cases}$$

---

**8.** (1.5 valores) Seja a função $f(x, y) = 2x^3 y - xy^2 + 3y$. Calcule $\dfrac{\partial f}{\partial x}$ e $\dfrac{\partial f}{\partial y}$.

---

**9.** (2.5 valores) Dada a função $f(x, y) = e^{x + 2y} + y \sin(x)$, calcule $\dfrac{\partial f}{\partial x}$ e $\dfrac{\partial f}{\partial y}$.

---

**10.** (2.5 valores) **[Sistema de Recomendação]** Num sistema de filtragem de conteúdo, a taxa de afinidade entre dois perfis de utilizador é modelada pela função:

$$f(x, y) = \frac{y^2}{x^2 + y^4}, \quad (x, y) \neq (0, 0)$$

onde $x$ representa a diferença de interesses e $y$ o número de interações em comum.

a) Determine o domínio de $f$.

b) Estude o comportamento de $f$ ao longo da família de retas $y = mx$ e ao longo da família de parábolas $y = mx^2$ quando $(x, y) \to (0, 0)$.

c) Conclua sobre a existência do limite em $(0, 0)$.
