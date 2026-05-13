---
tags:
  - tipo/correcao
  - contexto/AM2
disciplina: AM2
teste: "[[teste_am2_2]]"
resolucao: "[[Teste2.pdf]]"
---

# Correção — Teste 2 — AM2

> [!info] Pontuação estimada
> **~6 / 20 valores** (melhoria real face ao teste 1: ~3.5/20)
> (Q1: 1 | Q2: 1.5 | Q3: 0.8 | Q4: 1.1 | Q5: 1.5 | Q6: 0 | Q7: 0.5 | Q8–10: 0)

---

## 1. Classificação de funções — 1 / 1 ✓

Tudo correto, com dimensões concretas. Melhoria clara face ao teste 1.

---

## 2. Domínio em R² — ~1.5 / 4

**a)** ✓ Condições corretas: $y - x^2 \geq 0$ e $x + y - 1 \neq 0$. A notação do $D_f$ é aceitável.
⚠️ Falta o esboço — a questão pede "Determine **e esboce**". O esboço vale parte da cotação.

**b)** ✓ Correto: $x^2 + y^2 > 9$ (exterior da circunferência de raio 3).
⚠️ Falta o esboço.

**c)** ⚠️ Identificaste as duas condições corretamente ($x - y \neq 0$ e $x + 2y \geq 0$), mas o $D_f$ final só inclui $x \neq y$ — esqueceste $x + 2y \geq 0$ na notação conjuntista. O domínio correto é:
$$D_f = \{(x, y) \in \mathbb{R}^2 \mid x + 2y \geq 0 \text{ e } x \neq y\}$$
⚠️ Falta o esboço.

> [!important] Nota sobre esboços
> Nas três alíneas faltam os esboços. A professora pede sempre "Determine **e esboce**" e o esboço tem peso real na cotação. Priorizar tempo para este passo.

---

## 3. Domínio em R³ — ~0.8 / 2

✓ Condição correta: $4 - x^2 - y^2 - z^2 > 0 \Leftrightarrow x^2 + y^2 + z^2 < 4$.

✗ O esboço marcou $-4$ e $4$ nos eixos — mas o raio da esfera é $\sqrt{4} = 2$, não $4$. Os valores corretos são $-2$ e $2$.

⚠️ Falta a descrição verbal: "interior da esfera de centro na origem e raio 2".

**Solução completa:**
$$D_f = \{(x, y, z) \in \mathbb{R}^3 \mid x^2 + y^2 + z^2 < 4\}$$
Geometricamente: interior de uma esfera de centro $(0,0,0)$ e raio $r = 2$.

---

## 4. Limite por substituição + continuidade — ~1.1 / 1.5

✓ Cálculo correto:
$$\frac{2^2 - 3(-1)}{2 + (-1) + 1} = \frac{4 + 3}{2} = \frac{7}{2}$$

⚠️ A discussão da continuidade ficou incompleta. Escreveste que "o limite existe e é definida em $(2,-1)$" — condições 1 e 2 verificadas — mas não verificaste explicitamente a condição 3: que o limite é igual ao valor da função no ponto.

**As 3 condições a verificar explicitamente:**
1. $f(2,-1) = \dfrac{4+3}{2} = \dfrac{7}{2}$ — função definida ✓
2. $\displaystyle\lim_{(x,y)\to(2,-1)} f(x,y) = \dfrac{7}{2}$ — limite existe ✓
3. $\displaystyle\lim_{(x,y)\to(2,-1)} f(x,y) = f(2,-1) = \dfrac{7}{2}$ ✓ → **$f$ é contínua em $(2,-1)$**

---

## 5. Estudo por caminhos — ~1.5 / 2.5

✓ Método correto. Conclusão correta: **limite existe** (igual a $0$).

✗ Erro algébrico em ambas as famílias — o denominador foi fatorizado errado:

**Retas $y = mx$:** escreveste $x^2(m+1)$ no denominador — o correto é $x^2(1 + m^2)$:
$$\frac{x^2(mx)^2}{x^2 + (mx)^2} = \frac{m^2 x^4}{x^2(1 + m^2)} = \frac{m^2 x^2}{1 + m^2} \xrightarrow{x \to 0} 0$$

**Parábolas $y = mx^2$:** escreveste $x^2(m + x^2)$ no denominador — o correto é $x^2(1 + m^2 x^2)$:
$$\frac{x^2(mx^2)^2}{x^2 + (mx^2)^2} = \frac{m^2 x^6}{x^2(1 + m^2 x^2)} = \frac{m^2 x^4}{1 + m^2 x^2} \xrightarrow{x \to 0} 0$$

