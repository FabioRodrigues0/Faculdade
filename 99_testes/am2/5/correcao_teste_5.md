---
tags:
  - tipo/correcao
  - contexto/AM2
disciplina: AM2
teste: "[[teste_am2_5]]"
resolucao: "[[Teste_5.pdf]]"
---

# Correção — Teste 5 — AM2

> [!info] Pontuação estimada
> **~10.5 / 20 valores**
> (Q1: 1 | Q2: 2 | Q3: 0 | Q4: 0 | Q5: 3 | Q6: 1.5 | Q7: 2 | Q8: 1 | Q9: 0)

---

## 1. Domínio com raiz e denominador — 1 / 2 ⚠️

Condições identificadas corretamente:
- $x + y \geq 0$ ✓
- $x^2 - 1 \neq 0 \Rightarrow x \neq \pm 1$ ✓

**Erro na notação:** o domínio foi escrito com $\cup$ (ou lógico), mas a condição é de interseção. As duas restrições têm de ser satisfeitas **simultaneamente**:

$$D_f = \{(x,y) \in \mathbb{R}^2 \mid x + y \geq 0 \;\wedge\; x \neq 1 \;\wedge\; x \neq -1\}$$

**Esboço incompleto:** apenas a região $x > 1$ foi representada. O domínio correto é o semiplano $x + y \geq 0$ (região acima da reta $y = -x$) com as duas retas verticais $x = 1$ e $x = -1$ excluídas — existem três faixas: $x < -1$, $-1 < x < 1$, e $x > 1$, todas válidas dentro do semiplano.

---

## 2. Domínio — elipse — 2 / 2 ✓

**a)** $16 - 4x^2 - y^2 \geq 0 \Rightarrow 4x^2 + y^2 \leq 16$ ✓

$$D_f = \{(x,y) \in \mathbb{R}^2 \mid 4x^2 + y^2 \leq 16\}$$

**b)** Esboço correto — elipse com semieixos $a = 2$ (eixo $x$) e $b = 4$ (eixo $y$), incluindo fronteira ✓

---

## 3. Domínio — logaritmo — 0 / 2 ✗

Não feito.

**Solução:** $f(x,y) = \ln(y - x^2)$ exige argumento $> 0$:

$$y - x^2 > 0 \Rightarrow y > x^2$$

$$D_f = \{(x,y) \in \mathbb{R}^2 \mid y > x^2\}$$

Esboço: região **acima** da parábola $y = x^2$ (fronteira excluída — linha tracejada).

---

## 4. Limite por substituição e continuidade — 0 / 2 ✗

**Erro de método:** foi aplicada a família $y = mx$ (para limites na origem), mas o limite é em $(2, 1)$. A reta $y = mx$ passa sempre pela origem, não por $(2,1)$.

Para uma função racional onde o denominador **não se anula** no ponto, basta substituir diretamente:

$$\lim_{(x,y)\to(2,1)} \frac{x^2 + 3y}{x - y + 1} = \frac{4 + 3}{2 - 1 + 1} = \frac{7}{2}$$

**Continuidade — 3 condições:**
1. $f(2,1)$ está definida: denominador $= 2 \neq 0$ ✓
2. $\lim_{(x,y)\to(2,1)} f(x,y) = \dfrac{7}{2}$ ✓
3. $\lim = f(2,1) = \dfrac{7}{2}$ ✓ $\Rightarrow$ $f$ é contínua em $(2,1)$

> [!important] Quando usar o teste dos caminhos?
> Só em pontos **problemáticos** onde o denominador se anula ou a função é por ramos. Quando o denominador $\neq 0$ no ponto, a função racional é contínua e o limite é o valor da função — sem caminhos.

---

## 5. Teste dos caminhos — 3 / 3 ✓

**a) Família de retas** $y = mx$:

$$\frac{x^2(mx)}{x^4 + (mx)^2} = \frac{mx^3}{x^4 + m^2x^2} = \frac{mx}{x^2 + m^2} \xrightarrow{x \to 0} 0$$

**b) Família de parábolas** $y = mx^2$:

$$\frac{x^2(mx^2)}{x^4 + (mx^2)^2} = \frac{mx^4}{x^4 + m^2x^4} = \frac{m}{1 + m^2}$$

Resultado depende de $m$ $\Rightarrow$ **o limite não existe** ✓

Conclusão correta e explícita. Bom progresso — em testes anteriores as retas ou as parábolas falhavam; aqui ambas foram feitas corretamente.

---

## 6. Continuidade de função por ramos — 1.5 / 2 ⚠️

