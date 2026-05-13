---
tags:
  - tipo/correcao
  - contexto/FIS
disciplina: FIS
teste: "[[teste_fis_3]]"
resolucao: "[[Teste_3.pdf]]"
---

# Correção — Teste 3 — FIS

> [!info] Pontuação estimada
> **~4 / 20 valores**
> (Q1: 1.3 | Q2: 0.8 | Q3: 0 | Q4: 1.8 | Q5: 0.1 | Q6: 0 | Q7: 0)

---

## 1. Cinemática 1D — 1.3 / 2

### a) ✓ Correto

$$v(t) = 2 - 6t + 0{,}6t^2 \quad a(t) = -6 + 1{,}2t$$

### b) ⚠️ Parcialmente correto

Velocidades todas corretas:

| $t$ | $v$ calculado | $v$ correto |
|-----|---------------|-------------|
| 0 s | 2 m/s ✓ | 2 m/s |
| 2 s | −7.6 m/s ✓ | −7.6 m/s |
| 5 s | −13 m/s ✓ | −13 m/s |

Acelerações com erro aritmético em $t = 2$:

| $t$ | $a$ calculado | $a$ correto |
|-----|---------------|-------------|
| 0 s | −6 m/s² ✓ | −6 m/s² |
| 2 s | **−3.4 m/s² ✗** | $-6 + 1{,}2(2) = -3{,}6$ m/s² |
| 5 s | 0 m/s² ✓ | 0 m/s² |

### c) ✗ Não feito

$v = 0 \Rightarrow 0{,}6t^2 - 6t + 2 = 0 \Rightarrow t = \dfrac{6 \pm \sqrt{36 - 4{,}8}}{1{,}2} = \dfrac{6 \pm \sqrt{31{,}2}}{1{,}2}$

$$t_1 \approx 0{,}35\,\text{s} \quad t_2 \approx 9{,}65\,\text{s}$$

---

## 2. Integração de aceleração — 0.8 / 2.5

### a) ✓ Correto

$$v(t) = \frac{1{,}5t^2}{2} - \frac{0{,}12t^3}{3} = 0{,}75t^2 - 0{,}04t^3$$

### b) ✗ Não feito

$v_{max}$ quando $a = 0$:

$$1{,}5t - 0{,}12t^2 = 0 \Rightarrow t(1{,}5 - 0{,}12t) = 0 \Rightarrow t = 12{,}5\,\text{s}$$

$$v_{max} = 0{,}75(12{,}5)^2 - 0{,}04(12{,}5)^3 = 117{,}19 - 78{,}13 \approx 39\,\text{m/s}$$

### c) ✗ Erro conceptual — calculou $v(20)$ em vez de $x(20)$

A alínea pede a **posição** aos 20 s, o que exige integrar $v(t)$. O aluno integrou $a(t)$ para obter $v(t)$ corretamente em a), mas em c) avaliou $v(20)$ em vez de calcular $x(t)$.

$$x(t) = \int v(t)\,dt = 0{,}25t^3 - 0{,}01t^4 + C$$

Com $x(0) = 0 \Rightarrow C = 0$:

$$x(20) = 0{,}25(8000) - 0{,}01(160000) = 2000 - 1600 = 400\,\text{m}$$

---

## 3. Queda livre — 0 / 2.5

### a), b), d) ✗ Não feito

### c) ✗ Só fórmula, sem cálculo

Escreveu apenas "$v_0 + at$" sem aplicar ao problema.

**Resolução completa** (referência, sentido positivo para cima, $y_0 = 30$ m, $v_0 = +15$ m/s):

$$y(t) = 30 + 15t - 4{,}9t^2, \quad v(t) = 15 - 9{,}8t$$

a) $y_{max}$: $v = 0 \Rightarrow t_h = 15/9{,}8 \approx 1{,}53$ s → $y_{max} = 30 + 15(1{,}53) - 4{,}9(1{,}53)^2 \approx 41{,}5$ m

b) $t_h \approx 1{,}53$ s

c) $y = 0 \Rightarrow 4{,}9t^2 - 15t - 30 = 0 \Rightarrow t \approx 4{,}44$ s → $v = 15 - 9{,}8(4{,}44) \approx -28{,}5$ m/s → $|v| \approx 28{,}5$ m/s

d) $t \approx 4{,}44$ s

---

## 4. Cinemática 2D — 1.8 / 3

### a) ⚠️ Parcialmente correto

$\vec{r}(0) = \vec{j}$ ✓ e $\vec{r}(2) = -2\,\vec{i} + 9\,\vec{j}$ ✓

**Faltou calcular a distância à origem:**

$$|\vec{r}(2)| = \sqrt{(-2)^2 + 9^2} = \sqrt{85} \approx 9{,}22\,\text{m}$$

### b) ⚠️ Parcialmente correto

$\vec{v}(t) = (3 - 4t)\,\vec{i} + 4\,\vec{j}$ ✓ e $\vec{v}(2) = -5\,\vec{i} + 4\,\vec{j}$ ✓

**Faltou o módulo e a direcção:**

