---
tags:
  - tipo/correcao
  - contexto/FIS
disciplina: FIS
teste: "[[teste_fis_6]]"
resolucao: "[[Test-6]]"
---

# Correção — Teste 6 — FIS

> [!info] Pontuação estimada (âmbito do 1.º teste — Fichas 1 a 4)
> **~4,8 / 17 valores** (equivalente a ~5,7 / 20)
> (Q1: 2,5 | Q2: 1,7 | Q3: 0,3 | Q4: 0 | Q5: 0,3)
>
> [!note] Ajuste de âmbito
> A Q6 original (roda gigante) pertencia à Ficha 5 e foi **removida** por estar fora do âmbito do 1.º teste. Cotação total reajustada de 20 para 17 val.

---

## 1. Cinemática 1D — Posição cúbica — 2,5 / 2,5

### a) ✓ Velocidade média entre 0 s e 10 s

$$v_m = \frac{x(10) - x(0)}{10} = \frac{2{,}40(10)^2 - 0{,}120(10)^3}{10} = \frac{240 - 120}{10} = 12\ \text{m/s}$$

Correto.

### b) ✓ Velocidade nos instantes 0 s, 5 s e 10 s

$$v(t) = \frac{dx}{dt} = 4{,}80t - 0{,}36t^2$$

- $v(0) = 0$ m/s ✓
- $v(5) = 24 - 9 = 15$ m/s ✓
- $v(10) = 48 - 36 = 12$ m/s ✓

### c) ✓ Tempo até regressar ao repouso

$$v = 0 \Rightarrow t(4{,}80 - 0{,}36t) = 0 \Rightarrow t = 0\ \text{s}\ \text{ou}\ t = \frac{4{,}80}{0{,}36} \approx 13{,}3\ \text{s}$$

Correto — identificou ambas as soluções e descartou $t = 0$ s corretamente.

---

## 2. Cinemática 1D — Integração de aceleração — 1,7 / 2,5

### a) ✓ Expressão de $v(t)$

$$v(t) = \int (1{,}5t - 0{,}12t^2)\,dt = 0{,}75t^2 - 0{,}04t^3\ \text{m/s}$$

Correto, com condições iniciais $v(0) = 0$ implicitamente respeitadas.

### b) ✗ Velocidade máxima — Não feito

**Solução:**
A velocidade é máxima quando $a(t) = 0$:
$$1{,}5t - 0{,}12t^2 = 0 \Rightarrow t(1{,}5 - 0{,}12t) = 0 \Rightarrow t = 12{,}5\ \text{s}$$

$$v_{max} = v(12{,}5) = 0{,}75(12{,}5)^2 - 0{,}04(12{,}5)^3 = 117{,}2 - 78{,}1 \approx 39{,}1\ \text{m/s}$$

### c) ✓ Posição em $t = 20$ s

$$x(t) = \int v(t)\,dt = 0{,}25t^3 - 0{,}01t^4$$

$$x(20) = 0{,}25(8000) - 0{,}01(160000) = 2000 - 1600 = 400\ \text{m}$$

Correto.

---

## 3. Projéteis — Helicóptero — 0,3 / 4

### a) ⚠️ Tempo de queda — Método correto, não terminado

O aluno escreveu corretamente:
$$0 = 300 - 4{,}9t^2 \Rightarrow 0 = 300 - t(4{,}9t)$$

... mas não concluiu. A solução é:

$$t = \sqrt{\frac{300}{4{,}9}} = \sqrt{61{,}22} \approx 7{,}82\ \text{s}$$

### b) ✗ Distância horizontal — Não feito

$$x = v_x \cdot t = 60 \times 7{,}82 \approx 469\ \text{m}$$

### c) ✗ Componentes da velocidade — Não feito

$$v_x = 60\ \text{m/s}\ \text{(constante)}$$
$$v_y = -g \cdot t = -9{,}8 \times 7{,}82 \approx -76{,}6\ \text{m/s}$$

### d) ✗ Gráficos $x(t)$, $y(t)$, $v_x(t)$, $v_y(t)$ — Não feito

- $x(t)$: reta com declive positivo (MRU horizontal)
- $y(t)$: parábola decrescente (MRUV vertical)
- $v_x(t)$: constante ($= 60$ m/s)
- $v_y(t)$: reta decrescente ($= -9{,}8t$)

### e) ✗ Posição do helicóptero — Não feito

O helicóptero continua em voo horizontal, portanto ao instante do impacto está a $\approx 469$ m da posição inicial, ainda a $300$ m de altitude — diretamente acima do ponto de impacto.

---

## 4. Dinâmica — Elevador — 0 / 5

Questão não feita.

**Solução completa:**

