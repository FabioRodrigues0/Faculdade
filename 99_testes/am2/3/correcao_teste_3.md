---
tags:
  - tipo/correcao
  - contexto/AM2
disciplina: AM2
teste: "[[teste_am2_3]]"
---

# Correção — Teste 3 AM2

---

## **1.** Classificação de funções ✓ *(1/1)*

a) $f(x,y) = \sqrt{x^2+y^2}$ → **escalar**, $f: \mathbb{R}^2 \to \mathbb{R}$ ✓  
b) $\vec{f}(x,y) = (x-y,\; x+y)$ → **vetorial**, $f: \mathbb{R}^2 \to \mathbb{R}^2$ ✓  
c) $f(x,y,z) = x^2+y^2+z^2$ → **escalar**, $f: \mathbb{R}^3 \to \mathbb{R}$ ✓

> [!note] Correto. Só falta escrever o tipo formal $f: \mathbb{R}^n \to \mathbb{R}^m$ em cada alínea.

---

## **2.** Domínio em $\mathbb{R}^2$ ⚠️ *(parcial)*

### a) $f(x,y) = \arcsin(x+y)$

**Restrição:** $-1 \leq x+y \leq 1$

**Domínio correto:**
$$Df = \{(x,y) \in \mathbb{R}^2 : -1 \leq x+y \leq 1\}$$

Geometricamente: banda diagonal entre as retas $x+y=-1$ e $x+y=1$ (inclusive).

> [!warning] A restrição foi identificada, mas o $Df$ tem de ser expresso como **conjunto de pares $(x,y)$**, não como intervalo 1D. Faltou também o esboço no plano $xy$.

---

### b) $f(x,y) = \dfrac{\ln(y-x)}{x^2+y^2-4}$

**Restrições:**
1. $\ln(y-x)$ definido: $y - x > 0 \Rightarrow y > x$ ✓
2. Denominador $\neq 0$: $x^2+y^2-4 \neq 0 \Rightarrow x^2+y^2 \neq 4$ ✓

**Domínio correto:**
$$Df = \{(x,y) \in \mathbb{R}^2 : y > x \text{ e } x^2+y^2 \neq 4\}$$

Geometricamente: região acima da reta $y=x$, excluindo a circunferência de raio 2.

