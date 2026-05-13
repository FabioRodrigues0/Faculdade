---
tags:
  - tipo/correcao
  - contexto/FIS
disciplina: FIS
teste: "[[teste_fis_4]]"
resolucao: "[[Teste_4.pdf]]"
---

# Correção — Teste 4 — FIS

> [!info] Pontuação estimada (âmbito do 1.º teste — Fichas 1 a 4)
> **~4,1 / 13 valores** (equivalente a ~6,3 / 20)
> (Q1: 2,3 | Q2: 0,5 | Q3: 0,7 | Q4: 0,1 | Q5: 0,5)
>
> [!note] Ajuste de âmbito
> As questões originais Q6 (atrito horizontal), Q7 (atrito plano inclinado) e Q8 (roda gigante) eram da Ficha 5 e foram **removidas** porque não saem no 1.º teste. Cotação total reajustada de 20 para 13 val.

> [!warning] Problema recorrente — questões em branco
> Q4 praticamente em branco. Mesmo dentro do âmbito ajustado, há 3 val perdidos em Q2+Q3 por erros conceptuais (integração e derivação).

---

## 1. Posição $x = 3 + 2t + t^2 + t^3$ — 2,3 / 2,5

### a) Expressões de $v(t)$ e $a(t)$ ✓

$$v(t) = \frac{dx}{dt} = 2 + 2t + 3t^2 \quad\text{m/s}$$
$$a(t) = \frac{dv}{dt} = 2 + 6t \quad\text{m/s}^2$$

**Correto.**

### b) Valores em $t = 0, 1, 2$ s ✓

| $t$ (s) | $v$ (m/s) | $a$ (m/s²) |
|---------|-----------|------------|
| 0       | 2         | 2          |
| 1       | 7         | 8          |
| 2       | 18        | 14         |

**Correto.**

### c) Esboço dos gráficos ✓ (com nota menor)

> [!note] Esboço essencialmente correcto
>
> - Eixo $t$ na horizontal, valores na vertical ✓
> - Ambas as curvas começam em $y = 2$ (pois $v(0) = a(0) = 2$) ✓
> - $v(t)$ passa por $(1, 7)$ e $(2, 18)$ ✓
> - $a(t)$ passa por $(1, 8)$ e $(2, 14)$ como recta ✓
> - Os dois gráficos no mesmo plano — válido, são comparáveis
>
> **Única nota:** usaste notação vectorial $\vec{V}(t)$ e $\vec{a}(t)$ — em cinemática 1D estas são grandezas escalares, devia ser $v(t)$ e $a(t)$ sem seta. Erro menor de notação.

---

## 2. Integração — $a = 2 - 0{,}2t$, $v(0) = 5$, $x(0) = 0$ — 0,5 / 2,5

### a) Expressões de $v(t)$ e $x(t)$ ✗

> [!fail] Erro grave de integração + esqueceu constantes iniciais
>
> **O que escreveste:**
> $$v(t) = \frac{2t^2}{2} - \frac{0{,}2t^2}{2} = t^2 - 0{,}1t^2$$
>
> **O que está errado:**
> - $\int 2\,dt = 2t$, **não** $\frac{2t^2}{2} = t^2$. A regra $\int at\,dt = \frac{at^2}{2}$ aplica-se a termos lineares; o termo $2$ é uma **constante**, portanto $\int 2\,dt = 2t$.
> - Esqueceste a **constante de integração** determinada pela condição inicial $v(0) = 5$.
>
> **Resolução correcta:**
> $$v(t) = \int (2 - 0{,}2t)\,dt = 2t - 0{,}1t^2 + C_1$$
> $$v(0) = 5 \Rightarrow C_1 = 5$$
> $$\boxed{v(t) = 2t - 0{,}1t^2 + 5 \quad \text{m/s}}$$
>
> Integrando de novo com $x(0) = 0$:
> $$\boxed{x(t) = t^2 - \tfrac{1}{30}t^3 + 5t \quad \text{m}}$$

### b) Instante de $v$ máxima ✓

$$a = 0 \Rightarrow 2 - 0{,}2t = 0 \Rightarrow t = 10 \text{ s}$$

**Correto.** Esta é a única parte salva da questão.

