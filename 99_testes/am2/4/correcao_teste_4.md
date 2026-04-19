---
tags:
  - tipo/correcao
  - contexto/AM2
disciplina: AM2
teste: "[[teste_am2_4]]"
resolucao: "[[Teste_4.pdf]]"
---

# Correção — Teste 4 — AM2

> [!info] Pontuação estimada
> **~5 / 20 valores**
> (Q1: 1 | Q2: 1.5 | Q3: 0.75 | Q4: 0 | Q5: 1.5 | Q6: 0)

---

## 1. Derivadas de $f(x,y) = 2x^3y - x^2 + 3y^4$ — 1 / 3

$$\frac{\partial f}{\partial x} = 6x^2y - 2x \qquad \frac{\partial f}{\partial y} = 2x^3 + 12y^3$$

**∂f/∂x** ⚠️ — Escreveste $6x^2 - 2x$. A estrutura está certa, mas falta o $y$ no primeiro termo: ao derivar $2x^3y$ em relação a $x$, o $y$ é constante e fica como fator — resultado correto é $6x^2y - 2x$.

**∂f/∂y** ✗ — Escreveste $1 + 4y^3$. Os dois termos estão errados:
- $2x^3y \xrightarrow{\partial/\partial y} 2x^3$ (o $x^3$ é constante e fica), não $1$
- $3y^4 \xrightarrow{\partial/\partial y} 12y^3$ (regra da potência: $3 \cdot 4 = 12$), não $4y^3$

---

## 2. Derivadas de $f(x,y) = \ln(x + xy^2)$ — 1.5 / 3

$$\frac{\partial f}{\partial x} = \frac{1+y^2}{x+xy^2} = \frac{1}{x} \qquad \frac{\partial f}{\partial y} = \frac{2xy}{x+xy^2} = \frac{2y}{1+y^2}$$

**∂f/∂x** ⚠️ — O resultado final $\frac{1}{x}$ é correto, mas a passagem intermédia está errada. Não se pode escrever $\frac{1+1}{x+x}$ — isso equivale a substituir $y^2=1$, o que não é válido em geral. O desenvolvimento correto é:
$$\frac{\partial f}{\partial x} = \frac{1+y^2}{x+xy^2} = \frac{1+y^2}{x(1+y^2)} = \frac{1}{x}$$

**∂f/∂y** ✗ — Escreveste $\frac{2y}{y^2}$. O numerador da derivada é $2xy$ e o denominador é $x+xy^2 = x(1+y^2)$. Simplificando:
$$\frac{\partial f}{\partial y} = \frac{2xy}{x(1+y^2)} = \frac{2y}{1+y^2}$$
O $1$ no denominador não pode ser eliminado.

---

## 3. Derivadas de $f(x,y) = \dfrac{\sin(xy)}{x^2+1}$ — 0.75 / 3

$$\frac{\partial f}{\partial x} = \frac{y\cos(xy)(x^2+1) - 2x\sin(xy)}{(x^2+1)^2} \qquad \frac{\partial f}{\partial y} = \frac{x\cos(xy)}{x^2+1}$$

**∂f/∂x** ⚠️ — A estrutura da regra do quociente está correta, mas trataste $\sin(xy)$ como $\sin(x)$. Como o argumento é $xy$ (produto de duas variáveis), tens de aplicar a regra da cadeia:
$$\frac{\partial}{\partial x}\sin(xy) = \cos(xy) \cdot y$$
O $y$ é o fator que falta no teu numerador.

**∂f/∂y** ✗ — Completamente errado. O denominador $x^2+1$ não depende de $y$, por isso não se aplica a regra do quociente — basta derivar o numerador:
$$\frac{\partial f}{\partial y} = \frac{\frac{\partial}{\partial y}\sin(xy)}{x^2+1} = \frac{x\cos(xy)}{x^2+1}$$
Onde $\frac{\partial}{\partial y}\sin(xy) = \cos(xy) \cdot x$ pela regra da cadeia.

---

## 4. Derivadas por definição de $f$ por ramos em $(0,0)$ — 0 / 4

$$f_x(0,0) = \lim_{h\to 0}\frac{f(h,0) - f(0,0)}{h} = \lim_{h\to 0}\frac{\frac{h\cdot 0}{h^2+0^2} - 0}{h} = \lim_{h\to 0}\frac{0}{h} = 0$$

$$f_y(0,0) = \lim_{k\to 0}\frac{f(0,k) - f(0,0)}{k} = \lim_{k\to 0}\frac{\frac{0\cdot k}{0^2+k^2} - 0}{k} = \lim_{k\to 0}\frac{0}{k} = 0$$

