---
tags:
  - tipo/teste
  - contexto/AM2
disciplina: AM2
correcao: "[[correcao_teste_3]]"
resolucao: "[[Test_3.pdf]]"
---

# Teste 3 — Análise Matemática II

> [!info] Informação
> **Disciplina:** Análise Matemática II
> **Data:** 2026-04-10
> **Conteúdo:** Tipologia de funções, domínio em R² e R³, limites e continuidade, estudo por caminhos, limites iterados, continuidade de função por ramos, derivadas parciais de 1.ª e 2.ª ordem, Teorema de Clairaut
> **Tipo:** Simulação de Teste (~20 valores)

> [!todo] Progresso — Questões por rever
> - [x] **1.** Classificação de funções — *1 valor* ✓
> - [x] **2.** Domínio em R² (3 funções) — *4 valores* ⚠️ restrições ok mas notação do Df em 1D (errado); faltou $y\neq1$ em c); faltaram esboços
> - [x] **3.** Domínio em R³ — *2 valores* ⚠️ conceito correto, "esfera" não "círculo"
> - [x] **4.** Limite por substituição + continuidade — *1.5 valores* ⚠️ limite ok, faltou verificar as 3 condições de continuidade
> - [x] **5.** Estudo por caminhos — *2.5 valores* ⚠️ retas corretas, faltou família de parábolas
> - [x] **6.** Limites iterados — *2 valores* ✗ incompleto — faltou o limite externo, valores finais e conclusão
> - [x] **7.** Continuidade de função por ramos — *2.5 valores* ✗ erro de fatorização nas parábolas + sem as 3 condições + sem conclusão
> - [ ] **8.** Derivadas parciais 1.ª ordem — *1.5 valores*
> - [ ] **9.** Derivadas parciais 2.ª ordem + Clairaut — *2.5 valores*
> - [ ] **10.** Algoritmo de Pesquisa (contexto EI) — *2.5 valores*

---

**1.** (1 valor) Classifique cada uma das seguintes funções, indicando se é uma **função escalar** ou **função vetorial**, e escreva o seu tipo no formato $f : \mathbb{R}^n \to \mathbb{R}^m$.

a) $f(x, y) = \sqrt{x^2 + y^2}$

b) $\vec{f}(x, y) = (x - y,\; x + y)$

c) $f(x, y, z) = x^2 + y^2 + z^2$

---

**2.** (4 valores) Determine e esboce o domínio das seguintes funções:

a) $f(x, y) = \arcsin(x + y)$

b) $f(x, y) = \dfrac{\ln(y - x)}{x^2 + y^2 - 4}$

c) $f(x, y) = \dfrac{1}{\sqrt{x} \cdot \ln(y)}$

---

**3.** (2 valores) Seja a função $f : \mathbb{R}^3 \to \mathbb{R}$ definida por:

$$f(x, y, z) = \sqrt{x^2 + y^2 + z^2 - 9}$$

Determine e descreva o domínio de $f$. Represente geometricamente a região obtida.

---

**4.** (1.5 valores) Calcule o limite seguinte e discuta a continuidade da função nesse ponto:

$$\lim_{(x,y)\to(0,\,3)} \frac{2xy + y^2}{x^2 + 2y}$$

---

**5.** (2.5 valores) Considere a função:

$$f(x, y) = \frac{x^2 - xy}{x^2 + y^2}, \quad (x, y) \neq (0, 0)$$

Estude o comportamento da função ao longo de diferentes caminhos quando $(x, y) \to (0, 0)$. Com base na nota teórica, construa:

- Uma família de retas que passem pela origem
- Uma família de parábolas que passem pela origem

Conclua sobre a existência do limite.

---

**6.** (2 valores) Calcule os limites iterados da função

$$f(x, y) = \frac{x - 2y}{x + 2y}, \quad (x, y) \neq (0, 0)$$

quando $(x, y) \to (0, 0)$:

a) $\displaystyle\lim_{x \to 0}\left[\lim_{y \to 0} f(x, y)\right]$

b) $\displaystyle\lim_{y \to 0}\left[\lim_{x \to 0} f(x, y)\right]$

Compare os resultados e conclua sobre a existência do limite duplo.

---

**7.** (2.5 valores) Verifique se a função abaixo é contínua em $(0, 0)$:

$$f(x, y) = \begin{cases} \dfrac{x^2 y^2}{x^2 + y^2}, & (x, y) \neq (0, 0) \\[6pt] 0, & (x, y) = (0, 0) \end{cases}$$

---

**8.** (1.5 valores) Seja a função $f(x, y) = x^4 - 3x^2 y + y^3$. Calcule $\dfrac{\partial f}{\partial x}$ e $\dfrac{\partial f}{\partial y}$.

---

**9.** (2.5 valores) Dada a função $f(x, y) = x^3 y^2 + \sin(x + y)$:

a) Calcule as derivadas parciais de 1.ª ordem $\dfrac{\partial f}{\partial x}$ e $\dfrac{\partial f}{\partial y}$.

b) Calcule as derivadas parciais de 2.ª ordem $\dfrac{\partial^2 f}{\partial x^2}$, $\dfrac{\partial^2 f}{\partial y^2}$, $\dfrac{\partial^2 f}{\partial x \partial y}$ e $\dfrac{\partial^2 f}{\partial y \partial x}$.

c) Verifique o Teorema de Clairaut (Schwarz) para esta função.

---

**10.** (2.5 valores) **[Algoritmo de Pesquisa]** O tempo de execução (em milissegundos) de um algoritmo de pesquisa é modelado pela função:

$$T(x, y) = x^2 \ln(y) + e^x$$

onde $x$ representa o tamanho da entrada (em milhares de elementos) e $y$ o número de processos paralelos disponíveis, com $y > 0$.

a) Determine $\dfrac{\partial T}{\partial x}$ e $\dfrac{\partial T}{\partial y}$.

b) Calcule $T_x(2, 1)$ e $T_y(2, 1)$. Interprete geometricamente os valores obtidos.

c) No ponto $(x, y) = (2, 1)$, qual das variáveis tem maior influência na variação do tempo de execução? Justifique.