$$|\vec{v}(2)| = \sqrt{25 + 16} = \sqrt{41} \approx 6{,}4\,\text{m/s}$$

$$\theta = \arctan\!\left(\frac{4}{-5}\right) \approx 180° - 38{,}7° = 141{,}3°\ \text{(2.º quadrante)}$$

### c) ⚠️ Fórmula correta, conclusão errada

$\vec{a}(t) = -4\,\vec{i}$ ✓ (constante)

O aluno escreveu "uniforme" como justificação — **incorreto**. "Uniforme" significa velocidade constante ($a = 0$). Como $a = -4\,\vec{i} \neq \vec{0}$ e é constante, o movimento é **uniformemente acelerado** (MRUV).

---

## 5. Projéteis — 0.1 / 3

### a), b), c) ✗ Não feito

### d) ✗ Incompleto — escreveu apenas "a' 200m"

O helicóptero mantém altitude constante de 200 m **e** avança horizontalmente. No momento do impacto (ver a)):

$$t_{impacto} = \sqrt{\frac{2 \times 200}{9{,}8}} \approx 6{,}39\,\text{s}$$

$$x_{helic} = 50 \times 6{,}39 \approx 319{,}6\,\text{m}\ \text{à frente do ponto de lançamento, a 200 m de altitude}$$

**Resolução completa:**

a) $200 = \tfrac{1}{2}(9{,}8)t^2 \Rightarrow t \approx 6{,}39$ s

b) $x = 50 \times 6{,}39 \approx 319{,}6$ m

c) $v_x = 50$ m/s; $v_y = -9{,}8 \times 6{,}39 \approx -62{,}6$ m/s

d) 200 m de altitude, 319{,}6 m à frente (diretamente acima do ponto de impacto)

---

## 6. Dinâmica — forças com ângulo — 0 / 3.5

Não feito.

**Resolução completa:**

$F_1 = 12$ N a $30°$; $F_2 = 8$ N a $-60°$; $m = 2$ kg

a) $F_{1x} = 12\cos30° \approx 10{,}39$ N; $F_{1y} = 12\sin30° = 6$ N
   $F_{2x} = 8\cos(-60°) = 4$ N; $F_{2y} = 8\sin(-60°) \approx -6{,}93$ N

b) $F_{Rx} = 14{,}39$ N; $F_{Ry} = -0{,}93$ N
   $|\vec{F}_R| = \sqrt{14{,}39^2 + 0{,}93^2} \approx 14{,}4$ N; $\theta \approx -3{,}7°$ (abaixo do eixo $x$)

c) $a = F_R / m = 14{,}4 / 2 = 7{,}2$ m/s²; mesma direcção que $\vec{F}_R$

d) $\vec{r}(3) = \tfrac{1}{2}\vec{a}\,t^2 = \tfrac{1}{2}(7{,}19\,\vec{i} - 0{,}465\,\vec{j})(9) \approx (32{,}4\,\vec{i} - 2{,}1\,\vec{j})$ m

---

## 7. Elevador — 0 / 3.5

Não feito.

**Resolução completa** ($P_{rapaz} = 550$ N → $m_{rapaz} = 56{,}1$ kg; $M_{total} = 850$ kg):

a) Balança indica 450 N < 550 N → elevador **desce a acelerar ou sobe a desacelerar**:
   $N - mg = -ma \Rightarrow a = g - N/m = 9{,}8 - 450/56{,}1 \approx 1{,}78$ m/s² (para baixo)
   $T = M(g - a) = 850(9{,}8 - 1{,}78) \approx 6817$ N

b) Balança indica 670 N > 550 N → elevador **sobe a acelerar ou desce a desacelerar**:
   $a = N/m - g = 670/56{,}1 - 9{,}8 \approx 2{,}14$ m/s² (para cima)
   $T = M(g + a) = 850(11{,}94) \approx 10149$ N

c) Balança indica 0 N → queda livre ($a = g$ para baixo) — **sim, deve preocupar-se**: o cabo partiu ou o elevador está em queda livre.
   $T = M(g - g) = 0$ N

---

## Pontos fracos a rever

- **Projéteis e queda livre (erro persistente — 3.º teste consecutivo):** Q3 completamente em branco, Q5 praticamente em branco. Não foi feita uma única equação cinemática vertical. É o padrão mais grave e repetido — resolver obrigatoriamente todos os exercícios da Ficha 1 (ex. 7, 11) e Ficha 2 (ex. 7, 8).
- **Confusão $v(t)$ vs $x(t)$ — Q2c:** Após integrar $a$ para obter $v$, é necessário integrar novamente $v$ para obter $x$. O aluno avaliou $v(20)$ quando a pergunta pedia $x(20)$.
- **Conclusões qualitativas — Q4c:** Sabe calcular $\vec{a}$ mas não distingue "movimento uniforme" (velocidade constante, $a = 0$) de "movimento uniformemente acelerado" ($a = \text{constante} \neq 0$).
- **Metade do teste em branco:** Q5 (projéteis), Q6 (dinâmica), Q7 (elevador) não tentados — 10 valores perdidos à partida.