> [!warning] As duas restrições estão **corretas**. O erro está na expressão do $Df$: escreveste intervalos numéricos $]-\infty,-2[\cup]-2,2[\cup]2,+\infty[$ como se fosse um domínio 1D. O domínio de uma função $f:\mathbb{R}^2\to\mathbb{R}$ é sempre um subconjunto de $\mathbb{R}^2$ — tem de ser descrito com os pares $(x,y)$ e geometricamente no plano. Faltou o esboço.

---

### c) $f(x,y) = \dfrac{1}{\sqrt{x}\cdot\ln(y)}$

**Restrições:**
1. Radicando $> 0$: $x > 0$ ✓
2. Argumento do logaritmo $> 0$: $y > 0$ ✓
3. Denominador $\neq 0$: $\ln(y) \neq 0 \Rightarrow y \neq 1$ ✗ **(faltou)**

**Domínio correto:**
$$Df = \{(x,y) \in \mathbb{R}^2 : x > 0,\; y > 0,\; y \neq 1\}$$

Geometricamente: primeiro quadrante ($x>0$, $y>0$) excluindo a reta horizontal $y=1$.

> [!warning] Identificaste $x>0$ e $y>0$, mas esqueceste que $\ln(y)$ está no **denominador** — tem de ser $\neq 0$, o que elimina $y=1$. Esta é a condição que faltou. O $Df$ também está em notação 1D; deve ser um conjunto 2D.

---

## **3.** Domínio em $\mathbb{R}^3$ ⚠️ *(1.5/2)*

$f(x,y,z) = \sqrt{x^2+y^2+z^2-9}$

**Restrição:** radicando $\geq 0 \Rightarrow x^2+y^2+z^2 \geq 9$

**Domínio correto:**
$$Df = \{(x,y,z) \in \mathbb{R}^3 : x^2+y^2+z^2 \geq 9\}$$

Geometricamente: **exterior e superfície da esfera** de raio 3 centrada na origem em $\mathbb{R}^3$.

> [!warning] O conceito está certo — identificaste que é o exterior com raio 3, e o esboço está correto. O erro é terminológico: em $\mathbb{R}^3$ a figura é uma **esfera** (*sphere*), não um círculo. O círculo existe apenas em $\mathbb{R}^2$. A descrição verbal deve dizer "esfera de raio 3 centrada na origem".

---

## **4.** Limite por substituição ⚠️ *(1/1.5)*

$$\lim_{(x,y)\to(0,3)} \frac{2xy+y^2}{x^2+2y}$$

**Cálculo:** $\dfrac{2(0)(3)+(3)^2}{(0)^2+2(3)} = \dfrac{0+9}{0+6} = \dfrac{9}{6} = \dfrac{3}{2}$ ✓

**Discussão de continuidade (em falta):**

Para verificar continuidade em $(0,3)$ são necessárias 3 condições:
1. $f$ definida em $(0,3)$: denominador $= 0+6 = 6 \neq 0$ → ✓ definida, $f(0,3) = \frac{3}{2}$
2. $\lim_{(x,y)\to(0,3)} f(x,y)$ existe: ✓ (calculado acima $= \frac{3}{2}$)
3. $\lim_{(x,y)\to(0,3)} f(x,y) = f(0,3)$: $\frac{3}{2} = \frac{3}{2}$ ✓

**Conclusão:** $f$ é **contínua** em $(0,3)$.

> [!warning] O limite está correto. Faltou a discussão de continuidade com as 3 condições — este é um erro recorrente. Sempre que a questão diz "discuta a continuidade", verifica as 3 condições explicitamente e conclui.

---

## **5.** Estudo por caminhos ⚠️ *(1.5/2.5)*

$$f(x,y) = \frac{x^2-xy}{x^2+y^2}, \quad (x,y)\neq(0,0)$$

### Família de retas $y=mx$: ✓

$$f(x,mx) = \frac{x^2-x(mx)}{x^2+(mx)^2} = \frac{x^2(1-m)}{x^2(1+m^2)} = \frac{1-m}{1+m^2}$$

Depende de $m$ → **limite não existe** pela família de retas. ✓

### Família de parábolas $y=mx^2$: *(não realizada)*

$$f(x,mx^2) = \frac{x^2-x(mx^2)}{x^2+(mx^2)^2} = \frac{x^2(1-mx)}{x^2(1+m^2x^2)} = \frac{1-mx}{1+m^2x^2} \xrightarrow{x\to 0} 1$$

Ao longo das parábolas o limite seria 1 para qualquer $m$. Mas como as retas já mostram valores diferentes, a conclusão de não existência já estava garantida.

**Conclusão:** $\displaystyle\lim_{(x,y)\to(0,0)} f(x,y)$ **não existe** (comprovado pelas retas).

> [!note] A parte das retas está perfeita. Faltou testar as parábolas — mesmo que não alterem a conclusão neste caso, o enunciado pede as duas famílias. Habituate a testar sempre as duas.

---

## **6.** Limites iterados ✗ *(incompleto)*

$$f(x,y) = \frac{x-2y}{x+2y}$$

### Solução completa:

**a)** $\displaystyle\lim_{x\to 0}\left[\lim_{y\to 0} f(x,y)\right]$

$$\lim_{y\to 0} \frac{x-2y}{x+2y} = \frac{x-0}{x+0} = \frac{x}{x} = 1 \quad (x\neq 0)$$
$$\Rightarrow \lim_{x\to 0} 1 = \boxed{1}$$

**b)** $\displaystyle\lim_{y\to 0}\left[\lim_{x\to 0} f(x,y)\right]$

$$\lim_{x\to 0} \frac{x-2y}{x+2y} = \frac{0-2y}{0+2y} = \frac{-2y}{2y} = -1 \quad (y\neq 0)$$
$$\Rightarrow \lim_{y\to 0} (-1) = \boxed{-1}$$

**Comparação:** $1 \neq -1$ → os limites iterados são diferentes → $\displaystyle\lim_{(x,y)\to(0,0)} f(x,y)$ **não existe**.

