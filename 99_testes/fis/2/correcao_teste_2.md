---
tags:
  - tipo/correcao
  - contexto/FIS
disciplina: FIS
teste: "[[teste_fis_2]]"
resolucao: "[[Test_2]]"
---

# Correção — Teste 2 — FIS

> [!warning] Correção parcial
> O aluno só fez o início — Q1 parcialmente e Q2a. Q2b/c e Q3–Q6 não foram tentadas.

> [!info] Pontuação estimada (do que foi feito)
> **~1 / 20 valores**
> (Q1: 0.5 | Q2: 0.5 | Q3–Q6: não feitas)

---

## 1. Balão de ar quente — 0.5 / 4

> [!important] Erro conceptual repetido: gravidade ignorada após o lançamento

O aluno identificou corretamente $v_0 = 5\ \text{m/s}$ e $g = 9{,}8\ \text{m/s}^2$, mas depois escreveu:

$$x = v_0 t + \tfrac{1}{2}(0)t^2 = 5t$$

Dois erros:
1. **Gravidade ignorada** — definiu $a = 0$ em vez de $a = -g = -9{,}8\ \text{m/s}^2$. Após o saco ser largado, a única força que actua é o peso.
2. **Posição inicial errada** — usou $x_0 = 0$ em vez de $x_0 = 40\ \text{m}$ (o saco é largado a 40 m do solo).

**Equação correcta** (sentido positivo para cima, origem no solo):

$$x(t) = 40 + 5t - \tfrac{1}{2}(9{,}8)t^2 = 40 + 5t - 4{,}9t^2$$

**a)** ✗

$$x(0{,}25) = 40 + 5(0{,}25) - 4{,}9(0{,}25)^2 = 40 + 1{,}25 - 0{,}31 \approx \boxed{40{,}9\ \text{m}}$$
$$x(1{,}0) = 40 + 5 - 4{,}9 = \boxed{40{,}1\ \text{m}}$$

O aluno obteve 1,25 m e 5 m — valores que fariam sentido se o saco fosse lançado do solo sem gravidade.

**b)** ✗ — Usou MRU: $40/5 = 8\ \text{s}$.

O correcto é resolver $x(t) = 0$:
$$40 + 5t - 4{,}9t^2 = 0 \Rightarrow t = \frac{-5 - \sqrt{25 + 4(4{,}9)(40)}}{-9{,}8} \approx \boxed{3{,}54\ \text{s}}$$

(raiz positiva; a raiz negativa é descartada)

**c)** ✗ — Resposta "V(0) = 40" não faz sentido dimensional nem conceptual.

$$v(t) = v_0 - gt = 5 - 9{,}8t$$
$$v(3{,}54) = 5 - 9{,}8(3{,}54) \approx \boxed{-29{,}7\ \text{m/s}}$$

(sinal negativo → sentido descendente, como esperado)

**d)** Não feito.

Altitude máxima quando $v = 0$: $t_{max} = 5/9{,}8 \approx 0{,}51\ \text{s}$

$$x_{max} = 40 + 5(0{,}51) - 4{,}9(0{,}51)^2 \approx \boxed{41{,}3\ \text{m}}$$

**e)** Não feito.

---

## 2. Partícula com $v = 3{,}0 + 0{,}10t^2$ — 0.5 / 2.5

**a)** ✓

$$a_m = \frac{v(5) - v(0)}{5 - 0} = \frac{(3{,}0 + 0{,}10 \times 25) - 3{,}0}{5} = \frac{2{,}5}{5} = \boxed{0{,}5\ \text{m/s}^2}$$

Correto.

**b)** Não feito.

$a(t) = \dfrac{dv}{dt} = 0{,}20t$

$a(0) = 0\ \text{m/s}^2$; $\quad a(5) = 1{,}0\ \text{m/s}^2$

**c)** Não feito.

$v(t)$: parábola crescente, $v(0) = 3{,}0\ \text{m/s}$, $v(5) = 5{,}5\ \text{m/s}$.  
$a(t)$: reta crescente com origem em 0, $a(5) = 1{,}0\ \text{m/s}^2$.

---

## 3 a 6 — Não feitas

Questões 3 (Pássaro 2D), 4 (Projétil), 5 (Elevador) e 6 (Trenós) não foram tentadas.

---

## Pontos fracos a rever

- **Gravidade após lançamento (erro persistente — 2.º teste consecutivo):** Tanto no Teste 1 (helicóptero) como agora no Teste 2 (balão), o aluno ignora ou mal aplica $g$ depois de um objecto ser largado. Esta é a raiz de praticamente todos os erros de cinemática. Regra: assim que um objecto é largado (sem motor), $a = -g$ verticalmente — sempre.
- **Posição inicial:** Ao definir o referencial, verificar sempre se $x_0 = 0$ ou se o objecto parte de outra altura.
- **Gestão do tempo no teste:** Q3–Q6 ficaram completamente em branco por falta de tempo. Considerar começar pelas questões de dinâmica/roldanas (que têm mais valor) antes de completar todos os detalhes das questões de cinemática.