### c) Valor de $v_{max}$ ✗

> [!fail] Resultado errado por consequência do erro em (a)
>
> Usando a tua expressão errada $v(t) = t^2 - 0{,}1t^2 = 0{,}9t^2$ obtiveste $v(10) = 90$ m/s — muito longe do valor real.
>
> **Correcto:** $v(10) = 2(10) - 0{,}1(100) + 5 = 20 - 10 + 5 = \boxed{15 \text{ m/s}}$

### d) Posição em $t = 10$ s ✗

> [!fail] Também consequência do erro em (a)
>
> Escreveste $x(10) = \frac{1000}{3} - \frac{100}{3} = 300$ m.
>
> **Correcto:** $x(10) = 100 - \frac{1000}{30} + 50 = \frac{350}{3} \approx \boxed{117 \text{ m}}$

> [!example]- Fonte directa deste exercício
> Cópia exacta do **Exemplo 12 da Sebenta 1**. A resolução da professora está na sebenta com todos os passos — este exercício era gratuito se tivesses revisto a sebenta.

---

## 3. Cinemática 2D — $x = 2 - 0{,}25t^2$, $y = t + 0{,}025t^3$ — 0,7 / 3

### a) Vector posição e distância à origem em $t = 2$ s ⚠️

> [!warning] Erro de transcrição + distância esquecida
>
> Escreveste `r(t) = (2 - 0,5t²)i + ...` — transcreveste $0{,}25$ como $0{,}5$. Isto deu $r(2) = 0\vec{i} + 2{,}2\vec{j}$ em vez do valor correcto.
>
> Curiosamente, na alínea (c) usaste $0{,}25$ correctamente, logo o erro foi apenas de leitura do enunciado.
>
> **Correcto:**
> $$\vec{r}(2) = (2 - 0{,}25\cdot 4)\vec{i} + (2 + 0{,}025\cdot 8)\vec{j} = \boxed{1\vec{i} + 2{,}2\vec{j} \text{ m}}$$
> $$|\vec{r}(2)| = \sqrt{1^2 + 2{,}2^2} = \sqrt{5{,}84} \approx \boxed{2{,}42 \text{ m}}$$
>
> (não calculaste a distância — é a norma do vector)

### b) Velocidade média entre $t = 0$ e $t = 2$ s ⚠️

A fórmula e método estão **correctos** — usaste $\vec{v}_m = \frac{\vec{r}(2) - \vec{r}(0)}{2}$. Só que partiste do $\vec{r}(2)$ errado, logo obtiveste $\vec{v}_m = -\vec{i} + 1{,}1\vec{j}$ em vez do correcto:

$$\boxed{\vec{v}_m = -0{,}5\vec{i} + 1{,}1\vec{j} \text{ m/s}}$$

Crédito parcial por método correcto.

### c) Expressão de $\vec{v}(t)$ e valor em $t = 2$ s ✗

> [!fail] Erro conceptual muito grave — **integraste em vez de derivar!**
>
> Escreveste:
> $$\vec{v}(t) = \left(\frac{2t^2}{2} - \frac{0{,}25t^3}{3}\right)\vec{i} + \left(\frac{t^2}{2} + \frac{0{,}025t^4}{4}\right)\vec{j}$$
>
> Isto é o **integral** de $\vec{r}(t)$, não a sua derivada. A velocidade é $\vec{v} = \frac{d\vec{r}}{dt}$, **não** $\int \vec{r}\,dt$.
>
> **Correcto:**
> $$\vec{v}(t) = \frac{d\vec{r}}{dt} = -0{,}5t\,\vec{i} + (1 + 0{,}075t^2)\,\vec{j}$$
> $$\vec{v}(2) = -1\vec{i} + 1{,}3\vec{j} \text{ m/s}$$
> $$|\vec{v}(2)| = \sqrt{1 + 1{,}69} \approx \boxed{1{,}64 \text{ m/s}}$$
> Direcção: $\theta = \arctan(1{,}3 / -1) \approx 127{,}6°$ (2.º quadrante)

### d) Expressão de $\vec{a}(t)$ e valor em $t = 2$ s ✗