> [!warning] Identificaste corretamente os limites internos ($x/x$ e $-2y/2y$) mas paraste a meio. Faltou: completar os limites externos (aplicar o $\lim$ exterior), escrever os valores finais (1 e -1) e concluir explicitamente sobre o limite duplo. Este é o mesmo erro dos testes anteriores — o processo dos limites iterados tem **dois passos**: limite interno primeiro, depois limite externo.

---

## **7.** Continuidade de função por ramos ✗ *(incompleto + erro)*

$$f(x,y) = \begin{cases} \dfrac{x^2y^2}{x^2+y^2} & (x,y)\neq(0,0) \\ 0 & (x,y)=(0,0) \end{cases}$$

### Família de retas $y=mx$: ✓

$$\frac{x^2(mx)^2}{x^2+(mx)^2} = \frac{m^2x^4}{x^2(1+m^2)} = \frac{m^2x^2}{1+m^2} \xrightarrow{x\to 0} 0 \quad \checkmark$$

### Família de parábolas $y=mx^2$: ⚠️ erro de fatorização

**O que fizeste** (errado): $\dfrac{x^2(mx^2)^2}{x^2+(mx^2)^2} = \dfrac{m^2x^6}{x^2(m^2+x^2)} = \dfrac{m^2x^4}{m^2+x^2}$

**Correto:**
$$\frac{x^2(mx^2)^2}{x^2+(mx^2)^2} = \frac{m^2x^6}{x^2+m^2x^4} = \frac{m^2x^6}{x^2(1+m^2x^2)} = \frac{m^2x^4}{1+m^2x^2} \xrightarrow{x\to 0} 0 \quad \checkmark$$

O denominador fatoriza como $x^2(1+m^2x^2)$, não $x^2(m^2+x^2)$. Por coincidência o resultado final foi 0 em ambos os casos, mas o desenvolvimento está errado.

### Condições de continuidade em $(0,0)$: *(em falta)*

1. $f(0,0) = 0$ → definida ✓
2. $\displaystyle\lim_{(x,y)\to(0,0)} f(x,y) = 0$ (verificado pelos caminhos acima) ✓
3. $\lim = f(0,0)$: $0 = 0$ ✓

**Conclusão:** $f$ é **contínua** em $(0,0)$.

> [!warning] Dois problemas: (1) erro de fatorização no denominador das parábolas — $x^2+m^2x^4 = x^2(1+m^2x^2)$, não $x^2(m^2+x^2)$; (2) faltou por completo verificar as 3 condições de continuidade e concluir. Sem a conclusão explícita, a questão fica incompleta mesmo que os caminhos estejam certos.

---

## **8–10.** Derivadas Parciais — *não realizadas*

> [!info] Não realizadas por decisão de não rever ainda este tópico. A incluir no próximo teste.

---

## Resumo

| Q | Tópico | Estado |
|---|--------|--------|
| 1 | Classificação | ✓ |
| 2a | Domínio $\arcsin$ | ⚠️ restrição ok, notação e esboço em falta |
| 2b | Domínio $\ln$ + circunferência | ⚠️ restrições ok, $Df$ em notação errada |
| 2c | Domínio raiz × ln | ✗ faltou $y\neq1$ |
| 3 | Domínio $\mathbb{R}^3$ | ⚠️ conceito ok, "esfera" não "círculo" |
| 4 | Limite + continuidade | ⚠️ limite ok, faltou as 3 condições |
| 5 | Estudo por caminhos | ⚠️ retas ok, faltou parábolas |
| 6 | Limites iterados | ✗ incompleto — faltou limite externo e conclusão |
| 7 | Continuidade por ramos | ✗ erro fatorização + sem conclusão |
| 8–10 | Derivadas parciais | — não realizadas |

### Padrão de erros recorrentes

1. **Notação do domínio 2D** — sempre $Df = \{(x,y)\in\mathbb{R}^2 : \text{condições}\}$, nunca intervalos 1D
2. **Limites iterados** — dois passos: limite interno → valor intermédio → limite externo → valor final → conclusão
3. **Condições de continuidade** — sempre verificar as 3 explicitamente e concluir
4. **Fatorização** — $x^2 + m^2x^4 = x^2(1+m^2x^2)$, não $x^2(m^2+x^2)$
