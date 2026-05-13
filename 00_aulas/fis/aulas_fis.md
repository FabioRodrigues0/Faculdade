%%cb:1 c:1%%
# Aula 06/03/2026
%%/cb%%

%%cb:1.1 c:2 label:nota%%
> [!info] Datas de Avaliação
>
> - 2º Teste: 24 de Abril
> - Exame: 1 de Julho
%%/cb%%

%%cb:1.2 c:2%%
## Grandezas Físicas e Unidades
> [!note]
> Na maior parte dos casos, em física (e em geral, mas ciências e engenharias) adapta-se o **sistema internacional de unidades (SI)**.
>
> É preciso converter para estas medidas. Mas se todas as medições tiverem na mesma grandeza então não é preciso converter.

%%/cb%%

%%cb:1.2.1 c:3%%
### Grandezas Base do SI
| Grandeza    | Unidade   | Símbolo |
| ----------- | --------- | ------- |
| Tempo       | segundo   | s       |
| Comprimento | metro     | m       |
| Massa       | kilograma | kg      |

%%/cb%%

%%cb:1.2.2 c:3%%
### Unidades Derivadas
Outras quantidades são medidas em unidades derivadas. Por exemplo:

- **Velocidade** → $\text{m/s}$ ou $\text{ms}^{-1}$
- **Aceleração** → $\text{m/s}^2$ ou $\text{ms}^{-2}$
- **Força** → $\text{kg}\cdot\text{m}\cdot\text{s}^{-2}$ ou $\text{N}$ — $1\,\text{N} = 1\,\text{kg}\cdot\text{m}\cdot\text{s}^{-2}$ _(Newton)_
- **Energia** → $\text{kg}\cdot\text{m}^2\cdot\text{s}^{-2}$ ou $\text{J}$ — $1\,\text{J} = 1\,\text{kg}\cdot\text{m}^2\cdot\text{s}^{-2}$ _(Joule)_
- **Potência** → $\text{kg}\cdot\text{m}^2\cdot\text{s}^{-3}$ ou $\text{W}$ _(Watt)_

%%/cb%%

%%cb:1.2.3 c:3%%
### Conversões de Prefixos
| Prefixo | Símbolo | Fator            | Exemplo                                                                                              |
| ------- | ------- | ---------------- | ---------------------------------------------------------------------------------------------------- |
| Quilo   | k       | $\times 10^3$    | $1\,\text{km} = 1000\,\text{m}$; $1\,\text{kg} = 1000\,\text{g}$                                     |
| Mega    | M       | $\times 10^6$    | $1\,\text{MV} = 10^6\,\text{V} = 1\,000\,000\,\text{V}$                                              |
| Mili    | m       | $\times 10^{-3}$ | $1\,\text{ms} = 10^{-3}\,\text{s} = 0{,}001\,\text{s}$; $1\,\text{mg} = 10^{-3}\,\text{g}$           |
| Micro   | μ       | $\times 10^{-6}$ | $1\,\mu\text{m} = 10^{-6}\,\text{m} = 0{,}000\,001\,\text{m}$; $1\,\mu\text{g} = 10^{-6}\,\text{g}$  |
| Nano    | n       | $\times 10^{-9}$ | $1\,\text{nm} = 10^{-9}\,\text{m} = 0{,}000\,000\,001\,\text{m}$; $1\,\text{ns} = 10^{-9}\,\text{s}$ |

%%/cb%%

%%cb:1.3 c:2%%
## I. Movimento Retilíneo(Velocidade Media)
Consideramos um objeto como uma **partícula pontual**, cuja posição é $x$.

A posição é função do tempo: $x(t)$

Entre os instantes $t_1$ e $t_2$, a partícula desloca-se da posição $x(t_1)$ para a posição $x(t_2)$.

```tikz
\begin{document}
\begin{tikzpicture}
  \draw[->] (-0.5,0) -- (7,0) node[right] {$x$};
  \filldraw[black] (2,0) circle (3pt) node[above=5pt] {$x(t_1)$};
  \filldraw[black] (5,0) circle (3pt) node[above=5pt] {$x(t_2)$};
  \draw[->, thick, blue] (2,0.7) -- (5,0.7) node[midway, above] {$\Delta x$};
  \draw (2, 0.1) -- (2,-0.1) node[below] {$t_1$};
  \draw (5, 0.1) -- (5,-0.1) node[below] {$t_2$};
\end{tikzpicture}
\end{document}
```

- O **tempo decorrido** é $\Delta t = t_2 - t_1$
- O **deslocamento** é $\Delta x = x(t_2) - x(t_1)$
- A **velocidade média** neste intervalo de tempo é:

$$v_m = \frac{\Delta x}{\Delta t} = \frac{x(t_2) - x(t_1)}{t_2 - t_1}$$

%%/cb%%

%%cb:1.3.1 c:3 label:nota%%
sempre dado em metros
%%/cb%%

%%cb:1.4 c:2%%
## Velocidade Instantânea
A **velocidade instantânea** (ou apenas velocidade) no instante $t_1$, $v(t_1)$, é o valor do qual se aproximam as velocidades médias nos intervalos $[t_1, t_2]$ quando estes se tornam cada vez mais pequenos, com $t_2 \to t_1$:

$$v(t_1) = \lim_{t_2 \to t_1} v_m[t_1, t_2] = \lim_{t_2 \to t_1} \frac{x(t_2) - x(t_1)}{t_2 - t_1} = \lim_{\Delta t \to 0} \frac{\Delta x}{\Delta t}$$

Ou seja, a velocidade instantânea no instante $t_1$ é a **derivada** da função $x(t)$ no instante $t_1$:

$$v(t_1) = \frac{dx}{dt}(t_1)$$

%%/cb%%

%%cb:1.4.1 c:3 label:nota%%
Se quiser calcular a marcha atrás, é para usar com valores negativos.
%%/cb%%

%%cb:1.4.2 c:3 label:nota%%
$\dfrac{dx}{dt}$ → função derivada de $x(t)$
%%/cb%%

%%cb:1.4.3 c:3 label:interpretacao%%
A velocidade instantânea $v(t_1)$ é igual ao **declive da reta tangente** ao gráfico de $x(t)$ no instante $t_1$.
%%/cb%%

%%cb:1.5 c:2%%
## Aceleração Média
No instante $t_1$ a partícula tem posição $x(t_1)$ e velocidade $v(t_1)$.

- O **tempo decorrido** é $\Delta t = t_2 - t_1$
- O **deslocamento** é $\Delta x = x(t_2) - x(t_1)$
- A **variação da velocidade** é $\Delta v = v(t_2) - v(t_1)$

A **aceleração média** entre $t_1$ e $t_2$ é a variação da velocidade por unidade de tempo nesse intervalo:

$$a_m = \frac{\Delta v}{\Delta t} = \frac{v(t_2) - v(t_1)}{t_2 - t_1}$$

%%/cb%%

%%cb:1.5.1 c:3 label:interpretacao%%
Comparando as fórmulas para velocidade média e aceleração média, vemos que a aceleração média está para a função velocidade $v(t)$, como a velocidade média está para a função posição $x(t)$.
%%/cb%%

%%cb:1.6 c:2%%
## Equações Fundamentais
> [!important] Obrigatório: Aceleração constante

**Equação da Posição:**

$$x = x_0 + v_0 t + \frac{1}{2}at^2 \quad \Rightarrow \quad \Delta x = v_0 t + \frac{1}{2}at^2$$

**Equação da Velocidade:**

$$v = v_0 + at \quad \Rightarrow \quad \Delta v = at$$

%%/cb%%

%%cb:1.7 c:2%%
## Queda Livre
> [!note]
> Palavra _grave_ ou _queda livre_ pode estar no enunciado — indica que temos que usar $g = 9{,}8\,\text{m/s}^2$.

Nas imediações da superfície da Terra, todos os corpos são atraídos em direção ao solo (para o centro da terra) por ação da **força gravítica** exercida pelo planeta.

Quando um corpo é deixado a mover-se livremente na vertical perto da superfície da Terra, por ação desta força, verifica-se que o seu movimento tem uma **aceleração constante**, dirigida para o centro da Terra.

$$g = 9{,}8\,\text{m/s}^2$$

Trata-se portanto de um movimento com aceleração constante, a uma dimensão (direção vertical).

Logo podemos aplicar as fórmulas vistas anteriormente. Se a direção positiva do eixo $yy$ for para cima, a aceleração será:

$$\boxed{-g = -9{,}8\,\text{m/s}^2 \quad \text{(Negativa)}}$$

> [!warning]
> Porque $g$ está para cima, então temos que ter $-9{,}8$ e não o contrário — o único valor de $g$ é $9{,}8$.

%%/cb%%

%%cb:1.8 c:2%%
### Exemplos
%%/cb%%

%%cb:1.8.1 c:3%%
### Exemplo 1
[[aulas_fis#I. Movimento Retilíneo(Velocidade Media)|Velocidade Média]]

Uma partícula desloca-se de acordo com $x = 3 + 2t$ ($x$ em metros, $t$ em segundos).

%%/cb%%

%%cb:1.8.1.1 c:4 label:nota%%
> [!note] Nota
> É uma reta e o declive é positivo porque $y = mx + b$: se $m > 0$ é positivo; se $m < 0$ é negativo.
> %%/cb%%
> %%/cb%%
%%/cb%%

%%cb:1.8.1.2 c:4%%
#### a) Esboce o gráfico $x(t)$ para $t \in [0, 4]$.
%%/cb%%

%%cb:1.8.1.2.1 c:5%%
$x(0) = 3$; $x(4) = 3 + 2(4) = 11$
```tikz
\usepackage{pgfplots}
\pgfplotsset{compat=1.16}
\begin{document}
\begin{tikzpicture}
\begin{axis}[
  axis lines=center,
  xlabel={$t$ (s)},
  ylabel={$x$ (m)},
  xmin=-0.3, xmax=5,
  ymin=0, ymax=13,
  xtick={1,2,3,4},
  ytick={3,11},
  width=6cm, height=8cm,
  tick label style={font=\small}
]
\addplot[blue, thick, domain=0:4, samples=2] {3 + 2*x};
\addplot[dashed, gray, thin] coordinates {(4,0) (4,11) (0,11)};
\end{axis}
\end{tikzpicture}
\end{document}
```
%%/cb%%

%%cb:1.8.1.3 c:4%%
#### b) Calcule a velocidade média nos intervalos $[0,2]$, $[1,4]$, $[1,2]$ e $[1, 1{,}1]$.
%%/cb%%

%%cb:1.8.1.3.1 c:5%%
$$
\begin{align*}
  &v_m[0,2] = \frac{x(2) - x(0)}{2 - 0} = \frac{(3+4) - 3}{2} = \frac{4}{2} = 2\,\text{m/s} \\
  &v_m[1,4] = \frac{x(4) - x(1)}{4 - 1} = \frac{11 - 5}{3} = 2\,\text{m/s}
\end{align*}
$$
%%/cb%%

%%cb:1.8.1.4 c:4 label:nota%%
Vai ser sempre $2\,\text{m/s}$, que é o declive. Se fosse uma parábola já não seria sempre igual ao declive.
%%/cb%%

%%cb:1.8.1.4.1 c:5%%
> [!note] Obs
> a) A velocidade média mede-se em "metros por segundo" (m/s ou ms⁻¹).
> b) Note-se que a velocidade média é igual ao declive do gráfico de $x(t)$.
> %%/cb%%
> %%/cb%%
%%/cb%%

