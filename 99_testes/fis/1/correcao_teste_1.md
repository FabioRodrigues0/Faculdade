---
tags:
  - tipo/correcao
  - contexto/FIS
disciplina: FIS
teste: "[[teste_fis_1]]"
resolucao: "[[Test_1]]"
---

# Correção — Teste 1 — FIS

> [!info] Pontuação estimada
> **~7 / 20 valores**
> (Q1: 2.5 | Q2: 1.5 | Q3: 2.5 | Q4: 0.5 | Q5: 0 | Q6: 0)

---

## 1. Automóvel $x = 2{,}40t^2 - 0{,}120t^3$ — 2.5 / 3.5

**a) Velocidade média** ✓

$$V_m = \frac{x(10) - x(0)}{10 - 0} = \frac{(240 - 120) - 0}{10} = 12\ \text{m/s}$$

Correto.

**b) Velocidade instantânea** ✓

$v(t) = 4{,}80t - 0{,}240t^2$ está correto. Os três valores calculados (0, 18, 24 m/s) estão corretos.

**c) Quando regressa ao repouso** ✗ — Não feito.

A solução exige igualar $v(t) = 0$:

$$4{,}80t - 0{,}240t^2 = 0 \Rightarrow t(4{,}80 - 0{,}240t) = 0$$

$$t = 0\ \text{s}\ \text{(partida)}\ \text{ou}\ t = \frac{4{,}80}{0{,}240} = \boxed{20\ \text{s}}$$

---

## 2. Aceleração $a = 1{,}5t - 0{,}12t^2$ — 1.5 / 3

**a) $v(t)$** ✓ (mas identificada erroneamente como alínea c)

$$v(t) = \int a\, dt = \frac{1{,}5t^2}{2} - \frac{0{,}12t^3}{3} = 0{,}75t^2 - 0{,}04t^3$$

Fórmula correta.

**b) Velocidade máxima** ✗ — Não feito.

A velocidade é máxima quando $a = 0$:

$$1{,}5t - 0{,}12t^2 = 0 \Rightarrow t(1{,}5 - 0{,}12t) = 0 \Rightarrow t = 12{,}5\ \text{s}$$

$$v_{max} = 0{,}75(12{,}5)^2 - 0{,}04(12{,}5)^3 = 117{,}2 - 78{,}1 \approx \boxed{39{,}1\ \text{m/s}}$$

**c) $x(20)$** ⚠️ — $x(t)$ derivada corretamente mas o valor em $t = 20$ s não foi calculado.

$$x(t) = 0{,}25t^3 - 0{,}01t^4$$

$$x(20) = 0{,}25(8000) - 0{,}01(160000) = 2000 - 1600 = \boxed{400\ \text{m}}$$

> [!warning] Atenção à organização
> As alíneas a), b), c) estavam todas em branco e o trabalho estava sob c). Verificar se a questão foi respondida por partes ou toda junta.

---

## 3. Partícula 3D — 2.5 / 3.5

**a) Velocidade média** ⚠️ — Método correto, pequeno erro aritmético final.

$$\vec{r}(5) = -65\vec{i} + 16{,}7\vec{j} - 32{,}5\vec{k} \quad \checkmark$$
$$\vec{r}(2) = -8\vec{i} + 9{,}8\vec{j} - 5{,}2\vec{k} \quad \checkmark$$

$$\vec{v}_m = \frac{\vec{r}(5) - \vec{r}(2)}{3} = \frac{-57\vec{i} + 6{,}9\vec{j} - 27{,}3\vec{k}}{3}$$

O resultado correto é $\vec{v}_m = -19\vec{i} + 2{,}3\vec{j} - 9{,}1\vec{k}\ \text{m/s}$.  
O aluno obteve $-9{,}7\vec{k}$ — erro: $-27{,}3 \div 3 = -9{,}1$, não $-9{,}7$.

**b) $\vec{v}(t)$** ✓

$$\vec{v}(t) = (2{,}0 - 6{,}0t)\vec{i} + 2{,}3\vec{j} - 2{,}6t\vec{k} \quad \checkmark$$

**c) $\vec{v}(5)$** ✓

$$\vec{v}(5) = -28\vec{i} + 2{,}3\vec{j} - 13\vec{k}\ \text{m/s} \quad \checkmark$$