> [!fail] Mesmo erro propagado — integraste pela segunda vez
>
> Escreveste $\vec{a}(2) \approx 1{,}67\vec{i} + 1{,}49\vec{j}$ integrando o teu (já errado) $\vec{v}$. A aceleração é $\vec{a} = \frac{d\vec{v}}{dt}$.
>
> **Correcto:**
> $$\vec{a}(t) = -0{,}5\vec{i} + 0{,}15t\,\vec{j}$$
> $$\boxed{\vec{a}(2) = -0{,}5\vec{i} + 0{,}3\vec{j} \text{ m/s}^2}$$

> [!important] Regra de ouro a memorizar
> **$\vec{r} \xrightarrow{\frac{d}{dt}} \vec{v} \xrightarrow{\frac{d}{dt}} \vec{a}$** (derivar para descer)
> **$\vec{a} \xrightarrow{\int} \vec{v} \xrightarrow{\int} \vec{r}$** (integrar para subir)
>
> Se te dão **posição**, **derivas**. Se te dão **aceleração**, **integras**. Confundiste os dois sentidos neste exercício.
>
> Este exercício é cópia do **Exemplo 2+3 da Sebenta 2+3**.

---

## 4. Projéctil — automóvel salta vala — 0,1 / 3

> [!fail] Questão praticamente em branco
>
> Escreveste apenas $x = 3 + v_0 + \frac{1}{2}at^2$ — fórmula **incorrecta** (mistura unidades, esquece $v_0 \cdot t$, não decompõe horizontal/vertical). Alíneas (b) e (c) em branco.

**Resolução completa:**

Origem no extremo da rampa, $\theta = 30°$, velocidade inicial $v_0$ na direcção da rampa:

$$x(t) = v_0 \cos 30° \cdot t = \frac{\sqrt{3}}{2}v_0 \cdot t$$
$$y(t) = v_0 \sin 30° \cdot t - \tfrac{1}{2}g t^2 = \tfrac{1}{2}v_0 \cdot t - 4{,}9t^2$$

**Condições de aterragem:**
- $x_f = 12$ m (largura da vala)
- $y_f = 1 - 3 = -2$ m (aterragem a 1 m acima da vala; extremo da rampa a 3 m)

Da equação de $x$: $t = \dfrac{12}{v_0 \cos 30°} = \dfrac{24}{v_0 \sqrt{3}}$

Substituindo em $y$:
$$-2 = 12\tan 30° - 4{,}9 \cdot \frac{144}{v_0^2 \cdot 0{,}75}$$
$$-2 = 6{,}928 - \frac{940{,}8}{v_0^2}$$
$$v_0^2 = \frac{940{,}8}{8{,}928} \approx 105{,}4$$
$$\boxed{v_0 \approx 10{,}27 \text{ m/s}}$$

**Tempo de voo:**
$$\boxed{t = \frac{24}{10{,}27 \cdot \sqrt{3}} \approx 1{,}35 \text{ s}}$$

> [!example]- Fonte directa
> Cópia **exacta** da Ficha 2, exercício 9. Resolução disponível em `Resolução_ficha2.pdf`.

---

## 5. Duas forças no plano $xy$ — 0,5 / 2

### a) Componentes ⚠️

> [!warning] Erro de factor 10 em $\vec{F}_1$
>
> Usaste $F_1 = 90$ N em vez de $9{,}0$ N. Isto deu $F_{1x} = 45$ N em vez de **4,5 N**, e $F_{1y} = 78$ N em vez de **7,79 N**.
>
> **Sinais de $\vec{F}_2$ também errados:** a $-53°$ com o eixo $+x$ significa **ângulo abaixo do eixo**, logo:
> - $F_{2x} = 6\cos(-53°) = +6\cos 53° \approx +3{,}61$ N (positivo!)
> - $F_{2y} = 6\sin(-53°) = -6\sin 53° \approx -4{,}79$ N (negativo!)
>
> Escreveste $F_{2x} = -3{,}61$ e $F_{2y} = +4{,}79$ — **ambos os sinais invertidos**.
>
> **Valores correctos:**
> $$\vec{F}_1 = (4{,}5\,\vec{i} + 7{,}79\,\vec{j}) \text{ N}$$
> $$\vec{F}_2 = (3{,}61\,\vec{i} - 4{,}79\,\vec{j}) \text{ N}$$