%%cb:1.8.2 c:3%%
### Exemplo 2
[[aulas_fis#I. Movimento Retilíneo(Velocidade Media)|Velocidade Média]]

Uma partícula desloca-se de acordo com $x = 3 - 2t$ ($x$ em metros, $t$ em segundos).

%%/cb%%

%%cb:1.8.2.1 c:4 label:nota%%
É uma reta com declive **negativo** — a partícula move-se no sentido negativo do eixo.
%%/cb%%

%%cb:1.8.2.2 c:4%%
#### a) Esboce o gráfico $x(t)$ entre $t = 0$ e $t = 4$.
%%/cb%%

%%cb:1.8.2.2.1 c:5%%
$x(0) = 3$; $x(1{,}5) = 0$; $x(4) = -5$
```tikz
\usepackage{pgfplots}
\pgfplotsset{compat=1.16}
\begin{document}
\begin{tikzpicture}
\begin{axis}[
  axis lines=center,
  xlabel={$t$ (s)},
  ylabel={$x$ (m)},
  xmin=-0.3, xmax=5,
  ymin=-6, ymax=4.5,
  xtick={1,2,3,4},
  ytick={-5,3},
  width=6cm, height=7cm,
  tick label style={font=\small}
]
\addplot[blue, thick, domain=0:4, samples=2] {3 - 2*x};
\addplot[dashed, gray, thin] coordinates {(4,0) (4,-5) (0,-5)};
\end{axis}
\end{tikzpicture}
\end{document}
```
%%/cb%%

%%cb:1.8.2.3 c:4%%
#### b) Calcule a velocidade média nos intervalos $[1, 4]$ e $[1;\, 1{,}5]$.
%%/cb%%

%%cb:1.8.2.3.1 c:5%%
$$v_m[1,4] = \frac{x(4) - x(1)}{4 - 1} = \frac{-5 - 1}{3} = \frac{-6}{3} = -2\,\text{m/s}$$
$$v_m[1;\,1{,}5] = \frac{x(1{,}5) - x(1)}{1{,}5 - 1} = \frac{0 - 1}{0{,}5} = -2\,\text{m/s}$$
%%/cb%%

%%cb:1.8.2.4 c:4 label:nota%%
#### Obs
Mais uma vez a velocidade média é igual ao declive do gráfico de $x(t)$.

%%/cb%%

%%cb:1.8.3 c:3%%
### Exemplo 3
[[aulas_fis#I. Movimento Retilíneo(Velocidade Media)|Velocidade Média]]

Um automóvel encontra-se parado na posição $x = 0$ e no instante $t = 0$, inicia o movimento, acelerando na direção positiva do eixo $xx$, de acordo com $x = t^2$, $t \geq 0$.

%%/cb%%

%%cb:1.8.3.1 c:4 label:nota%%
Neste caso, o gráfico de $x(t)$ não é uma linha reta. No entanto, as velocidades médias são os declives de certas "Retas secantes ao gráfico". À medida que o intervalo de tempo se torna mais e mais pequeno, a correspondente reta secante vai-se aproximando mais e mais da reta tangente — o seu declive aproxima-se mais e mais do declive da reta tangente, ou seja, **da derivada**.
%%/cb%%

%%cb:1.8.3.2 c:4%%
#### a) Esboce o gráfico de $x(t)$ entre $t=0$ e $t=9$
%%/cb%%

%%cb:1.8.3.2.1 c:5%%
$x(0) = 0$; $x(3) = 3^2 = 9$
```tikz
\usepackage{pgfplots}
\pgfplotsset{compat=1.16}
\begin{document}
\begin{tikzpicture}
\begin{axis}[
  axis lines=center,
  xlabel={$t$ (s)},
  ylabel={$x$ (m)},
  xmin=-0.3, xmax=4,
  ymin=-0.5, ymax=10.5,
  xtick={1,2,3},
  ytick={1,4,9},
  width=6cm, height=7cm,
  tick label style={font=\small}
]
\addplot[blue, thick, domain=0:3, samples=60] {x^2};
\addplot[dashed, gray, thin] coordinates {(3,0) (3,9) (0,9)};
\end{axis}
\end{tikzpicture}
\end{document}
```
%%/cb%%

%%cb:1.8.3.3 c:4%%
#### b) Calcule a velocidade média nos intervalos $[1,3]$, $[1,2]$, $[1,1.1]$ e $[1, 1.01]$.
%%/cb%%

%%cb:1.8.3.3.1 c:5%%
$$v_m[1,3] = \frac{x(3) - x(1)}{3 - 1} = \frac{9 - 1}{2} = 4\,\text{m/s}$$
$$v_m[1,2] = \frac{x(2) - x(1)}{2 - 1} = \frac{4 - 1}{1} = 3\,\text{m/s}$$
$$v_m[1;\,1{,}1] = \frac{x(1{,}1) - x(1)}{1{,}1 - 1} = \frac{1{,}21 - 1}{0{,}1} = 2{,}1\,\text{m/s}$$
$$v_m[1;\,1{,}01] = \frac{x(1{,}01) - x(1)}{1{,}01 - 1} = \frac{1{,}0201 - 1}{0{,}01} = 2{,}01\,\text{m/s}$$
%%/cb%%

%%cb:1.8.4 c:3%%
### Exemplo 4
[[aulas_fis#Velocidade Instantânea|Velocidade Instantânea]]

No exemplo 1, temos $x = 3 + 2t$. Neste caso, a velocidade é:

%%/cb%%

%%cb:1.8.4.1 c:4%%
$$v = \frac{dx}{dt} = 2\,\text{m/s}$$
Portanto, a velocidade é $2\,\text{m/s}$ em qualquer instante (a velocidade é constante).
%%/cb%%

%%cb:1.8.5 c:3%%
### Exemplo 5
[[aulas_fis#Velocidade Instantânea|Velocidade Instantânea]]

No exemplo 2, temos $x = 3 - 2t$. Então, a velocidade é:

%%/cb%%

%%cb:1.8.5.1 c:4%%
$$v = \frac{dx}{dt} = -2\,\text{m/s}$$
Logo, podemos concluir que a velocidade é $-2\,\text{m/s}$ em qualquer instante (é constante).
%%/cb%%

%%cb:1.8.6 c:3%%
### Exemplo 7
Seja $x = 3 + 2t$. Determine a aceleração média entre os instantes $1\,\text{s}$ e $3\,\text{s}$.

%%/cb%%

%%cb:1.8.6.1 c:4%%
$$
\begin{align*}
  &x = 3 + 2t \qquad v = \frac{dx}{dt} = 2 \\
  &a_m = \frac{v(3) - v(1)}{3 - 1} = \frac{2 - 2}{2} = \frac{0}{2} = 0\,\text{m/s}^2
\end{align*}
$$
Nota-se que em qualquer outro intervalo do tempo a aceleração média também seria $0\,\text{m/s}^2$.
%%/cb%%

%%cb:1.8.7 c:3%%
### Exemplo 8
Seja $x = t^2$, $t \geq 0$. Calcule a aceleração média nos intervalos: $[0,2]$; $[1,2]$; $[1,4]$; $[1; 1{,}1]$.

%%/cb%%

%%cb:1.8.7.1 c:4%%
$$
\begin{align*}
  &x = t^2, \quad t \geq 0 \qquad v = \frac{dx}{dt} = 2t \\
  &a_m[0,2] = \frac{v(2) - v(0)}{2 - 0} = \frac{4 - 0}{2} = 2\,\text{m/s}^2 \\
  &a_m[1,4] = \frac{v(4) - v(1)}{4 - 1} = \frac{8 - 2}{3} = \frac{6}{3} = 2\,\text{m/s}^2 \\
  &a_m[1,2] = \frac{v(2) - v(1)}{2 - 1} = \frac{4 - 2}{1} = 2\,\text{m/s}^2 \\
  &a_m[1; 1{,}1] = \frac{v(1{,}1) - v(1)}{1{,}1 - 1} = \frac{2{,}2 - 2}{0{,}1} = 2\,\text{m/s}^2
\end{align*}
$$
%%/cb%%

%%cb:1.8.7.1.1 c:5%%
**C. Aux:**
- $v(0) = 0$
- $v(2) = 2 \times 2 = 4$
- $v(1) = 2 \times 1 = 2$
- $v(4) = 2 \times 4 = 8$
- $v(1{,}1) = 2 \times 1{,}1 = 2{,}2$
%%/cb%%

%%cb:1.8.7.2 c:4 label:interpretacao%%
A aceleração média é igual ao **declive do gráfico de $v(t)$** (o gráfico de $v(t) = 2t$ é neste caso uma reta).
%%/cb%%

%%cb:1.8.7.3 c:4%%
```tikz
\usepackage{pgfplots}
\pgfplotsset{compat=1.16}
\begin{document}
\begin{tikzpicture}
\begin{axis}[
  axis lines=center,
  xlabel={$t$ (s)},
  ylabel={$v$ (m/s)},
  xmin=-0.3, xmax=5,
  ymin=-0.5, ymax=10,
  xtick={1,2,3,4},
  ytick={2,4,6,8},
  width=6cm, height=8cm,
  tick label style={font=\small},
  every axis x label/.style={at={(ticklabel* cs:1.05)}, anchor=west},
  every axis y label/.style={at={(ticklabel* cs:1.05)}, anchor=south}
]
\addplot[blue, thick, domain=0:4.5, samples=2] {2*x} node[right, pos=0.85] {$v(t)=2t$};
\end{axis}
\end{tikzpicture}
\end{document}
```
%%/cb%%

%%cb:1.8.8 c:3%%
### Exemplo 9
Seja $x = 3 + 2t$. Determine as funções:

- Velocidade (instantânea)
- Aceleração (instantânea)

%%/cb%%

%%cb:1.8.8.1 c:4%%
$$
\begin{align*}
  &x(t) = 3 + 2t \\
  &v(t) = \frac{dx}{dt} = 2\,\text{m/s} \\
  &a(t) = \frac{d^2x}{dt^2} = \frac{dv}{dt} = 0\,\text{m/s}^2
\end{align*}
$$
%%/cb%%

%%cb:1.8.8.1.1 c:5 label:interpretacao%%
**Relação entre as grandezas:**
$$x(t) \xrightarrow{\text{derivar}} v(t) \xrightarrow{\text{derivar}} a(t)$$
$$x(t) \xleftarrow{\text{integrar}} v(t) \xleftarrow{\text{integrar}} a(t)$$
%%/cb%%

%%cb:1.8.8.2 c:4 label:interpretacao%%
Nota
- Velocidade Instantânea → 1ª Derivada em função de $t$
- Aceleração Instantânea → 2ª Derivada em função de $t$
%%/cb%%

%%cb:1.8.9 c:3%%
### Exemplo 12
Um objeto move-se em linha reta com uma aceleração dada por: $$a(t) = 2 - 0{,}2t$$ (a está em $m/s^2$ e t em segundos).
No instante $0s$, a velocidade é $5m/s$ e a posição é $0m$.

%%/cb%%

%%cb:1.8.9.1 c:4%%
#### a) Encontre a posição e a velocidade em função do tempo.
%%/cb%%

%%cb:1.8.9.1.1 c:5%%
Sabemos que $v(0) = 5\,\text{m/s}$ e $x(0) = 0\,\text{m}$.
%%/cb%%

%%cb:1.8.9.1.2 c:5%%
**1) Encontrar a função velocidade:**
$$v(t) = \int a(t)\,dt = \int (2 - 0{,}2t)\,dt = 2t - 0{,}1t^2 + C, \quad C \in \mathbb{R}$$
Como $v(0) = 5$:
$$2 \times 0 - 0{,}1 \times 0^2 + C = 5 \implies C = 5$$
$$\therefore\; \boxed{v(t) = 2t - 0{,}1t^2 + 5} \quad \text{(SI)}$$
%%/cb%%

%%cb:1.8.9.1.3 c:5%%
**2) Encontrar a função posição:**
$$x(t) = \int v(t)\,dt = \int (2t - 0{,}1t^2 + 5)\,dt = t^2 - \frac{0{,}1}{3}t^3 + 5t + C$$
Como $x(0) = 0 \implies C = 0$:
$$\therefore\; \boxed{x(t) = t^2 - \frac{1}{30}t^3 + 5t} \quad \text{(SI)}$$
%%/cb%%

%%cb:1.8.9.2 c:4%%
#### b) Em que instante é atingida a velocidade maxima?
%%/cb%%

%%cb:1.8.9.2.1 c:5%%
$$
\begin{align*}
  &a(t) = 0 \iff 2 - 0{,}2t = 0 \iff t = 10\,\text{s} \\
  &\boxed{t_{\max} = 10\,\text{s}}
\end{align*}
$$
%%/cb%%

%%cb:1.8.9.3 c:4%%
#### c) Qual é essa velocidade?
%%/cb%%

%%cb:1.8.9.3.1 c:5%%
$v(10) = 2 \times 10 - 0{,}1 \times 10^2 + 5 = 20 - 10 + 5 = 15\,\text{m/s}$
%%/cb%%

%%cb:1.8.9.4 c:4%%
#### d) Qual a posição nesse momento?
%%/cb%%

%%cb:1.8.9.4.1 c:5%%
$x(10) = 10^2 - \dfrac{0{,}1}{3} \times 10^3 + 5 \times 10 \approx 117\,\text{m}$
%%/cb%%

%%cb:1.8.10 c:3%%
### Exemplo 13
Uma partícula move-se com aceleração constante de $5\,\text{m/s}^2$. No instante inicial ($t=0$), a sua posição é $x = 7\,\text{m}$ e a sua velocidade é $v = 3\,\text{m/s}$.

Determine a velocidade e a posição em função do tempo.

%%/cb%%

%%cb:1.8.10.1 c:4%%
Dados: $a = 5\,\text{m/s}^2$, $x(0) = 7\,\text{m}$, $v(0) = 3\,\text{m/s}$
$$
\begin{align*}
  &\boxed{v(t) = 3 + 5t} \quad \text{(SI)} \\
  &\boxed{x(t) = 7 + 3t + \frac{1}{2} \times 5t^2} \quad \text{(SI)}
\end{align*}
$$
%%/cb%%

%%cb:1.8.11 c:3%%
### Exemplo 14
Um corredor passa uma certa marca na pista com velocidade de $5\,\text{m/s}$. Sabendo que nos próximos $3\,\text{s}$ a sua aceleração é constante e igual a $0{,}2\,\text{m/s}^2$, determine a sua posição (em relação à marca) e a sua velocidade ao fim de 3 segundos.

%%/cb%%

%%cb:1.8.11.1 c:4%%
Dados: $v_0 = 5\,\text{m/s}$, $a = 0{,}2\,\text{m/s}^2$, $x(0) = 0\,\text{m}$
$$
\begin{align*}
  &v(t) = v_0 + at = 5 + 0{,}2t \quad \text{(SI)} \\
  &x(t) = x_0 + v_0 t + \frac{1}{2}at^2 = 5t + 0{,}1t^2 \quad \text{(SI)} \\
  \\
  &\text{Para } t = 3\,\text{s}: \\
  &\boxed{v(3) = 5 + 0{,}2 \times 3 = 5{,}6\,\text{m/s}} \\
  &\boxed{x(3) = 5 \times 3 + 0{,}1 \times 3^2 = 15 + 0{,}9 = 15{,}9\,\text{m}}
\end{align*}
$$
%%/cb%%

%%cb:1.8.12 c:3%%
### Exemplo 16
Uma moeda é deixada cair de cima de um edifício com $25\,\text{m}$ de altura. Desprezando a resistência do ar, calcule o tempo que esta demora a atingir o solo.

%%/cb%%

%%cb:1.8.12.1 c:4%%
Dados: $v_0 = 0\,\text{m/s}$, $y_i = 25\,\text{m}$, $y_f = 0\,\text{m}$, $g = -9{,}8\,\text{m/s}^2$
$$
\begin{align*}
  &y_i + v_0 t + \frac{1}{2}g t^2 = 0 \\
  &25 + 0 + \frac{1}{2}(-9{,}8)t^2 = 0 \implies t^2 = \frac{50}{9{,}8} \\
  &\boxed{t = \sqrt{\frac{50}{9{,}8}} \approx 3{,}26\,\text{s}}
\end{align*}
$$
%%/cb%%

%%cb:1.8.13 c:3%%
### Exemplo 17
Uma moeda é lançada para cima, desde o solo, na vertical, com uma velocidade de $20\,\text{m/s}$.

%%/cb%%

%%cb:1.8.13.1 c:4%%
#### a) Quanto tempo demora a moeda a atingir o solo?
%%/cb%%

%%cb:1.8.13.1.1 c:5%%
Dados: $y_0 = 0\,\text{m}$, $v_0 = 20\,\text{m/s}$, $g = -9{,}8\,\text{m/s}^2$
$$
\begin{align*}
  &v(t) = 20 - 9{,}8t = 0 \implies t_{\text{subida}} = \frac{20}{9{,}8} \approx 2\,\text{s} \\
  &\text{Por simetria, } t_{\text{descida}} = t_{\text{subida}} \\
  &\boxed{t_{\text{total}} = 2 + 2 = 4\,\text{s}}
\end{align*}
$$
%%/cb%%

%%cb:1.8.13.2 c:4%%
#### b) Com que velocidade atinge o solo?
%%/cb%%

%%cb:1.8.13.2.1 c:5%%
$$\boxed{v(4) = 20 - 9{,}8 \times 4 = 20 - 39{,}2 = -19{,}2\,\text{m/s}}$$
O sinal negativo indica sentido descendente.
%%/cb%%

%%cb:1.8.13.3 c:4%%
#### c) Qual a altura máxima atingida pela moeda?
%%/cb%%

%%cb:1.8.13.3.1 c:5%%
$$
\begin{align*}
  &y_{\max} = y_0 + v_0 t + \frac{1}{2}g t^2 = 0 + 20 \times 2 + \frac{1}{2}(-9{,}8) \times 2^2 \\
  &= 40 - 19{,}6 = \boxed{20{,}4\,\text{m} \approx 20\,\text{m}}
\end{align*}
$$
%%/cb%%

%%cb:1.9 c:2%%
## Ficha 1
**Conversões úteis:**
$$1\,\text{dia} \to 24\,\text{horas} \qquad 1\,\text{hora} \to 3600\,\text{s} \implies 24 \times 3600 = 86400\,\text{s}$$

%%/cb%%

%%cb:1.9.1 c:3%%
### Exercício 1
[[aulas_fis#I. Movimento Retilíneo|Velocidade Média]] · [[aulas_fis#Grandezas Físicas e Unidades|Conversão de Unidades]]

**a)** $t_i = 0$; $t_f = 13{,}5\,\text{dias} \to 13{,}5 \times 86400 = 1\,166\,400\,\text{s}$

$x_i = 5150\,\text{km} \to 5150 \times 10^3\,\text{m}$; $x_f = 0\,\text{m}$; $\Delta t = 1\,166\,400\,\text{s}$

$$v_m = \frac{\Delta x}{\Delta t} = \frac{x_f - x_i}{\Delta t} = \frac{-5150 \times 10^3}{1\,166\,400} \approx -4{,}42\,\text{m/s}$$

**b)** $x_i = 0\,\text{m}$; $x_f = 0\,\text{m}$

$$\Delta x = x_f - x_i = 0 - 0 = 0\,\text{m}$$

$$v_m = \frac{\Delta x}{\Delta t} = \frac{0}{\Delta t} = 0\,\text{m/s}$$

%%/cb%%

%%cb:1.9.2 c:3%%
### Exercício 2
[[aulas_fis#I. Movimento Retilíneo|Velocidade Média]]

**a)** $x_1 = 15\,\text{km}$; $V_1 = 12\,\text{km/h}$; $x_2 = 15\,\text{km}$; $V_2 = ?$

**C. Aux:** $x_t = 30\,\text{km}$; $V_t = 6\,\text{km/h}$ → $t_f = \dfrac{30}{6} = 5\,\text{h}$; $5 - 1{,}25 = 3{,}75\,\text{h}$

$$t_1 = \frac{x_1}{V_1} = \frac{15}{12} = 1{,}25\,\text{h}$$

$$V_2 = \frac{x_2}{t_2} = \frac{15}{3{,}75} = 4\,\text{km/h}$$

**b)**

$$18 = \frac{30}{1{,}25 + \frac{15}{V_2}} \implies 18\left[1{,}25 + \frac{15}{V_2}\right] = 30$$

$$\frac{15}{V_2} = \frac{30}{18} - 1{,}25 \implies V_2 = 36\,\text{km/h}$$

%%/cb%%

%%cb:1.9.3 c:3%%
### Exercício 3
[[aulas_fis#I. Movimento Retilíneo|Velocidade Média]]

**a)** $x_i = 0\,\text{m}$; $x_f = 200\,\text{m}$; $V_1 = 6{,}20\,\text{m/s}$; $V_2 = 5{,}50\,\text{m/s}$

$$t_1 = \frac{200}{6{,}20} \approx 32{,}26\,\text{s} \qquad t_2 = \frac{200}{5{,}50} \approx 36{,}36\,\text{s}$$

%%/cb%%

%%cb:1.9.4 c:3%%
### Exercício 4
[[aulas_fis#I. Movimento Retilíneo|Velocidade Média]] · [[aulas_fis#Velocidade Instantânea|Velocidade Instantânea (derivada)]]

**a)** $t_i = 0\,\text{s}$; $t_f = 10\,\text{s}$; $x = 2{,}40t^2 - 0{,}12t^3$

**C. Aux:** $x(10) = 2{,}40 \times 100 - 0{,}12 \times 1000 = 240 - 120 = 120$; $x(0) = 0$

$$v_m = \frac{x(10) - x(0)}{10 - 0} = \frac{120 - 0}{10} = 12\,\text{m/s}$$

**b)** $t_1 = 0$; $t_2 = 5$; $t_3 = 10$

$$v = \frac{dx}{dt} = 2 \times 2{,}40t - 3 \times 0{,}12t^2 = 4{,}8t - 0{,}36t^2$$

$$V(0) = 0\,\text{m/s}$$

$$V(5) = 4{,}8 \times 5 - 0{,}36 \times 25 = 24 - 9 = 15\,\text{m/s}$$

$$V(10) = 4{,}8 \times 10 - 0{,}36 \times 100 = 48 - 36 = 12\,\text{m/s}$$

**c)** $t = 10\,\text{s}$

%%/cb%%

%%cb:1.9.5 c:3%%
### Exercício 5
[[aulas_fis#Aceleração Média|Aceleração Média]]

**a)**

$$a_m[0,5] = \frac{v(5) - v(0)}{5 - 0} = \frac{0{,}20 \times 5 - 0{,}20 \times 0}{5} = \frac{1}{5} = 0{,}20\,\text{m/s}^2$$

**b)** $a(0) = 0{,}20\,\text{m/s}^2$; $a(5) = 0{,}20\,\text{m/s}^2$

**c)** Gráfico exponencial (parábola crescente).

%%/cb%%

%%cb:1.9.6 c:3%%
### Exercício 6
[[aulas_fis#Equações Fundamentais|Equações Fundamentais (MRUA)]]

$$v_f = 270\,\text{km/h} = \frac{270 \times 10^3}{3600} = \frac{270}{3{,}6} \approx 75\,\text{m/s}; \quad v_i = 0\,\text{m/s}$$

$$\begin{cases} v = v_0 + at \implies v - v_0 = at \\ x = x_0 + v_0 t + \frac{1}{2}at^2 \implies \Delta x = v_0 t + \frac{1}{2}at^2 \end{cases}$$

$$\begin{cases} 75 = at \implies a = \frac{75}{t} \\ 90 = \frac{1}{2}at^2 \end{cases}$$

$$90 = \frac{1}{2} \times 75t \implies 90 = 37{,}5t \implies t = 2{,}4\,\text{s}$$

$$a = \frac{75}{2{,}4} = 31{,}25 \approx 31\,\text{m/s}^2$$

%%/cb%%

%%cb:1.9.7 c:3%%
### Exercício 7
[[aulas_fis#Queda Livre|Queda Livre]] · [[aulas_fis#Equações Fundamentais|Equações Fundamentais (MRUA)]]

_(Única explicação: o saco foi atirado)_

$x_i = 40\,\text{m}$; $x_f = 0\,\text{m}$; $v_0 = 5\,\text{m/s}$; $a = -9{,}8\,\text{m/s}^2$

$$y = 40 + 5t - 4{,}9t^2 \qquad v = 5 - 9{,}8t$$

**A)** $t_1 = 0{,}25$; $t_2 = 1{,}0$

$$y(0{,}25) = 40 + 5 \times 0{,}25 - 4{,}9 \times 0{,}25^2 \approx 40{,}94\,\text{m}$$

$$y(1{,}0) = 40 + 5 \times 1 - 4{,}9 \times 1^2 = 40{,}1\,\text{m}$$

**b)** Porque inverter os sinais, é pois para usar sempre esta fórmula neste caso:

$$t = \frac{-b \pm \sqrt{b^2 - 4ac}}{2a}$$

$$0 = 40 + 5t - 4{,}9t^2 \iff 4{,}9t^2 - 5t - 40 = 0$$

$$t = \frac{5 \pm \sqrt{25 - 4 \times 4{,}9 \times (-40)}}{2 \times 4{,}9} = \frac{5 \pm 28{,}44}{9{,}8}$$

$$t \approx 3{,}41\,\text{s} \quad \vee \quad t \approx -2{,}39\,\text{s}$$

Como $t \geq 0$, então $t \approx 3{,}41\,\text{s}$

**c)** $v = 5 - 9{,}8 \times 3{,}41 \approx -28{,}42\,\text{m/s}$

**d)**

$$v = 5 - 9{,}8t \iff 0 = 5 - 9{,}8t \iff t = \frac{5}{9{,}8} \approx 0{,}51\,\text{s}$$

%%/cb%%

%%cb:2 c:1%%
# Aula 13/03/2026
%%/cb%%

%%cb:2.1 c:2%%
### Exemplo 1
Considere o vetor posição dado por:
$$\vec{r}(t) = (t+1)\,\vec{i} + t^2\,\vec{j}$$
Determine as posições para $t = 0, 1, 2, 3$ e esboce a trajetória.

%%/cb%%

%%cb:2.1.1 c:3%%
| $t$ | $\vec{r}(t)$ | $(x, y)$ |
|-----|-------------|---------|
| 0 | $(0+1)\,\vec{i} + 0^2\,\vec{j}$ | $(1, 0)$ |
| 1 | $(1+1)\,\vec{i} + 1^2\,\vec{j}$ | $(2, 1)$ |
| 2 | $(2+1)\,\vec{i} + 2^2\,\vec{j}$ | $(3, 4)$ |
| 3 | $(3+1)\,\vec{i} + 3^2\,\vec{j}$ | $(4, 9)$ |
%%/cb%%

%%cb:2.1.2 c:3%%
!IMPORTANTE INSERIR GRAFICO sebenta_2_3.pdf pag.18
%%/cb%%

%%cb:2.2 c:2%%
### Vetor Deslocamento
$$
\Delta \vec{r} = \vec{r}(t2) - \vec{r}(t1) = \vec{r}_2 - \vec{r}_1
$$

Sendo:

$$
\begin{align*}
  r_2 = x_2 \vec{i} + y_2 \vec{j} + z_2 \vec{k} \\
  r_1 = x_1 \vec{i} + y_1 \vec{j} + z_1 \vec{k}
\end{align*}
$$

Então:

$$
\begin{align*}
  &\Delta \vec{r} = (x_2\vec{i} + y_2\vec{j} + z_2\vec{k}) − (x_1\vec{i} + y_1\vec{j} + z_1\vec{k}) \\
  \\
  &\Delta \vec{r} = \underbrace{(x_2 − x_1)}_{\Delta x} \vec{i} + \underbrace{(y2 − y1)}_{\Delta y}\vec{j} + \underbrace{(z2 − z1)}_{\Delta z} \vec{k} \\
  \\
  &\Delta \vec{r} = \Delta x \vec{i} + \Delta y \vec{j} + \Delta z \vec{k}
\end{align*}
$$

%%/cb%%

%%cb:2.3 c:2%%
### Exemplo 2
A posição de uma partícula pode ser analisada a duas dimensões, sendo as suas
coordenadas em função do tempo dadas por:

$$\vec{r}(t) = (2 - 0{,}25t^2)\,\vec{i} + (t + 0{,}025t^3)\,\vec{j}$$

%%/cb%%

%%cb:2.3.1 c:3%%
### a) Determine o vetor posição no instante $2s$.
%%/cb%%

%%cb:2.3.1.1 c:4%%
$$
\begin{align*}
  &\vec{r}(t) = (2 - 0.25t^2)\vec{i} + (t + 0.025t^3)\vec{j} \\
  &\vec{r}(2) = (2 - 0.25(2)^2)\vec{i} + (t + 0.025(2)^3)\vec{j} \\
  &\vec{r}(2) = (2 - 0.25 * 4)\,\vec{i} + (2 + 0.025 * 8) \\
  &\vec{r}(2) = \vec{i} + 2.2\,\vec{j} \\
  \\
  &\vec{r}(2) = (1 ; 2.2) \text{m}
\end{align*}
$$
%%/cb%%

%%cb:2.3.2 c:3%%
### b) Determine a distância à origem do referencial nesse instante.
%%/cb%%

%%cb:2.3.2.1 c:4%%
$$|\vec{r}(2)| = \sqrt{1^2 + (2{,}2)^2} \approx 2{,}42\,\text{m}$$
%%/cb%%

%%cb:2.3.3 c:3%%
### c) Determine a velocidade média entre os instantes 0s e 2s.
%%/cb%%

%%cb:2.3.3.1 c:4%%
$$\frac{\vec{r}(2) - \vec{r}(0)}{2 - 0} = \frac{(\vec{i} + 2{,}2\,\vec{j}) - 2\,\vec{i}}{2} = \frac{-\vec{i} + 2{,}2\,\vec{j}}{2} = -0{,}5\,\vec{i} + 1{,}1\,\vec{j}\;\text{(m/s)}$$
%%/cb%%

%%cb:2.3.4 c:3%%
### d) Determine a velocidade em função do tempo.
%%/cb%%

%%cb:2.3.4.1 c:4%%
$$
\begin{align*}
  &v_x = \frac{dx}{dt} = -0{,}5 \times 2t = -0{,}5t\;\text{(m/s)} \\
  &v_y = \frac{dy}{dt} = 1 + 3 \times 0{,}025t^2 = 1 + 0{,}075t^2\;\text{(m/s)} \\
  &\boxed{\vec{v}(t) = (-0{,}5t)\,\vec{i} + (1 + 0{,}075t^2)\,\vec{j}\;\text{(m/s)}}
\end{align*}
$$
%%/cb%%

%%cb:2.3.5 c:3%%
### e) No instante 2s, qual é a velocidade escalar? E qual a direção e sentido do
movimento?

%%/cb%%

%%cb:2.3.5.1 c:4%%
$$
\begin{align*}
  &\vec{v}(2) = (-0{,}5 \times 2)\,\vec{i} + (1 + 0{,}075 \times 4)\,\vec{j} = -\vec{i} + 1{,}3\,\vec{j}\;\text{(m/s)} \\
  &|\vec{v}(2)| = \sqrt{(-1)^2 + (1{,}3)^2} \approx 1{,}6\,\text{m/s}
\end{align*}
$$
%%/cb%%

%%cb:2.3.6 c:3 label:interpretacao%%
Só se pode subtrair vetores pela mesma letra entre elas.
%%/cb%%

%%cb:2.4 c:2%%
### Exemplo 3
Considere o movimento do exemplo 2 $(x = 2 − 0, 25t^2 , \space y = t + 0, 025t^3)$.

Determine:

%%/cb%%

%%cb:2.4.1 c:3%%
### a) O vetor aceleração média no intervalo $[0s, 2s]$.
%%/cb%%

%%cb:2.4.1.1 c:4%%
$$
\begin{align*}
  &\vec{v}(0) = −0.5(0) \vec{i} + (1 + 0.075(0)^2) {j} = 1\vec{j} \space m/s \\
  &\vec{v}(2) = −0.5(2) \vec{i} + (1 + 0.075(2)^2) \vec{j} = (-1\vec{i} + 1.3\vec{j}) \space m/s
  \\
  \\
  &\vec{a}_m = \frac{\vec{v}(2) - \vec{v}(0)}{2 - 0} = \frac{(-\vec{i} + 1{,}3\,\vec{j}) - (0\,\vec{i} + 1\,\vec{j})}{2} = \frac{-\vec{i} + 0{,}3\,\vec{j}}{2} \\
  \\
  &\vec{a}_m= (-0.5 \vec{i} + 0.15 \vec{j}) \space m/s^2
\end{align*}
$$
%%/cb%%

%%cb:2.4.2 c:3%%
### b) O vetor aceleração aos $2s$.
%%/cb%%

%%cb:2.4.2.1 c:4%%
$$
\begin{align*}
  &\vec{v}(t) = −0.5t \vec{i} + (1 + 0.075t^2) {j} \\
  \\
  &\vec{a}_x = \frac{dv_x}{dt} = -0.5 \\
  &\vec{a}_y = \frac{dv_y}{dt} = 0.150t \\
  \\
  &\vec{a}(t) = -0.5\vec{i} + 0.15t\vec{j}\\
  &\vec{a}(2) = -0.5\vec{i} + 0.15(2)\vec{j}\\
  &\vec{a}(2) = -0.5\vec{i} + 0.30\vec{j}
\end{align*}
$$
%%/cb%%

%%cb:2.4.3 c:3%%
Direção:
%%/cb%%

%%cb:2.4.4 c:3%%
$$
\begin{align*}
    0 = \arctan \Big| \frac{0.3}{0.5} \Big| \approx 30.96º\\
      \alpha = 180º - 30.96º \approx 149º
\end{align*}
$$
%%/cb%%

%%cb:2.4.5 c:3%%
### c) A direção e sentido desse vetor.
%%/cb%%

%%cb:2.5 c:2%%
### Exemplo 4
Uma bola é lançada com uma velocidade inicial de $37m * s{^−1}$ e um ângulo de $53.1º$ acima da horizontal. Assuma $g = 9.8m * s^{−2}$ .

$$V_i = 37\,\text{m/s}, \quad \alpha = 53.1°, \quad g = 9{,}8\,\text{m/s}^2$$

$$V_{x0} = 37 \times \cos(53.1°) \approx 22.2\,\text{m/s} \qquad V_{y0} = 37 \times \sin(53.1°) \approx 29.6\,\text{m/s}$$

%%/cb%%

%%cb:2.5.1 c:3%%
### a) Para $t=2s$, determine a posição da bola, a sua velocidade escalar e a direção do seu movimento.
%%/cb%%

%%cb:2.5.1.1 c:4%%
$$
\begin{cases}
  x = 22.2t \\
  y = 29.6t - 4.9t^2
\end{cases}
\quad t(2) \space
\begin{cases}
  x = 22.2(2) = 44.2m \\
  y = 29.6(2) - 4.9(2)^2 = 39.6m
\end{cases}
$$
%%/cb%%

%%cb:2.5.2 c:3%%
$$
\begin{align*}
  &\vec{v}(2) =
  \begin{cases}
    v_x = 22.2\,\text{m/s} \\
    v_y = 29.6 - 9.8 \times 2 = 10 \text{m/s}
  \end{cases} \\
  \\
  &|\vec{v}(2)| = \sqrt{22.2^2 + 10^2} \approx 24.35\,\text{m/s}
\end{align*}
$$
%%/cb%%

%%cb:3 c:5 label:rever%%
Porque 9.8?, sei que é o 4.9 x 2, mas de onde vem o "x 2"
%%/cb%%

%%cb:2.5.3 c:3%%
### b) Determine a altura máxima e o instante em que é atingida.
%%/cb%%

%%cb:2.5.3.1 c:4%%
$$
\begin{align*}
  &v_y = 0 \implies 0 = 29.6 - 9.8t \\
  &-9.8t = 29.6\\
  &t = \frac{29.6}{9.8}\\
  &t = \approx 3.02\,\text{s}
\end{align*}
$$
%%/cb%%

%%cb:2.5.4 c:3%%
$$y_{\max} = 29.6(3.02) - 4.9(3.02)^2 \approx 44.7\,\text{m}$$
%%/cb%%

%%cb:2.5.5 c:3%%
### c) Determine o alcance horizontal da bola
%%/cb%%

%%cb:2.5.5.1 c:4%%
$$T = 3{,}02 \times 2 = 6{,}04\,\text{s} \qquad x = 22{,}2 \times 6{,}04 \approx 134{,}1\,\text{m}$$
%%/cb%%

%%cb:2.5.5.1.1 c:5 label:nota%%
O dobro contabilizando que seja igual o tempo até o máximo como o voltar a zero
%%/cb%%

%%cb:2.6 c:2%%
### Exemplo 7
Considere-se o movimento descrito nos exemplos 2 e 3:

$$
  x = 2 − 0, 25t^2 , \space y = t + 0, 025t^3
$$

Recorde-se que, para o instante $t=2s$, obtivemos:

- Vetor Velocidade: $\vec{v}(2) = -\vec{i}+1.3\vec{j} (m/s)$
- Vetor Aceleração: $\vec{a}(2) = -0.5\vec{i}+0.3\vec{j} (m/s^2)$

Decomponha esta aceleração nas suas componentes **tangencial** e **normal**

%%/cb%%

%%cb:2.6.1 c:3%%
### Produto Escalar ($\vec{a}.\vec{v}$)
$$\vec{a}.\vec{v} = (-0.5)(-1) + (0.3)(1.3) = 0.5 + 0.39 = 0.89$$

%%/cb%%

%%cb:2.6.2 c:3%%
### Módulo da velocidade ao quadrado ($\|\vec{v}\|^2$)
$$\|\vec{v}\|^2 = (-1)^2 + (1.3)^2 = 1 + 1.69 = 2.69$$

%%/cb%%

%%cb:2.6.3 c:3%%
### Componente Tangencial ($\vec{a}_t$)
$$
\begin{align*}
  &\vec{a}_t = \frac{0.89}{2.69} \times (-\vec{i} + 1.3\vec{j})\\
  &\vec{a}_t \approx 0.33 \times (-\vec{i} + 1.3\vec{j})\\
  &\vec{a}_t \approx -0.33\,\vec{i} + 0.43\,\vec{j}
\end{align*}
$$

%%/cb%%

%%cb:2.6.4 c:3%%
### Componente Normal $\vec{a}_n$
$$
\begin{align*}
  &\vec{a}_n = \vec{a} - \vec{a}_t \\
  &\vec{a}_n = (-0.5; 0.3) - (-0.33; 0.43)\\
  &\vec{a}_n = (-0.17; -0.13)\\
  &\vec{a}_n = -0.17\,\vec{i} - 0.13\,\vec{j}\\
\end{align*}
$$

%%/cb%%

%%cb:2.7 c:2%%
## Ficha 2
%%/cb%%

%%cb:2.7.1 c:3%%
### Exercício 1
$$\vec{r}(t) = (2{,}0t - 3{,}0t^3)\,\vec{i} + (5{,}2 + 2{,}3t^2)\,\vec{j} - 1{,}3t^2\,\vec{k}$$

%%/cb%%

%%cb:2.7.1.1 c:4%%
### a)
%%/cb%%

%%cb:2.7.1.1.1 c:5%%
$$\vec{r}(5) = -65\,\vec{i} + 16{,}7\,\vec{j} - 32{,}5\,\vec{k} \qquad \vec{r}(2) = -8\,\vec{i} + 9{,}8\,\vec{j} - 5{,}2\,\vec{k}$$
$$\vec{v}_m[2,5] = \frac{(-57;\; 6{,}9;\; -27{,}3)}{3} \approx -19\,\vec{i} + 2{,}3\,\vec{j} - 9{,}1\,\vec{k}\;\text{m/s}$$
%%/cb%%

%%cb:2.7.1.2 c:4%%
### b)
%%/cb%%

%%cb:2.7.1.2.1 c:5%%
$$\vec{v}(t) = (2{,}0 - 6{,}0t^2)\,\vec{i} + 2{,}3\,\vec{j} + 2{,}6t\,\vec{k}$$
%%/cb%%

%%cb:2.7.1.2.1.1 c:6 label:nota%%
Derivar a função inicial. Pegar na derivação e substituir o $t$ pelo valor.
%%/cb%%

%%cb:2.7.1.3 c:4%%
### c)
%%/cb%%

%%cb:2.7.1.3.1 c:5%%
$$\vec{v}(5) = (2{,}0 - 150)\,\vec{i} + 2{,}3\,\vec{j} + 13\,\vec{k} = -148\,\vec{i} + 2{,}3\,\vec{j} + 13\,\vec{k}\;\text{m/s}$$
%%/cb%%

%%cb:2.7.1.4 c:4%%
### d)
%%/cb%%

%%cb:2.7.1.4.1 c:5%%
$$|\vec{r}(5)| = \sqrt{(-65)^2 + (16{,}7)^2 + (-32{,}5)^2} \approx 74{,}6\,\text{m}$$
$$|\vec{v}(5)| = \sqrt{(-148)^2 + (2{,}3)^2 + (13)^2} \approx 148{,}6\,\text{m/s}$$
%%/cb%%

%%cb:4 c:1%%
# Aula 20/03/2026
%%/cb%%

%%cb:4.1 c:2%%
## Leis de Newton
Todos os corpos estão sujeitos a uma força.

**Forças num objeto em movimento:**

- $\vec{N}$ — Força Normal
- $\vec{P}$ — Peso
- $\vec{F}_{apli}$ — Força Aplicada ao objeto (movimento)
- $\vec{F}_{at}$ — Força do Atrito

$$\vec{F}_{aplix} = \vec{F}_{apli} \times \cos(53°) \quad \text{(componente horizontal — ângulo)}$$

**Sobre a Posição das Forças:** se existem várias forças, para se ver em que direção a que a mesma irá tender.

**Força Resultante:** Força Normal e Peso anulam-se um ao outro, mas devem estar presentes.

$$\vec{F}_R = -\vec{N} + \vec{P} + \vec{F}_{apli} - \vec{F}_{at}$$

%%/cb%%

%%cb:4.1.1 c:3 label:nota%%
Força Normal e o Peso anulam-se mutuamente mas devem estar presentes nos cálculos.
%%/cb%%

%%cb:4.1.2 c:3%%
### 1ª Lei de Newton
Se não for aplicado uma força a uma partícula, esta não altera o seu estado de movimento, ou seja se partícula esta em repouso continua em repouso, se já esta em movimento a sua velocidade não terá alterações

%%/cb%%

%%cb:4.1.3 c:3%%
### 2º Lei de Newton
$\vec{F} = m\vec{a}$

%%/cb%%

%%cb:4.1.4 c:3%%
### 3º Lei de Newton
Se um corpo $A$ exerce uma força $\vec{F}_{AB}$ num corpo $B$, então o
corpo $B$ exerce uma força $\vec{F}_{BA}$ no corpo $A$, com a mesma intensidade e sentido contrário.
Isto é: ==Lei da Ação-Reação==
$$
\vec{F}_{BA} = -\vec{F}_{AB}
$$

%%/cb%%

%%cb:4.2 c:2%%
### Exemplo 11
Numa partícula atuam três forças, $\vec{F}_1 , \vec{F}_2 e \vec{F}_3$ , conforme a figura.
Temos ainda $\|\vec{F}_1\| = 250N , \, \|\vec{F}_2\| = 50N \, e \, \|\vec{F}_3\| = 120N$. Encontre as componentes $x$ e $y$ da força resultante.



```tikz
\begin{document}
	\begin{tikzpicture}
		% Eixos
		\draw[->] (-3,0) -- (3,0) node[right] {$x$};
		\draw[->] (0,-3) -- (0,3) node[above] {$y$};

		% Todos os vetores com comprimento 2 (sem escala de força)
		% F1: 53° acima do eixo -x → (-cos53°, sin53°)×2 = (-1.2, 1.6)
		\draw[->, red, very thick] (0,0) -- (-1.2,1.6)
			node[above left] {$\vec{F}_1$};

		% F2: direção +x
		\draw[->, red, very thick] (0,0) -- (2,0)
			node[above right] {$\vec{F}_2$};

		% F3: direção -y
		\draw[->, red, very thick] (0,0) -- (0,-2)
			node[right] {$\vec{F}_3$};

		% Arco e label do ângulo de F1 (53° entre eixo -x e F1)
		\draw (-0.6,0) arc (180:127:0.6);
		\node at (-0.85, 0.35) {$53^\circ$};

		\fill (0,0) circle (2pt);
	\end{tikzpicture}
\end{document}
```

%%/cb%%

%%cb:4.2.1 c:3%%
### Três forças: $\|\vec{F}_R\| = 250 + 50 + 120 = 420\,\text{N}$
$$
\begin{align*}
  &\vec{F}_1 :
  \begin{cases}
    F_{1x} = -250 \times \cos(53°) = -150\,\text{N} \\
    F_{1y} = 250 \times \sin(53°) = 200\,\text{N}
  \end{cases}\\
  \\
  &\vec{F}_2 :
  \begin{cases}
    F_{2x} = 50 \times \cos(0°) = 50\,\text{N}\\
    F_{2y} = 50 \times \sin(0°) = 0\,\text{N}
  \end{cases}\\
  \\
  &\vec{F}_3 :
  \begin{cases}
    F_{3x} = 120 \times \cos(-90°) = 0\,\text{N}\\
    F_{3y} = 120 \times \sin(90°) = -120\,\text{N}
  \end{cases}\\
  \\
  \\
  \\
  &F_{Rx} = F_{1x} + F_{2x} + F_{3x} = -150 + 50 + 0 = -100\,\text{N}\\
  &F_{Ry} = F_{1y} + F_{2y} + F_{3y} = 200 + 0 - 120 = 80\,\text{N}\\
  \\
  &\vec{F}_R = (-100\,\vec{i} + 80\,\vec{j})\,\text{N}\\
  \\
  \\
  &\sum \vec{F}_R = 0 \Rightarrow \text{se a força do atrito for igual à da aplicada.}
\end{align*}
$$

%%/cb%%

%%cb:4.2.1.1 c:4 label:nota%%
$\cos$ → sempre para $x$; $\sin$ → sempre para $y$.
%%/cb%%

%%cb:4.3 c:2%%
### Unidades: massa → kg; $\vec{a}$ → m/s²; $\vec{F}$ → kg·m/s²
%%/cb%%

%%cb:4.4 c:2%%
### Exemplo 12
Uma caixa está num plano horizontal sem atrito. É aplicada uma força
horizontal de $20N$. A massa da caixa é $40kg$.
Qual será a aceleração da caixa?

```tikz
\begin{document}
	\begin{tikzpicture}
		% Chão
		\draw (-1, 0) -- (4, 0);
		% Caixa
		\draw (1,0) rectangle (3,1.5);
		% Força aplicada
		\draw[->, very thick] (-0.2, 0.75) -- (1, 0.75);
		\node at (-0.5, 1.1) {$\vec{F}_{apl} = 20N$};
	\end{tikzpicture}
\end{document}
```

%%/cb%%

%%cb:4.4.1 c:3%%
2ª Lei de Newton
$$
\begin{align*}
  &\vec{F}_R = \vec{N} + \vec{P} + \vec{F}_{apli} \\
  &\vec{F}_R = \vec{F}_{apli}\\
  &\vec{F}_R= 20\,\text{N} \\
  \\
  \\
  &F_R = m \times a \\
  &20 = 40 \times a \\
  &a = \frac{2}{4} = \frac{1}{2} = 0.5\,\text{m/s}^2
\end{align*}
$$
%%/cb%%

%%cb:4.4.1.1 c:4%%
após $\vec{N}$ e $\vec{P}$ se anularem fica so a força aplicada substitui-se pela mesma indicada no enunciado
depois de ter a força resultante substitui-se na formula, em conjunto com a massa que estava descrita no enunciado para se obter a aceleração
%%/cb%%

%%cb:4.5 c:2%%
### Exemplo 13
Um livro de $0,40kg$ é empurrado em cima de uma mesa, adquirindo a
velocidade de $2,0 m/s^{-1}$. A força de atrito, que consideramos constante, faz parar o
livro depois de este percorrer $0.50m$.
Determine a intensidade da força de atrito

%%/cb%%

%%cb:4.5.1 c:3%%
#### $$m = 0.40\,\text{kg}, \quad \Delta x = 0 \to 0.50\,\text{m}, \quad v_i = 2\,\text{m/s}, \quad v_f = 0\,\text{m/s}$$
Sistema de equações:
$$
\begin{align*}
  &\begin{cases} 
    \Delta x = v_0 t + \dfrac{1}{2}at^2 \\ 
    \Delta v = at 
  \end{cases}
  \quad
  &\begin{cases} 
    0.5 = 2t + \dfrac{1}{2}at^2 \\
    (0 - 2) = at 
  \end{cases}
  \qquad
  &\begin{cases} 
    --- \\
    at = -2
  \end{cases}\\
  \\
  &\begin{cases}
    0.5 = 2t + \frac{1}{2} \cdot a \cdot (\frac{2}{a})^2\\
    t = \frac{2}{a}
  \end{cases}
  \quad
  &\begin{cases}
    0.5 = 2t + \frac{1}{2} \cdot a \cdot \frac{4}{a^2}\\
    ---
  \end{cases}
  \quad
  &\begin{cases}
    0.5 = 2 \cdot \frac{2}{a} + \frac{2}{a}\\
    ---
  \end{cases}\\
  \\
  &\begin{cases}
    \frac{-4}{a} + \frac{2}{a} = \frac{-2}{a}\\
    ---
  \end{cases}
  \quad
  &\begin{cases}
    a = \frac{-2}{0.5} = -4\,\text{m/s}\\
    t = \frac{-2}{-4} = 0{,}5\,\text{s}
  \end{cases}
  \\
  \\
  &F_{at} = m \times a \\
  &F_{at} = 0.40 \times (-4) = -1.6\,\text{N}
\end{align*}
$$

%%/cb%%

%%cb:4.6 c:2 label:interpretacao%%
## Massa e Peso
$$g = 9{,}8\,\text{m/s}^2 \qquad \vec{P} = m\,\vec{g}$$

%%/cb%%

%%cb:4.7 c:2%%
### Exemplo 14
Um automóvel pesa $2.5 \times 10^4N$ e viaja com velocidade constante no sentido positivo do eixo dos $xx$. De repente, trava com uma força de $-1.8 \times 10^4N$(ao longo do eixo dos $xx$). Qual será a sua aceleração?

%%/cb%%

%%cb:4.7.1 c:3%%
### $$\vec{P} = 2.5 \times 10^4\,\text{N}, \quad \vec{F}_{travagem} = -1.8 \times 10^4\,\text{N}$$
$$
\begin{align*}
  &\vec{F}_R = \cancel{\vec{N}} + \cancel{\vec{P}} + \vec{F}_{travagem}\\
  &\vec{F}_R =\vec{F}_{travagem}
\end{align*}
$$
2ªLN

  $$a = \frac{-1.8 \times 10^4}{2.55 \times 10^3} \approx -0.7\,\text{m/s}^2$$

%%/cb%%

%%cb:4.7.1.1 c:4 label:nota%%
**3.ª Lei de Newton:** $\vec{F}_{BA} = -\vec{F}_{AB}$ — serve mais para interpretação, para perceber a direção da força.
%%/cb%%

%%cb:4.7.1.2 c:4%%
#### C. Aux:
$$
\begin{align*}
  &\vec{P} = m \times g \\
  \\
  &2.5 \times 10^4 = m \times 9.8\\
  \\
  &m = \dfrac{2.5 \times 10^4}{9.8} \approx 2.55 \times 10^3\,\text{kg}
\end{align*}
$$

%%/cb%%

%%cb:4.8 c:2%%
## Ficha 3
%%/cb%%

%%cb:5 c:4 label:rever%%
### Rever — Decomposição de Forças
$$\cos \rightarrow x \qquad \sin \rightarrow y$$

Erros típicos: trocar $\sin$/$\cos$; sinal errado com ângulo negativo.

Saber: decompor forças sem pensar + identificar o quadrante do vetor.

%%/cb%%

%%cb:4.8.1 c:3%%
### Exercício 1
$$F_{1x} = 9 * \cos(60°) \approx 4.5\,\text{N}, \quad F_{2x} = 6 * \cos(-53°) \approx 3.61\,\text{N}$$

$$F_{1y} = 9 * \sin(60°) \approx 7.79\,\text{N}, \quad F_{2y} = 6 * \sin(-53°) \approx -4.79\,\text{N}$$

$$F_{Rx} = 4.5 + 3.61 = 8.11\,\text{N}, \quad F_{Ry} = 7.79 + (-4.79) = 3.00... \approx 12.58\,\text{N}$$

$$\vec{F}_R = \sqrt{8.11^2 + 12.58^2} = \sqrt{65.77 + 158.25} = \sqrt{224.02} \approx 14.96\,\text{N}$$

%%/cb%%

%%cb:4.8.2 c:3%%
### Exercício 2
%%/cb%%

%%cb:4.8.2.1 c:4%%
### a)
$$\Delta x = v_0 t + \frac{1}{2}at^2 \implies 11 = 0 + \frac{1}{2}a \times 5^2 \implies 11 = 12{,}5a \implies a = \frac{11}{12{,}5} \approx 0{,}88\,\text{m/s}^2$$

$$F = m \times a \implies \vec{N} + \vec{P} + \vec{F}_{apli} = m \times a \implies 90 = m \times 0{,}88 \implies m \approx \frac{90}{0{,}88} \approx 90{,}71\,\text{kg}$$

%%/cb%%

%%cb:4.8.2.2 c:4%%
### b)
$$v = v_0 + at \implies v = 0 + 0{,}88 \times 5 = 4{,}4\,\text{m/s}$$

Movimento Retilíneo Uniforme (a = 0 m/s²):

$$v = \frac{\Delta x}{t} \implies x_f - x_i = v \times t \implies x_f = 4{,}4 \times 5 = 22\,\text{m}$$

%%/cb%%

%%cb:4.8.2.3 c:4 label:rever%%
### Rever — Cinemática
Fórmulas base (aceleração constante):

$$v = v_0 + at \qquad x = x_0 + v_0 t + \frac{1}{2}at^2 \qquad v^2 = v_0^2 + 2a\,\Delta x$$

Erros: usar fórmula errada para a situação; misturar MRU ($a=0$) com MRUA ($a \neq 0$).

%%/cb%%

%%cb:4.8.2.4 c:4 label:rever%%
### Rever — 2.ª Lei de Newton
$$\vec{F}_R = m \cdot \vec{a}$$

Checklist antes de começar:

- [ ] identificar TODAS as forças (Normal, Peso, Atrito, Aplicada)
- [ ] escolher eixo ($x$/$y$)
- [ ] montar equações por eixo separadamente
- [ ] sinais corretos

Erro típico: esquecer o Normal ou o Atrito, sinais trocados.

%%/cb%%

%%cb:4.8.3 c:3 label:nota%%
Usando o $\Delta x$, $x_i$ é sempre o início e $x_f$ é sempre o final.
%%/cb%%

%%cb:4.8.4 c:3%%
### Exercício 3
$$m = 0{,}5\,\text{kg}, \quad F_{ap} = 0{,}6\,\text{N}$$

$$t_1 = 0, \quad t_2 = 2, \quad t_3 = 5, \quad t_4 = 7$$

Ver Exemplo 12 (integração):

$$a = 1.2\,\text{m/s}^2 \implies t = 2\,\text{s}: v = 2.4\,\text{m/s},\; x_2 = 2.4\,\text{m}$$

$$t \in ]2;\; 5[: \quad d = 3.2\,\text{m};\; x_5 = 9.6\,\text{m}$$

$$t \in ]5;\; 7]: \quad v_7 = 4.78\,\text{m/s};\; x_7 = 16.8\,\text{m}$$

%%/cb%%

%%cb:4.8.4.1 c:4 label:rever%%
### Rever — Movimento por Intervalos
Processo:

1. calcular posição e velocidade no final do trecho 1
2. usar esses valores como condições iniciais do trecho 2
3. repetir

Erro típico: reiniciar $x = 0$ em cada trecho em vez de acumular.

%%/cb%%

%%cb:4.8.5 c:3%%
### Exercício 4
$$a \approx 4{,}31\,\text{m/s}^2, \quad d \approx 215{,}5\,\text{m}, \quad v \approx 43{,}1\,\text{m/s}$$

%%/cb%%

%%cb:4.8.6 c:3%%
### Exercício 5
**b)** $a(t) = 6 + 2t^2$ (SI)

$$v(t) = 6t + \frac{2}{3}t^3, \quad x(t) = 3t^2 + \frac{1}{6}t^4$$

%%/cb%%

%%cb:4.8.6.1 c:4 label:rever%%
### Rever — Integração no Movimento
$$a(t) \xrightarrow{\int} v(t) \xrightarrow{\int} x(t)$$

Processo quando $a(t)$ não é constante:

1. integrar $a(t)$ → $v(t)$; usar condição inicial $v(t_0)$ para encontrar $C$
2. integrar $v(t)$ → $x(t)$; usar condição inicial $x(t_0)$

Erro típico: esquecer a constante de integração ou não aplicar condição inicial.

%%/cb%%

%%cb:4.8.7 c:3%%
### Exercício 6
$$m \approx 3{,}24\,\text{kg}, \quad a \approx 22{,}1\,\text{m/s}^2$$

%%/cb%%

%%cb:4.8.8 c:3%%
### Exercício 7
$$\text{Massa: } m \approx 4{,}49\,\text{kg}, \quad \text{Resultante em } t_0 \approx 8{,}73\,\text{N}$$

%%/cb%%

%%cb:4.8.9 c:3%%
### Exercício 8
Equilíbrio: $0\,\text{N}$ (vertical); Normal: $\|\vec{N}\| \approx 141{,}68\,\text{N}$

%%/cb%%

%%cb:4.8.10 c:3%%
### Exercício 9
Ex. Rampa: $T \approx 279\,\text{N}$

%%/cb%%

%%cb:4.8.10.1 c:4 label:rever%%
### Rever — Plano Inclinado
$$P_x = P\,\sin(\alpha) \quad \text{(paralela ao plano)} \qquad P_y = P\,\cos(\alpha) \quad \text{(perpendicular)}$$

$$F_{at} = \mu\,N$$

Erro típico: trocar $\sin$/$\cos$, esquecer que $N = P_y$.

%%/cb%%

%%cb:4.8.11 c:3%%
### Exercício 10
$$a \approx 4{,}71154 \times 10^5\,\text{m/s}^2, \quad t \approx 7{,}43 \times 10^{-4}\,\text{s}$$

%%/cb%%

%%cb:6 c:1%%
# Aula 27/03/2026
%%/cb%%

%%cb:6.1 c:2%%
## Tensão
%%/cb%%

%%cb:6.2 c:2%%
## Exemplo 16
%%/cb%%

%%cb:6.2.1 c:3%%
### a)
%%/cb%%

%%cb:6.2.1.1 c:4%%
Corda ideal (massa = 0 kg):
- Tensão superior = $T_{superior} = T_{inferior} = P_{esfera}$
- $P_{esfera} = m \times g = 60 \times 9{,}8 = 490\,\text{N}$
!IMPORTANTE: Falta o gráfico a representar as forças
%%/cb%%

%%cb:6.2.2 c:3%%
### b)
%%/cb%%

%%cb:6.2.2.1 c:4%%
Tensão superior com a corda a ter peso:
$$T_{sup} = P_{esfera} + P_{corda} = 490 + 120 = 610\,\text{N}$$
%%/cb%%

%%cb:6.3 c:2%%
## Exercício 17
%%/cb%%

%%cb:6.3.1 c:3%%
### Reter $\sin$ e $\cos$ de 4 em 4 m (ângulos de referência).
$$T_1 = P_{esfera} = m \times g\,(\text{N})$$

$$T_3 = m_g \times \frac{2\sqrt{3}}{3}\,(\text{N}), \quad T_2 = \frac{\sqrt{3}}{3}\,m_g\,(\text{N})$$

!Importante: falta o Gráfico das forças

%%/cb%%

%%cb:6.3.1.1 c:4%%
**C. Aux:**
$$\sin(60°) = \frac{T_1}{T_3} \implies \frac{\sqrt{3}}{2} \implies T_3 = m_g \times \frac{2\sqrt{3}}{3}$$
$$\cos(60°) = \frac{T_2}{T_3} \implies T_2 = T_3 \times \cos(60°) = \frac{1}{2} \times \frac{2\sqrt{3}}{3}\,m_g = \frac{\sqrt{3}}{3}\,m_g\,\text{N}$$
%%/cb%%

%%cb:6.4 c:2%%
## Exemplo 18 — Plano Inclinado
%%/cb%%

%%cb:6.1.9 c:3%%
### $$\vec{F}_R = m \times \vec{a} = 0 \implies \text{em repouso}$$
$$\vec{F}_{Rx} = 0 \implies T - P_x = 0 \implies T = P_x = m \times g \times \sin(\alpha)\,(\text{N})$$

$$\vec{F}_{Ry} = 0 \implies N - P_y = 0 \implies N = P_y = m \times g \times \cos(\alpha)\,(\text{N})$$

Onde: $P_x = P \times \sin(\alpha) = m \times g \times \sin(\alpha)$ e $P_y = P \times \cos(\alpha) = m \times g \times \cos(\alpha)$

%%/cb%%

%%cb:6.5 c:2%%
## Exemplo 19
%%/cb%%

%%cb:6.5.1 c:3%%
### $$T_{balde} = T_{carro}$$
$$T = P_{balde} = m_B \times g \qquad T = P_x = m_A \times g \times \sin(15°)$$

$$\frac{m_C}{m_B} = \sin(15°) \implies m_C = \sin(15°) \times m_B$$

$$P_x = m_A \times g \times \sin(15°), \quad P_y = m_A \times g \times \cos(15°)$$

%%/cb%%

%%cb:6.6 c:2%%
## Exemplo 20
%%/cb%%

%%cb:6.6.1 c:3%%
### a)
$$
\begin{align*}
  &v^2 = v_0^2 + 2 \times a \times \Delta x \\ 
  &0 = -10^2 + 2 \times a \times 25 \\
  &a = \frac{100}{50} = 2\,\text{m/s}^2
\end{align*}
$$
$$
\begin{align*}
  &F_R = m \times a\\
  &T - m_2 g = m \times a\\
  &T = m_2 g + m \times a\\
  &T = m_2(g + a) \\
  &T = 800(9.8 + 2) \\
  &T = 800 \times 7.8 \\
  &T = 9440\,\text{N}
\end{align*}
$$

%%/cb%%

%%cb:6.6.2 c:3%%
### b)
$$m = 65\,\text{kg}, \quad a = 2\,\text{m/s}^2$$

$$
\begin{align*}
  &F_R = m_{pessoa} \times a \\
  &N - P_p = m_{pessoa} \times a \\
  &N = m_{pessoa}(a + g) \\ 
  &N = 65(2 + 9.8) \\
  &N = 65 \times 11.8\\ 
  &N = 767\,\text{N}
\end{align*}
$$

%%/cb%%

%%cb:6.7 c:2%%
## Exemplo 21 — 2.ª Lei de Newton
%%/cb%%

%%cb:6.7.1 c:3 label:nota%%
2.ª Lei de Newton; 3.ª Lei de Newton serve mais para interpretação, para perceber a direção da força.
%%/cb%%

%%cb:6.7.2 c:3%%
### a)
$$\vec{F}_R = \vec{N}_A - \vec{P}_A + \vec{N}_B - \vec{P}_B + \vec{F}_{aplicada} = 12\,\text{N}$$

$$F_R = m \times a \implies (m_A + m_B) \times a = 12 \implies (2 + 1) \times a = 12 \implies a = 4\,\text{m/s}^2
$$

%%/cb%%

%%cb:6.7.3 c:3%%
### b)
$$F_{AB} = m_B \times a = 1 \times 4 = 4\,\text{N}$$

%%/cb%%

%%cb:6.7.4 c:3%%
### c) — 3.ª Lei de Newton
$$F_{BA} = -F_{AB} = -4\,\text{N}$$

%%/cb%%

%%cb:6.8 c:2%%
## Exercício 22
%%/cb%%

%%cb:6.8.1 c:3%%
### **Sistema A (horizontal):**
$$F_R = m_A \times a \implies N_A - P_A + T_A = m_A \times a\,(\text{N})$$

**Sistema B (vertical):**

$$F_R = m_B \times a \implies P_B - T = m_B \times a$$

$$T = m_B \times g - m_B \times a = m_B(g - a)$$

Sistema conjunto:

$$m_A \times a = m_B \times g - m_B \times a + m_B \times g$$

$$a(m_A + m_B) = m_B \times g + m_B \times g$$

$$a(m_A - m_B) = m_B \times g$$

$$\boxed{a = \frac{m_B \times g}{m_A - m_B}\,\text{m/s}^2}$$

%%/cb%%

%%cb:6.9 c:2%%
## Ficha 3 (continuação)
%%/cb%%

%%cb:6.9.1 c:3%%
### Exercício 11
%%/cb%%

%%cb:6.9.1.1 c:4%%
$$m_C = 10{,}5\,\text{kg}, \quad m_N = 9{,}05 \times 10^4\,\text{kg}$$
$$a_C = \frac{80}{10{,}5} \approx 0{,}762\,\text{m/s}^2$$
$$a_N = \frac{80}{9{,}05 \times 10^4} \approx 8{,}84 \times 10^{-4}\,\text{m/s}^2$$
%%/cb%%

%%cb:__new__1777017789421 c:2%%
## Ficha 4
%%/cb%%

%%cb:7 c:1%%
# Aula 10/04/2026
%%/cb%%

%%cb:7.1 c:2%%
## Forças de Atrito
- **Estática** → em repouso
- **Cinética** → uniforme / acelerado / em movimento

Normal: $\vec{N}$; Força de Atrito sempre perpendicular ao solo.

**Estática:** Peso → Atrito → Força Normal → Força Atrito → contrária ao movimento

**Fórmula do atrito estático máximo:**

$$|\vec{F}_{a,e(\max)}| = \mu_e |\vec{F}_N|$$

Onde:

- $\vec{F}_{ae}$ → força de atrito estática
- $\vec{F}_N$ → Normal
- $\mu_e$ → coeficiente de atrito máximo estático

$$\Rightarrow \mu_e = \frac{|\vec{F}_{a,e(\max)}|}{|N|}$$

%%/cb%%

%%cb:7.1.1 c:3 label:nota%%
Leis de Newton não vão estar todas — é preciso saber de cor.
%%/cb%%

%%cb:7.2 c:2%%
## Atrito Cinético
$$|\vec{F}_{a,c(\max)}| = \mu_c |\vec{F}_N|$$

%%/cb%%

%%cb:7.2.1 c:3 label:nota%%
Em PDF — última linha — importante pode sair no teste.
%%/cb%%

%%cb:7.3 c:2%%
## Exemplo 23
$$P_{esf} = 500\,\text{N}$$

%%/cb%%

%%cb:7.3.1 c:3 label:nota%%
Vai sair no teste com ângulo. Ao fazer disto — meter normal em exercícios que tenham pontos.
%%/cb%%

%%cb:7.3.2 c:3%%
### a) — Coeficientes de atrito
$$\mu_e = \frac{230}{500} = 0{,}46, \quad \mu_c = \frac{200}{500} = 0{,}4$$

%%/cb%%

%%cb:7.3.3 c:3%%
### b) — Com força aplicada a 30° para cima
$$\vec{F}_{aplix} = \vec{F}_{apli} \times \cos(30°) = \frac{\sqrt{3}}{2} \times \vec{F}_{apli}$$

$$\vec{F}_{apliy} = \vec{F}_{apli} \times \sin(30°) = \frac{\vec{F}_{apli}}{2}$$

$$N = P - F_{apliy} = 500 - \frac{F_{apli}}{2}$$

**1.º Estático:**

$$|F_{apli}| \leq \mu_e \times |N| \implies |F_{apli}| \leq 0{,}46 \times \left(500 - \frac{F_{apli}}{2}\right)$$

$$F_{apli} \times \frac{\sqrt{3}}{2} + 0{,}23\,F_{apli} \leq 300 \implies F_{apli} \approx 209{,}9\,\text{N}$$

**2.º Cinético:**

$$|F_{apli}| = 0{,}4 \times \left(500 - \frac{F_{apli}}{2}\right) \implies F_{apli} \times \frac{\sqrt{3}}{2} + 0{,}2\,F_{apli} = 0{,}4 \times 500$$

$$F_{apli} = \frac{200}{1{,}066} \approx 187{,}6\,\text{N}$$

%%/cb%%

%%cb:7.4 c:2%%
## Exemplo 24 — Plano Inclinado com Atrito
$$\mu_e = 0{,}46, \quad \mu_c = 0{,}4$$

$$P = m \times g = 500 \times 9{,}8 \implies m \approx 51{,}02\,\text{kg}$$

$$P_x = P \times \sin(\alpha) = 500\,\sin(\alpha), \quad P_y = P \times \cos(\alpha) = 500\,\cos(\alpha)$$

$$N = -P_y \implies |\vec{F}_{a,e(\max)}| = \mu_e \times |N| = 0{,}46 \times 500\,\cos(\alpha)$$

Para o limite de deslizamento ($P_x = F_{ae(\max)}$):

$$500\,\sin(\alpha) = 0{,}46 \times 500 \times \cos(\alpha)$$

$$\frac{\sin(\alpha)}{\cos(\alpha)} = 0{,}46 \implies \tan^{-1}(0{,}46) = \alpha \implies \alpha \approx 24{,}7°$$

$$F_R = m \times a \implies 500\,\sin(24{,}7°) + \mu_c \times (-500\,\cos(24{,}7°)) = 51{,}02 \times a$$

$$a \approx 0{,}534\,\text{m/s}^2$$

%%/cb%%

%%cb:7.5 c:2%%
## Exemplo 25
$$m = 65\,\text{kg}, \quad F_R = 0 \implies F_{RA} + P = 0 \implies P = F_{RA}$$

$$m \times g = D \times v^2 \implies v^2 = \frac{m \times g}{D}$$

$$v = \pm\sqrt{\frac{65 \times 9{,}8}{0{,}25}} \approx 50{,}5\,\text{m/s}$$

%%/cb%%

%%cb:7.6 c:2%%
## Movimento Circular
$$a_c = \frac{v^2}{R} \qquad \text{(2.ª Lei de Newton)}$$

$$\omega = \frac{2\pi}{\text{Período}} \implies a_c = \omega^2 \times R$$

%%/cb%%

%%cb:7.6.1 c:3 label:nota%%
Saber fórmulas de memória.
%%/cb%%

%%cb:7.7 c:2%%
## Exemplo 26 — Pêndulo Cónico
$$\sin\alpha = \frac{\text{Raio}}{L} \implies \text{Raio} = L \times \sin(\alpha)$$

Componente vertical (em repouso):

$$T_y = P \implies T \times \cos(\alpha) = m \times g$$

Componente horizontal (centrípeta) — 2.ª LN:

$$F_R = T_x = T \times \sin(\alpha)$$

$$m \times a_c = T_x \times \sin(\alpha) \implies \omega^2 \times R \times m = T_x \times \sin(\alpha)$$

$$\left(\frac{2\pi}{\text{Período}}\right)^2 \times L \times \sin(\alpha) \times m = \frac{m \times g}{\cos(\alpha)} \times \sin(\alpha)$$

$$\frac{4\pi^2}{\text{Período}^2} = \frac{g}{L\,\cos(\alpha)}$$

$$\text{Período}^2 = \frac{L\,\cos(\alpha) \times 4\pi^2}{g}$$

$$\boxed{\text{Período} = 2\pi\sqrt{\frac{L\,\cos(\alpha)}{g}}}$$

%%/cb%%

%%cb:7.7.1 c:3 label:nota%%
Perceber o que fazem os casos com números e os passos a tomar.
%%/cb%%

%%cb:7.8 c:2%%
## Ficha Exercício 5
%%/cb%%

%%cb:7.8.1 c:3%%
### Exercício 1
$$m = 11{,}2\,\text{kg}, \quad P = 11{,}2 \times 9{,}8 = 109{,}76\,\text{N}$$

%%/cb%%

%%cb:7.8.1.1 c:4%%
#### a)
$F_{apli} = 0{,}2 \times 109{,}76 \approx 21{,}96\,\text{N}$

%%/cb%%

%%cb:7.8.1.2 c:4%%
#### b)
%%/cb%%

%%cb:7.8.1.2.1 c:5 label:rever%%
rever
%%/cb%%

%%cb:7.8.2 c:3%%
### Exercício 2
%%/cb%%

%%cb:7.8.2.1 c:4%%
### a)
$$P = 40\,\text{N}, \quad \mu_e = 0{,}4, \quad \mu_c = 0{,}2, \quad \vec{F}_{apli} = 0$$

%%/cb%%

%%cb:7.8.2.2 c:4%%
### b)
O que é a força horizontal?

%%/cb%%

%%cb:7.8.2.3 c:4%%
### c)
%%/cb%%

%%cb:7.8.2.4 c:4%%
### d)
%%/cb%%

%%cb:7.8.2.5 c:4%%
### e)
%%/cb%%

%%cb:7.8.3 c:3%%
### Exercício 3
%%/cb%%

%%cb:7.8.3.1 c:4%%
### a)
$$m = 45\,\text{kg}, \quad P = 441\,\text{N}$$

$$\mu_e = \frac{370}{441} \approx 0{,}77, \quad \mu_c = \frac{208}{441} \approx 0{,}472$$

%%/cb%%

%%cb:7.8.3.2 c:4%%
### b)
%%/cb%%

%%cb:7.8.3.3 c:4%%
### c)
%%/cb%%

%%cb:7.8.4 c:3%%
### Exercício 4
(sem resposta)

%%/cb%%

%%cb:8 c:1%%
# Aula - 17/04/2026
%%/cb%%

%%cb:8.1 c:2%%
Aula de revisões, efetuado alguns exercícios de preparação para o teste
%%/cb%%