Massa do rapaz: $m = \frac{550}{9{,}8} \approx 56{,}1\ \text{kg}$; Massa total: $M = 850\ \text{kg}$

**a) Balança indica 450 N:**
$$N - P = ma \Rightarrow 450 - 550 = 56{,}1 \cdot a \Rightarrow a \approx -1{,}78\ \text{m/s}^2\ \text{(para baixo)}$$
$$T = M(g + a) = 850 \times (9{,}8 - 1{,}78) \approx 6817\ \text{N}$$

**b) Balança indica 670 N:**
$$670 - 550 = 56{,}1 \cdot a \Rightarrow a \approx +2{,}14\ \text{m/s}^2\ \text{(para cima)}$$
$$T = 850 \times (9{,}8 + 2{,}14) \approx 10\ 149\ \text{N}$$

**c) Balança indica 0 N:**
$$N = 0 \Rightarrow a = -g = -9{,}8\ \text{m/s}^2\ \text{(queda livre)}$$
O cabo partiu ou o elevador está em queda livre — o rapaz tem razões para se preocupar, pois a aceleração descendente é igual a $g$.
$$T = 850 \times (9{,}8 - 9{,}8) = 0\ \text{N}$$

---

## 5. Estática — Máquina de Atwood — 0,3 / 3

### a) ⚠️ Aceleração — Fórmula correta, massas erradas

O aluno aplicou a fórmula de Atwood corretamente:
$$a = \frac{m_2 - m_1}{m_2 + m_1} \cdot g$$

Mas usou $m_1 = 15\ \text{kg}$ e $m_2 = 10\ \text{kg}$ em vez de $m_2 = 28\ \text{kg}$.

**Solução correta:**
$$a = \frac{28 - 15}{28 + 15} \times 9{,}8 = \frac{13}{43} \times 9{,}8 \approx 2{,}96\ \text{m/s}^2$$

O bloco de $28\ \text{kg}$ desce, o de $15\ \text{kg}$ sobe.

### b) ✗ Tensão no cabo — Não feito

$$T = \frac{2 \cdot m_1 \cdot m_2}{m_1 + m_2} \cdot g = \frac{2 \times 15 \times 28}{43} \times 9{,}8 \approx 191\ \text{N}$$

---

<!-- Q6 removida — pertence à Ficha 5 (fora do âmbito do 1.º teste).

## 6. Movimento circular — Roda gigante — 0 / 3

Questão não feita.

**Solução completa:**

$R = 50\ \text{m}$, $T = 60\ \text{s}$, $m = \frac{882}{9{,}8} = 90\ \text{kg}$

**a)** $v = \dfrac{2\pi R}{T} = \dfrac{2\pi \times 50}{60} \approx 5{,}24\ \text{m/s}$

**b)** $a_c = \dfrac{v^2}{R} = \dfrac{(5{,}24)^2}{50} \approx 0{,}549\ \text{m/s}^2$

- Topo: $N = m(g - a_c) = 90 \times 9{,}251 \approx 832\ \text{N}$
- Fundo: $N = m(g + a_c) = 90 \times 10{,}349 \approx 931\ \text{N}$

**c)** Peso aparente nulo no topo: $mg = m\dfrac{v^2}{R} \Rightarrow g = \dfrac{4\pi^2 R}{T^2}$
$$T = 2\pi\sqrt{\frac{R}{g}} = 2\pi\sqrt{\frac{50}{9{,}8}} \approx 14{,}2\ \text{s}$$

**d)** Com $T = 14{,}2$ s, $a_c = g$:
$$N_{fundo} = m(g + a_c) = m \cdot 2g = 2 \times 882 = 1764\ \text{N}$$

-->

---

## Pontos fracos a rever

- **Projéteis (erro persistente — 5.º teste consecutivo):** Q3 iniciada mas abandonada. O aluno sabe montar a equação $y = 300 - 4{,}9t^2$ mas não extrai $t$. Resolver $t = \sqrt{300/4{,}9}$ é aritmética direta. Não há desculpa para deixar em branco após chegar à equação correta.
- **Elevador / Dinâmica N2 (Q4):** Completamente em branco, apesar de ser exercício cópia direta da Ficha 4 ex. 11. Este é o exercício mais cotado do teste (5 val) e foi ignorado.
- **Massas erradas em Atwood (Q5a):** Usou $m_2 = 10\ \text{kg}$ em vez de $28\ \text{kg}$. Confirmar sempre os dados do enunciado antes de aplicar a fórmula.
- **Quase metade do teste em branco (Q4 + Q5b):** 8 valores perdidos dentro do âmbito. Todos estes exercícios são cópias diretas das fichas 1–4.