> [!warning] Erro sistemático de fatorização
> Nos dois casos escreveste $x^2 + m^2 x^k = x^2(m^2 + x^{k-2})$ — isso está errado. Ao fatorizar $x^2$, o que fica é sempre $(1 + \ldots)$, nunca $(m^2 + \ldots)$.
> Regra: $x^2 + m^2 x^4 = x^2(1 + m^2 x^2)$, não $x^2(m^2 + x^2)$.

---

## 6. Limites iterados — 0 / 2

✗ Abordagem completamente errada — mesmo padrão do teste 1.

Escreveste expressões como $\dfrac{x}{x^2} = \dfrac{1}{x}$ e $\dfrac{y}{y^2} = \dfrac{1}{y}$ que não têm qualquer relação com a função $f(x,y) = \dfrac{xy}{x^2 + y^2}$.

**Como se calcula:**

**a)** Primeiro fix $x \neq 0$ e faz $y \to 0$:
$$\lim_{y \to 0} \frac{xy}{x^2 + y^2} = \frac{x \cdot 0}{x^2 + 0} = 0$$
Depois $x \to 0$: $\displaystyle\lim_{x \to 0} 0 = 0$

**b)** Primeiro fix $y \neq 0$ e faz $x \to 0$:
$$\lim_{x \to 0} \frac{xy}{x^2 + y^2} = \frac{0 \cdot y}{0 + y^2} = 0$$
Depois $y \to 0$: $\displaystyle\lim_{y \to 0} 0 = 0$

Ambos os limites iterados $= 0$. No entanto, ao longo de retas $y = mx$:
$$\frac{xy}{x^2+y^2} = \frac{mx^2}{x^2(1+m^2)} = \frac{m}{1+m^2}$$
que **depende de $m$** → o **limite duplo não existe**, apesar dos limites iterados concordarem. Esta é precisamente a "armadilha" desta questão.

> [!important] Para fixar de vez
> Limites iterados = **substituição direta**, uma variável de cada vez.
> Nunca é derivação, nem manipulação algébrica da expressão toda.

---

## 7. Continuidade de função por ramos — ~0.5 / 2.5

✓ Método correto. Testaste as duas famílias.
✓ Retas $y = mx$: cálculo correto → $\dfrac{4mx}{m^2+1} \to 0$ ✓

✗ Parábolas $y = mx^2$: **mesmo erro de fatorização do Q5**. Escreveste $x^2(m^2 + x^2)$ no denominador em vez de $x^2(1 + m^2 x^2)$, o que gerou um resultado errado e levou à conclusão errada.

✗ Conclusão **"não existe limite"** — **ERRADA**. O limite correto é $0$ em todos os caminhos, e como $f(0,0) = 0$, a função **é contínua** em $(0,0)$.

**Cálculo correto para parábolas:**
$$\frac{4x^2 \cdot mx^2}{x^2 + (mx^2)^2} = \frac{4mx^4}{x^2(1+m^2x^2)} = \frac{4mx^2}{1+m^2x^2} \xrightarrow{x \to 0} 0$$

Como $\lim_{(x,y)\to(0,0)} f = 0 = f(0,0)$ → **$f$ é contínua em $(0,0)$**.

---

## 8–10 — 0 / 6.5

Não feitos.

---

## Balanço global

| | Teste 1 | Teste 2 |
|---|---|---|
| Q1 Classificação | 0.5/1 | **1/1** ✓ |
| Q2 Domínio R² | 1.8/4 | 1.5/4 |
| Q3 Domínio R³ | 0/2 | **0.8/2** ✓ |
| Q4 Limite + cont. | 0.75/1.5 | **1.1/1.5** ✓ |
| Q5 Caminhos | 0.5/2.5 | **1.5/2.5** ✓ |
| Q6 Limites iterados | 0/2 | 0/2 ✗ |
| Q7 Ramos | 0/2.5 | 0.5/2.5 |
| Q8–10 | 0 | 0 |
| **Total** | **~3.5/20** | **~6/20** |

## Prioridades para o próximo teste

1. **Limites iterados (Q6)** — erro persistente nos dois testes. Treinar só isto durante 30 minutos.
2. **Fatorização de denominadores (Q5, Q7)** — erro sistemático: $x^2 + m^2x^4 = x^2(1+m^2x^2)$, não $x^2(m^2+x^2)$. Um erro teu recorrente que está a custar pontos em várias questões.
3. **Esboços de domínio (Q2)** — em todos os testes faltam os esboços. São pontos "fáceis" que se perdem por falta de tempo.
4. **Condição 3 da continuidade (Q4)** — verificar explicitamente que $\lim = f(\text{ponto})$.