**d) Distância à origem e velocidade escalar** ✗ — Não feito.

$$d = |\vec{r}(5)| = \sqrt{65^2 + 16{,}7^2 + 32{,}5^2} = \sqrt{4225 + 278{,}9 + 1056{,}3} \approx \boxed{74{,}6\ \text{m}}$$

$$v = |\vec{v}(5)| = \sqrt{28^2 + 2{,}3^2 + 13^2} = \sqrt{784 + 5{,}3 + 169} \approx \boxed{31{,}0\ \text{m/s}}$$

---

## 4. Helicóptero a 300 m — 0.5 / 4

> [!important] Erro conceptual grave

**a) Tempo de queda** ✗

O aluno usou $v = \Delta x / \Delta t$ como se fosse MRU na vertical: $60 = 300/t \Rightarrow t = 5$ s. **Isto está errado.**

A bomba cai sob o efeito da gravidade (MRUV vertical), com $v_{y0} = 0$:

$$y = \frac{1}{2}g t^2 \Rightarrow 300 = \frac{1}{2}(9{,}8)t^2 \Rightarrow t = \sqrt{\frac{600}{9{,}8}} \approx \boxed{7{,}82\ \text{s}}$$

**b) Distância horizontal** ✗

Usando o tempo correto: $x = v_x \cdot t = 60 \times 7{,}82 \approx \boxed{469\ \text{m}}$ (o aluno colocou 300 m).

**c) Componentes da velocidade no impacto** ✗

$$v_x = 60\ \text{m/s} \quad \checkmark\ \text{(constante)}$$
$$v_y = -g \cdot t = -9{,}8 \times 7{,}82 \approx \boxed{-76{,}6\ \text{m/s}}$$

O aluno respondeu "0", o que está errado — a componente vertical cresce continuamente durante a queda.

**d)** Não feito.

**e)** O helicóptero mantém-se diretamente acima do ponto de largada horizontalmente, a $x = 469$ m da posição de largada e a 300 m de altitude. Não desenvolvido corretamente.

---

## 5. Sistema de dois blocos — 0 / 3

**a)** O aluno reconheceu não saber resolver e escreveu "Não sei, mas teria que calcular $\vec{F}_A$ e $\vec{F}_B$". Intuição parcial mas sem desenvolvimento.

**b) e c)** Não feitos.

**Solução:**

a) $a = \frac{F}{m_A + m_B} = \frac{30}{4{,}0 + 6{,}0} = \boxed{3{,}0\ \text{m/s}^2}$

b) Tensão no fio (força sobre bloco A): $T = m_A \cdot a = 4{,}0 \times 3{,}0 = \boxed{12\ \text{N}}$

c) Diagrama: sobre A, apenas T para a direita; sobre B, F=30 N para a direita e T=12 N para a esquerda.

---

## 6. Máquina de Atwood (15 kg / 28 kg) — 0 / 3

Todas as alíneas em branco.

**Solução:**

a) O lado de 28 kg desce, o de 15 kg sobe (maior massa domina).

b) $a = \dfrac{(m_2 - m_1)}{m_2 + m_1}\, g = \dfrac{28 - 15}{28 + 15} \times 9{,}8 = \dfrac{13}{43} \times 9{,}8 \approx \boxed{2{,}96\ \text{m/s}^2}$

c) $T = \dfrac{2\, m_1 m_2}{m_1 + m_2}\, g = \dfrac{2 \times 15 \times 28}{43} \times 9{,}8 \approx \boxed{191\ \text{N}}$

---

## Pontos fracos a rever

- **Queda livre vs. MRU vertical:** O erro mais grave do teste — confundir a velocidade horizontal do helicóptero com movimento vertical. Na queda de projéteis, o eixo vertical é sempre MRUV com $a = -g$; a velocidade horizontal não interfere.
- **Questões incompletas:** 1c, 2b, 2c(valor), 3d, 5 e 6 ficaram por fazer — a maior parte das perdas de pontos vem de questões não terminadas, não de erros conceptuais.
- **Dinâmica (N2 e roldanas):** Não tentado em nenhuma das questões 5 e 6. Rever a abordagem de sistemas ligados e máquina de Atwood.
- **Organização das alíneas:** Na questão 2, o trabalho foi feito mas mal identificado. Isto pode ser penalizado num teste real.