✗ — Usaste a regra do quociente para derivar diretamente, o que é **inválido**. Em funções por ramos, não se pode usar as regras de derivação no ponto de transição (aqui $(0,0)$) — a função muda de ramo nesse ponto, logo é obrigatório usar a **definição via limite** (quociente incremental). Além disso, o que computaste não corresponde sequer à função original $\frac{xy}{x^2+y^2}$ — parece que derivaste $\frac{x}{x^2}$ e $\frac{y}{y^2}$ separadamente, o que está errado.

A resposta correta é $f_x(0,0) = 0$ e $f_y(0,0) = 0$, calculados pelo limite acima.

---

## 5. Quociente incremental: $f_x(2,1)$ para $f(x,y) = x^2 + 2xy$ — 1.5 / 3

$$f_x(2,1) = \lim_{h\to 0}\frac{f(2+h,\,1) - f(2,1)}{h}$$

$$= \lim_{h\to 0}\frac{(2+h)^2 + 2(2+h)(1) - (4 + 4)}{h} = \lim_{h\to 0}\frac{4+4h+h^2+4+2h-8}{h} = \lim_{h\to 0}\frac{6h+h^2}{h} = \lim_{h\to 0}(6+h) = 6$$

⚠️ — O valor final $f_x(2,1) = 6$ está correto, mas o método não. A questão pede explicitamente o **quociente incremental** (processo com o limite acima). Derivares diretamente ($2x + 2y \to 6$) dá a resposta certa mas não demonstra o que foi pedido — numa correção real, perdias pontos pelo processo.

Nota: escreveste também $\frac{\partial f}{\partial y} = 1$ que não foi pedido e está errado ($\frac{\partial f}{\partial y} = 2x = 4$ em $(2,1)$).

---

## 6. Derivadas de $f(x,y) = \sqrt{x^2+y^2}$ e interpretação — 0 / 4

$$\frac{\partial f}{\partial x} = \frac{x}{\sqrt{x^2+y^2}} \quad\Rightarrow\quad f_x(3,4) = \frac{3}{\sqrt{25}} = \frac{3}{5}$$

$$\frac{\partial f}{\partial y} = \frac{y}{\sqrt{x^2+y^2}} \quad\Rightarrow\quad f_y(3,4) = \frac{4}{\sqrt{25}} = \frac{4}{5}$$

**a)** ✗ — Escreveste $\frac{\partial f}{\partial x} = 2x$ e $\frac{\partial f}{\partial y} = 2y$, que são as derivadas de $x^2+y^2$, não de $\sqrt{x^2+y^2}$. Tens de aplicar a regra da cadeia:
$$\frac{\partial}{\partial x}\sqrt{x^2+y^2} = \frac{1}{2\sqrt{x^2+y^2}} \cdot 2x = \frac{x}{\sqrt{x^2+y^2}}$$

**b)** Não feito. O significado geométrico: $f_x(3,4) = \frac{3}{5}$ é a inclinação da superfície $z=\sqrt{x^2+y^2}$ na direção de $x$ no ponto $(3,4)$ — ou seja, quando $x$ aumenta 1 unidade (com $y$ fixo em 4), $f$ aumenta $\frac{3}{5}$ unidades.

**c)** Não feito. Como $|f_y(3,4)| = \frac{4}{5} > |f_x(3,4)| = \frac{3}{5}$, a variável $y$ tem maior influência na variação de $f$ no ponto $(3,4)$.

---

## Pontos fracos a rever

- **Regra da cadeia em funções compostas:** $\sin(xy)$ deriva como $\cos(xy) \cdot (xy)' = y\cos(xy)$ em relação a $x$, e $x\cos(xy)$ em relação a $y$ — o argumento composto nunca pode ser ignorado
- **Derivada de raiz quadrada:** $(\sqrt{u})' = \frac{u'}{2\sqrt{u}}$ — nunca calcular a derivada de $u$ e ignorar o $\frac{1}{2\sqrt{u}}$
- **Definição de derivada parcial em funções por ramos:** obrigatório usar o limite, não as regras diretas — erro grave que anula os 4 valores da Q4
- **Quociente incremental:** o processo completo com o limite é o que é avaliado — a resposta correta por atalho não chega
- **Coeficientes nas potências:** $\frac{d}{dy}(3y^4) = 12y^3$, não $4y^3$ — atenção ao coeficiente original