O cálculo está correto:
- Ao longo de $y = mx$: $\dfrac{3xm}{1+m^2} \to 0$ ✓
- Ao longo de $y = mx^2$: $\dfrac{3x^2m}{1+m^2x^2} \to 0$ ✓

**Problema:** a conclusão foi informal. A professora exige as **3 condições de continuidade** explicitamente:

1. $f(0,0) = 0$ — definida no ponto ✓
2. $\lim_{(x,y)\to(0,0)} f(x,y) = 0$ — verificado pelos caminhos ✓
3. $\lim = f(0,0) = 0$ ✓ $\Rightarrow$ $f$ é contínua em $(0,0)$

Sem enumerar as 3 condições perde-se sempre 0.5 val neste tipo de questão.

---

## 7. Limites iterados — 2 / 2 ✓

**a)** $\displaystyle\lim_{x \to 0}\!\left[\lim_{y \to 0} \frac{x^2 - y}{x^2 + y}\right] = \lim_{x \to 0} \frac{x^2}{x^2} = 1$ ✓

**b)** $\displaystyle\lim_{y \to 0}\!\left[\lim_{x \to 0} \frac{x^2 - y}{x^2 + y}\right] = \lim_{y \to 0} \frac{-y}{y} = -1$ ✓

Limites diferentes $\Rightarrow$ limite duplo não existe ✓

---

## 8. Derivadas parciais — 1 / 3 ⚠️✗

**a)** $f(x,y) = 2x^3y^2 - x + 4y$

$\dfrac{\partial f}{\partial x}$: a resolução indica $6x^2 \cdot 2y - 1$, o que sugere que $y^2$ foi derivado como $2y$. Ao calcular $\partial f / \partial x$, **$y$ é constante** — $y^2$ não se deriva:

$$\frac{\partial f}{\partial x} = 6x^2y^2 - 1 \qquad \frac{\partial f}{\partial y} = 4x^3y + 4$$

Este erro é o mesmo do Teste 4 (derivar a outra variável quando se devia manter constante).

**b)** $f(x,y) = e^{x^2 + y}$

$$\frac{\partial f}{\partial x} = 2x \cdot e^{x^2+y} \qquad \frac{\partial f}{\partial y} = e^{x^2+y}$$

$\partial f / \partial x$ escrita como $e^{2x}$ (expoente incompleto) e $\partial f / \partial y$ como $e$ (sem expoente) — incompletos. ⚠️

**c)** $f(x,y) = x\sin(y) + y^2\ln(x)$

Respostas: $\partial f/\partial x = \cos(y) + 1/x$ ✗ e $\partial f/\partial y = \cos(y) + 2y$ ✗

Correto:
$$\frac{\partial f}{\partial x} = \sin(y) + \frac{y^2}{x} \qquad \frac{\partial f}{\partial y} = x\cos(y) + 2y\ln(x)$$

Erros: $\sin(y)$ foi derivado como $\cos(y)$ (trata $y$ como variável quando devia ser constante em $\partial/\partial x$); faltou $y^2$ em $y^2/x$; faltou o $x$ em $x\cos(y)$ e o $\ln(x)$ em $2y\ln(x)$.

---

## 9. Quociente incremental — 0 / 2 ✗

Não feito.

**Solução:** para funções por ramos em $(0,0)$, usar sempre a definição:

$$\frac{\partial f}{\partial x}(0,0) = \lim_{h \to 0} \frac{f(h, 0) - f(0,0)}{h}$$

Como $(h, 0) \neq (0,0)$: $f(h, 0) = \dfrac{h^2 \cdot 0}{h^2 + 0} = 0$

$$\frac{\partial f}{\partial x}(0,0) = \lim_{h \to 0} \frac{0 - 0}{h} = 0$$

---

## Pontos fracos a rever

- **Notação do domínio (operador lógico):** persistente — as condições ligam-se com $\wedge$ (E), nunca com $\cup$ (OU); Q1 perdeu pontos por isto
- **Limite por substituição vs teste dos caminhos:** erro novo em Q4 — quando o denominador $\neq 0$ no ponto, não há caminhos; só substituição direta
- **3 condições de continuidade:** persistente desde teste 2 — sem enumerar as 3 condições perde-se 0.5 val mesmo com cálculo certo (Q6)
- **Derivadas parciais — manter constante a outra variável:** persistente desde teste 4 — em $\partial f/\partial x$ o $y$ é constante e nunca se deriva; afetou Q8a e Q8c
- **Quociente incremental em funções por ramos:** Q9 não feita pelo 2.º teste consecutivo — é obrigatório usar a definição via limite
