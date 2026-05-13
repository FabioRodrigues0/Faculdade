---
tags:
  - tipo/correcao
  - contexto/FIS
disciplina: FIS
teste: "[[teste_fis_7]]"
resolucao: "[[Test-7.pdf]]"
---

# Correção — Teste 7 — FIS

> [!info] Pontuação estimada
> **~7,1 / 20 valores**
> (Q1: 2,0/2,5 | Q2: 0,6/2,5 | Q3: 1,5/2,5 | Q4: 2,0/3,5 | Q5: 0,2/2 | Q6: 0,8/4 | Q7: 0/3)

> [!warning] Teste interrompido
> O teste foi interrompido (Q7 não feita, Q5 e Q6 incompletas). A correção considera o estado tal como foi entregue.

---

## 1. Aceleração média/instantânea e gráficos — 2,0 / 2,5

**a)** ✓ $a_m = \dfrac{v(5)-v(0)}{5} = \dfrac{5{,}5 - 3{,}0}{5} = 0{,}5$ m/s². Correto.

**b)** ✓ $a(t) = \dfrac{dv}{dt} = 0{,}20\,t$; $a(0)=0$; $a(5)=1$ m/s². Correto.

**c)** ⚠️ O gráfico de $a(t)$ (linear) está bem. Mas **$v(t) = 3{,}0 + 0{,}10\,t^2$ é uma parábola, não uma reta** — desenhaste uma linha reta entre $v(0)=3$ e $v(5)=5{,}5$. Deves indicar a curvatura (concavidade para cima, mais "achatada" perto de $t=0$ e mais inclinada perto de $t=5$).

---

## 2. Integração com condições iniciais — 0,6 / 2,5

**a)** ✗ **Esqueceste a constante de integração $v(0)=2$.**
$$v(t) = \int (3t - 0{,}5)\,dt = 1{,}5\,t^2 - 0{,}5\,t + C$$
Com $v(0)=2$ m/s → $C = 2$, logo:
$$\boxed{v(t) = 1{,}5\,t^2 - 0{,}5\,t + 2}$$
Escreveste $v(t) = 1{,}5\,t^2 - 0{,}5\,t$ (falta o $+2$).

**b)** ✗ Mesmo erro. $x(t) = \int v\,dt = 0{,}5\,t^3 - 0{,}25\,t^2 + 2\,t + C'$, com $x(0)=1$:
$$\boxed{x(t) = 0{,}5\,t^3 - 0{,}25\,t^2 + 2\,t + 1}$$
Escreveste apenas $0{,}5\,t^3 - 0{,}25\,t^2$ (faltam $+2t+1$).

**c)** ✗ Com as expressões corretas:
- $v(4) = 1{,}5(16) - 0{,}5(4) + 2 = 24 - 2 + 2 = \mathbf{24}$ m/s (escreveste 22)
- $x(4) = 0{,}5(64) - 0{,}25(16) + 8 + 1 = 32 - 4 + 9 = \mathbf{37}$ m (escreveste 28)

> [!warning] Erro grave e recorrente
> **Nunca te esqueças das condições iniciais ao integrar.** Cada integração introduz uma constante que é determinada por $v(0)$ ou $x(0)$. É um dos erros que a professora Mafalda penaliza mais, pois é a base do método.

---

## 3. Vetores posição/velocidade/aceleração — 1,5 / 2,5

**a)** ✓ $\vec{v}(t) = 2bt\,\vec{i} + 3ct^2\,\vec{j}$.

**b)** ✓ $\vec{a}(t) = 2b\,\vec{i} + 6ct\,\vec{j}$.

**c)** ✗ **Em branco.** A bissetriz dos quadrantes ímpares é a reta $y=x$, ou seja, direção $(1,1)$. O movimento tem essa direção quando $v_x = v_y$:
$$2bt = 3ct^2 \;\Rightarrow\; t(2b - 3ct) = 0 \;\Rightarrow\; t = 0 \;\text{ou}\; t = \dfrac{2b}{3c}$$
Como $b, c > 0$, o instante não trivial é $t = \dfrac{2b}{3c}$ s.

---

## 4. Projétil a $60°$ — 2,0 / 3,5

**a)** ✓ $v_{0y} = 60\sin(60°) \approx 51{,}96$ m/s; $v_{0x} = 60\cos(60°) = 30$ m/s.

**b)** ✗ **Em branco.** Altura máxima:
$$H = \dfrac{v_{0y}^2}{2g} = \dfrac{51{,}96^2}{19{,}6} \approx 137{,}8\text{ m}$$

**c)** ✓ Alcance: $t_{voo} = \dfrac{2 v_{0y}}{g} = 10{,}6$ s; $R = v_{0x}\cdot t_{voo} = 30 \times 10{,}6 = 318$ m. Correto.
(Nota: escreveste os cálculos em c) em vez de b); a professora normalmente aceita desde que esteja identificado, mas organiza melhor.)

**d)** ⚠️ $v_x = 30$ m/s ✓, $v_y = 0$ ✓, $a_y = -9{,}8$ m/s² ✓.
**Mas $a_x \neq 9{,}8$ m/s²** — no movimento de projétil a aceleração horizontal é **$a_x = 0$** (desprezando resistência do ar). Só a gravidade atua, sempre na vertical para baixo.

---

## 5. Forças no plano $xy$ — 0,2 / 2