### b) Resultante ✗

> [!fail] Módulo e direcção em falta
>
> Escreveste $\vec{F}_R = (41{,}39\vec{i} + 82{,}79\vec{j})$ N mas **não calculaste módulo nem direcção** (o enunciado pedia ambos). Além disso, a soma das componentes $y$ está aritmeticamente errada: $78 - 4{,}79 = 73{,}21$, não $82{,}79$.
>
> **Correcto:**
> $$\vec{F}_R = (4{,}5 + 3{,}61)\vec{i} + (7{,}79 - 4{,}79)\vec{j} = \boxed{8{,}11\,\vec{i} + 3{,}00\,\vec{j} \text{ N}}$$
> $$|\vec{F}_R| = \sqrt{8{,}11^2 + 3^2} \approx \boxed{8{,}65 \text{ N}}$$
> $$\theta = \arctan\!\left(\frac{3}{8{,}11}\right) \approx \boxed{20{,}3°} \text{ (1.º quadrante)}$$

### c) Aceleração ✗

> [!fail] Três erros em simultâneo
>
> Escreveste $a = 82{,}79 / 20 = 4{,}14$ m/s²:
> 1. **Massa errada** — $m = 2{,}0$ kg, não 20 kg (mais um factor 10…)
> 2. **Usaste só a componente $y$** da força — tinhas de usar $|\vec{F}_R|$ (ou cada componente separada).
> 3. **Não indicaste direcção nem sentido.**
>
> **Correcto (pela 2.ª Lei de Newton):**
> $$\vec{a} = \frac{\vec{F}_R}{m} = \frac{8{,}11\,\vec{i} + 3\,\vec{j}}{2} = \boxed{4{,}06\,\vec{i} + 1{,}50\,\vec{j} \text{ m/s}^2}$$
> $$|\vec{a}| \approx \boxed{4{,}33 \text{ m/s}^2}, \quad \theta \approx 20{,}3°$$

---

<!-- Questões Q6, Q7 e Q8 removidas — pertenciam à Ficha 5 (fora do âmbito do 1.º teste).

## 6. Bloco com atrito em superfície horizontal — 0 / 3

**Não feito.**

**Resolução (Ficha 5, exercício 2):** $P = 40$ N, $\mu_e = 0{,}4$, $\mu_c = 0{,}2$. Como superfície horizontal: $N = P = 40$ N.

- **a)** Sem força aplicada, em repouso: $f_{atrito} = 0$ N (o atrito estático só aparece em reacção a uma força aplicada).
- **b)** Com $F = 6$ N: força necessária para mover $= \mu_e N = 0{,}4 \cdot 40 = 16$ N. Como $6 < 16$, **não se move**; o atrito estático equilibra: $f = 6$ N.
- **c)** Força mínima para iniciar: $F_{min} = \mu_e N = \boxed{16 \text{ N}}$.
- **d)** Velocidade constante após iniciar: $F = \mu_c N = 0{,}2 \cdot 40 = \boxed{8 \text{ N}}$.
- **e)** Com $F = 18$ N (já em movimento): $f_{cinético} = \mu_c N = 8$ N. Aceleração:
$$a = \frac{F - f}{m} = \frac{18 - 8}{40/9{,}8} = \frac{10 \cdot 9{,}8}{40} = \boxed{2{,}45 \text{ m/s}^2}$$

---

## 7. Plano inclinado — demonstração — 0 / 2

**Não feito.**

**Resolução:**

### a) Ângulo $\alpha_0$ em que a caixa começa a deslizar

Na iminência de deslizar, as forças ao longo do plano equilibram-se e o atrito é **estático máximo**:
$$mg\sin\alpha_0 = \mu_e \cdot mg\cos\alpha_0$$
$$\boxed{\tan\alpha_0 = \mu_e} \quad\blacksquare$$

### b) Aceleração para $\alpha > \alpha_0$

Agora a caixa desliza e o atrito é cinético. 2.ª Lei ao longo do plano:
$$ma = mg\sin\alpha - \mu_c \cdot mg\cos\alpha$$
$$\boxed{a = g(\sin\alpha - \mu_c\cos\alpha)} \quad\blacksquare$$

### c) Verificação nos casos extremos

- **$\alpha = 0°$:** $\tan 0 = 0 \Rightarrow \mu_e = 0$ — superfície horizontal; só deslizaria se não houvesse atrito. ✓
 $a = g(0 - \mu_c \cdot 1) = -\mu_c g$ — aceleração negativa, mas como a caixa está em repouso em plano horizontal, não desliza; o resultado só faria sentido se estivesse em movimento. Fisicamente consistente.
- **$\alpha = 90°$:** $\tan 90° = \infty \Rightarrow$ qualquer $\mu_e$ finito falha — superfície vertical, caixa cai. ✓
 $a = g(1 - 0) = g$ — queda livre. ✓

> [!note]
> A professora valoriza explicitamente a verificação dos extremos (ver Ficha 4, exercício 7).

---

## 8. Roda gigante vertical — 0 / 2

**Não feito.**

**Resolução (Ficha 5, exercício 14):** $D = 100$ m, $R = 50$ m, $T = 60$ s, $P_{passageiro} = 882$ N $\Rightarrow m = 90$ kg.

### a) Velocidade escalar

$$v = \frac{2\pi R}{T} = \frac{2\pi \cdot 50}{60} \approx \boxed{5{,}24 \text{ m/s}}$$

### b) Peso aparente no topo e no fundo

Aceleração centrípeta: $a_c = v^2/R = 5{,}24^2/50 \approx 0{,}549$ m/s².

- **Topo** (centrípeta aponta para baixo): $P - N = ma_c \Rightarrow N = m(g - a_c) = 90 \cdot (9{,}8 - 0{,}549) \approx \boxed{833 \text{ N}}$
- **Fundo** (centrípeta aponta para cima): $N - P = ma_c \Rightarrow N = m(g + a_c) = 90 \cdot (9{,}8 + 0{,}549) \approx \boxed{931 \text{ N}}$

### c) Período para peso aparente nulo no topo

$N = 0 \Rightarrow g = a_c = v^2/R \Rightarrow v = \sqrt{gR}$

$$T = \frac{2\pi R}{v} = 2\pi\sqrt{\frac{R}{g}} = 2\pi\sqrt{\frac{50}{9{,}8}} \approx \boxed{14{,}2 \text{ s}}$$

### d) Peso aparente no fundo nessas condições

Agora $a_c = g$, logo:
$$N = m(g + g) = 2mg = 2 \cdot 882 = \boxed{1764 \text{ N}}$$

(ou seja, o **dobro** do peso normal).

-->

---

## Pontos fracos a rever

- **Derivar ↔ integrar (Q3):** Erro conceptual grave — confundiste a direcção da operação. Dado posição, deriva-se para obter velocidade; dado aceleração, integra-se. Ficar com a regra na ponta da língua antes do próximo teste.
- **Integração de constantes (Q2):** $\int c\,dt = ct$, não $ct^2/2$. Também esqueceste sistematicamente as constantes de integração (condições iniciais). Rever Exemplo 12 da Sebenta 1 — o exercício era cópia directa.
- **Leitura atenta dos enunciados (Q5):** $F_1 = 9{,}0$ N $\neq 90$ N. Qualquer valor em Newton num corpo de 2 kg nunca daria 80+ N — verificação de ordens de grandeza resolveria.
- **Ângulos negativos e sinais (Q5):** $-53°$ está **abaixo** do eixo $x$, logo $\sin(-53°) < 0$ e $\cos(-53°) > 0$. Nunca esquecer: no 4.º quadrante, $x > 0$ e $y < 0$.
- **Módulo e direcção quando pedidos (Q5):** O enunciado pediu explicitamente módulo, direcção e sentido — dar só o vector em $\vec{i}, \vec{j}$ é metade da resposta.
- **Gestão de tempo:** começaste bem em Q1 (quase tudo certo), abrandaste em Q2–Q5. Q4 (projéteis) praticamente em branco — esta é a prioridade: Ficha 2 ex. 7, 8 e 9 com decomposição horizontal/vertical explícita.