**a)** ✗ Fizeste $F_1/3 = 4$ N e $F_2/3 = 2{,}67$ N — isto é **dividir pela massa**, o que não se faz nesta alínea. Pedia-se as componentes $x$ e $y$ **de cada força** (decomposição trigonométrica):
$$F_{1x} = 12\cos(30°) \approx 10{,}39\text{ N}, \quad F_{1y} = 12\sin(30°) = 6{,}0\text{ N}$$
$$F_{2x} = 8\cos(-45°) \approx 5{,}66\text{ N}, \quad F_{2y} = 8\sin(-45°) \approx -5{,}66\text{ N}$$

**b)** ✗ A resultante é a soma vetorial:
$$F_{Rx} = 10{,}39 + 5{,}66 \approx 16{,}05\text{ N}; \quad F_{Ry} = 6{,}0 - 5{,}66 \approx 0{,}34\text{ N}$$
$$\|\vec{F}_R\| = \sqrt{F_{Rx}^2 + F_{Ry}^2} \approx 16{,}05\text{ N}$$
$$\theta = \arctan\!\left(\dfrac{0{,}34}{16{,}05}\right) \approx 1{,}2°\text{ (acima do eixo } xx)$$

**c)** ✗ Em branco. $\vec{a} = \vec{F}_R/m$:
$$a = \dfrac{16{,}05}{3} \approx 5{,}35\text{ m/s}^2, \quad \theta \approx 1{,}2°$$

> [!warning] Confusão conceptual
> Confundiste a decomposição de força com a 2.ª Lei de Newton. **Primeiro decompõe-se cada força em $x$ e $y$ (com $\cos$ e $\sin$)**, depois somam-se as componentes, só no fim é que se divide por $m$ para obter a aceleração.

---

## 6. Elevador com balança — 0,8 / 4

Respondeste apenas à direção do movimento, sem cálculos nem tensões. Massa do rapaz: $m = P/g = 550/9{,}8 \approx 56{,}1$ kg.

**a)** ⚠️ Balança indica 450 N (menos que o peso 550 N) → elevador acelera para **baixo** ✓.
$$N - P = -m\,a \;\Rightarrow\; a = \dfrac{P - N}{m} = \dfrac{550-450}{56{,}1} \approx 1{,}78\text{ m/s}^2 \text{ (para baixo)}$$
Tensão: $T = M_{total}(g - a) = 850(9{,}8 - 1{,}78) \approx 6817$ N.

**b)** ⚠️ Balança indica 670 N (mais que 550 N) → acelera para **cima** ✓.
$$a = \dfrac{N - P}{m} = \dfrac{670-550}{56{,}1} \approx 2{,}14\text{ m/s}^2 \text{ (para cima)}$$
$T = M_{total}(g + a) = 850(9{,}8 + 2{,}14) \approx 10149$ N.

**c)** ✗ Escreveste "não elevador está em movimento por isso é 0 N" — **incorreto e mal redigido**.
Balança a indicar 0 N significa **queda livre**: $a = g = 9{,}8$ m/s² para baixo. **SIM, o rapaz tem razões para se preocupar — o cabo partiu** (ou o elevador está em queda livre). Tensão no cabo: $T = M_{total}(g - g) = \mathbf{0}$ N.

> [!warning] Faltam cálculos
> A professora Mafalda espera sempre **aceleração + tensão + justificação do movimento**. Só dizer "move-se para cima/baixo" vale praticamente nada. Este exercício é cópia exata da Ficha 4 ex.11 — deveria ser dos mais fáceis.

---

## 7. Dois blocos em plano inclinado — 0 / 3

✗ **Não feito.** Teste interrompido. Resolução esperada (Ficha 4 ex.7):

- **Bloco inferior (B):** forças ao longo do plano: $T_1 - p\sin\alpha = 0 \Rightarrow \boxed{T_1 = p\sin\alpha}$
- **Bloco superior (A):** $T_2 - T_1 - p\sin\alpha = 0 \Rightarrow T_2 = 2p\sin\alpha$
- **Normal em cada bloco:** $N = p\cos\alpha$
- **Verificações:**
  - $\alpha = 0°$: $T_1 = T_2 = 0$ (plano horizontal, sem necessidade de tensão) ✓
  - $\alpha = 90°$: $T_1 = p$, $T_2 = 2p$ (blocos pendurados, fios suportam os pesos) ✓

---

## Pontos fracos a rever

- **Integração com condições iniciais (CRÍTICO):** esqueceste as constantes de integração nos dois passos da Q2, o que propagou erros para todas as alíneas. Memoriza: **cada integração introduz uma constante, determinada pelas condições iniciais**.
- **Decomposição de forças (Q5):** confundiste "componentes de uma força" com "dividir pela massa". Primeiro $F_x = F\cos\theta$, $F_y = F\sin\theta$, só depois 2.ª Lei.
- **Aceleração em projétil (Q4d):** no movimento de projétil $a_x = 0$, apenas $a_y = -g$.
- **Respostas incompletas em dinâmica (Q6):** não basta dizer o sentido do movimento — a professora exige $a$ e $T$ com cálculo explícito.
- **Gestão do tempo:** o teste ficou por terminar. A Q7 (3 valores) era cópia da Ficha 4 ex.7 — é essencial treinar para chegar ao fim com tempo para as demonstrações formais.
