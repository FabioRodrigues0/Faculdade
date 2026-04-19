%%cb:1 c:1%%
# Aula — 23/02/2026
%%/cb%%

%%cb:1.1 c:2%%
## Revisões AM1
%%/cb%%

%%cb:1.1.1 c:3%%
### O que muda quando numa função tem duas variáveis em vez de uma?
- Domínio
- Gráfico
- Integração    
- Dimensão
- Geometria
- Vetor

%%/cb%%

%%cb:1.1.1.1 c:4%%
- Domínio
%%/cb%%

%%cb:1.1.1.1.1 c:5%%
**Corretas:**
- Domínio
- Gráfico
- Geometria
%%/cb%%

%%cb:1.1.2 c:3%%
### A temperatura numa sala?
- Escalar    
- Vetorial

%%/cb%%

%%cb:1.1.2.1 c:4%%
- Escalar
%%/cb%%

%%cb:1.1.2.1.1 c:5%%
**Correta:**
- Escalar
%%/cb%%

%%cb:1.1.3 c:3%%
### A força aplicada a um objeto?
- Escalar    
- Vetorial

%%/cb%%

%%cb:1.1.3.1 c:4%%
- Vectorial
%%/cb%%

%%cb:1.1.3.1.1 c:5%%
**Correta:**
- Vetorial
%%/cb%%

%%cb:1.1.4 c:3%%
### Quantos valores tem um pixel?
- 3 valores numéricos
- ...

%%/cb%%

%%cb:1.1.4.1 c:4%%
- 3 valores numérico
%%/cb%%

%%cb:1.1.4.1.1 c:5%%
Correta:
- 3 valores numéricos
%%/cb%%

%%cb:1.1.5 c:3%%
### Domínio de uma função representa?
- Valores de input
- ...

%%/cb%%

%%cb:1.1.5.1 c:4%%
- valores de input
%%/cb%%

%%cb:1.1.5.1.1 c:5%%
**Correta:**
- Valores de input
%%/cb%%

%%cb:1.1.6 c:3%%
### O que acontece quando o input é inválido?
%%/cb%%

%%cb:1.1.6.1 c:4%%
Erro
%%/cb%%

%%cb:1.1.6.1.1 c:5%%
**Correta:**
- Erro
%%/cb%%

%%cb:1.2 c:2%%
## Funções de duas variáveis
$f(x,y)$ onde $(x,y) \in D$  
$f: D \subset \mathbb{R}^2 \to \mathbb{R}$  
$(x,y) \to z = f(x,y)$

%%/cb%%

%%cb:1.2.1 c:3%%
### Representação (fluxo)
```mermaid
flowchart LR
	dominio(["`D:
	a
	b`"])
    contradominio(["`CD:
    f(a)
    f(b)`"])
    dominio --> contradominio;
```
⚠️ IMPORTANTE: adicionar gráfico (superfície)

%%/cb%%

%%cb:1.2.2 c:3%%
### Escalar vs Vetorial
- $f: \mathbb{R}^n \to \mathbb{R}$ → **Escalar**
- $f: \mathbb{R}^n \to \mathbb{R}^n$ → **Vetorial**

%%/cb%%

%%cb:1.2.2.1 c:4%%
⚠️ Nota:
Função vetorial pode ser $\mathbb{R}^n \to \mathbb{R}^m$
%%/cb%%

%%cb:1.2.3 c:3%%
### Restrições de domínio
- Denominador $\neq 0$
- Raiz quadrada $\geq 0$
- Raiz cúbica → sem restrição
- Logaritmos:
    - argumento $> 0$
    - base $> 0$ e $\neq 1$

%%/cb%%

%%cb:1.2.4 c:3%%
### Exemplo sem restrições
$f(x,y)=x^2+y^2$

- Domínio: $\mathbb{R}^2$
- Contradomínio: $\mathbb{R}^+$

%%/cb%%

%%cb:1.2.4.1 c:4 label:nota%%
Parecido com uma circunferência, pelo que os outros e prof. disseram não entendi a referencia mas a mim fez me lembrar do teorema de Pitágoras.
%%/cb%%

%%cb:1.2.5 c:3%%
### Domínios com restrições
%%/cb%%

%%cb:1.2.5.1 c:4%%
#### ### Seja $f$ definida em $\mathbb{R}^2$ por $f(x,y) = \sqrt{x^2+y^2-9}$
Restrição: 
$$
\begin{align}
	x^2 + y^2 -9 &\geq 0\\
	x^2+y^2  &\geq 9
\end{align}
$$
$Df:\{(x,y) \in \mathbb{R}^2 \space | \space x^2+y^2 \geq 9\}$


```desmos-graph
left=-5; right=5
top=5; bottom=-5
---
x^2 + y^2 \geq 9
```

%%/cb%%

%%cb:1.2.5.1.1 c:5%%
Fica como um buraco negro todo a volta é o domínio mas dentro do circulo são os valores invalidos
%%/cb%%

%%cb:1.2.5.2 c:4%%
#### Seja $f$ definida em $\mathbb{R}^2$ por $f(x,y) = \sqrt{9-x^2+y^2}$
Restrição:  
$$
\begin{align}
	9 - x^2 + y^2 &\geq 0\\
	x^2+ y^2 &\leq 9
\end{align}
$$

$Df:\{(x,y) \in \mathbb{R}^2 \space | \space x^2+y^2 \leq 9\}$

```desmos-graph
left=-5; right=5
top=5; bottom=-5
---
x^2 + y^2 \leq 9
```

%%/cb%%

%%cb:1.2.5.2.1 c:5%%
Como as variáveis estão a subtrair a constante então diferente do anterior neste o domínio é dentro do circulo
%%/cb%%

%%cb:1.2.5.3 c:4%%
#### Seja $f$ definida em $\mathbb{R}^2$ por $f(x,y) = \ln(x-y)$
Restrição:  
$$
\begin{align}
	x-y &\gt 0\\
	-y &\gt -x\\
	y &\lt x
\end{align}
$$

$Df:\{(x,y) \in \mathbb{R}^2 \space | \space y \lt x\}$

```desmos-graph
left=-5; right=5
top=5; bottom=-5
---
\log(x-y) \gt 0
```

%%/cb%%

%%cb:1.2.5.4 c:4%%
#### Seja $f$ definida em $\mathbb{R}^2$ por $f(x,y) = \frac{xy}{\sqrt{x^2-y^2}}$
Restrição:  
$$
\begin{align}
	x^2-y^2 &\gt 0\\
	-y^2 &\gt -x^2\\
	y^2 &\lt x^2
\end{align}
$$

$Df:\{(x,y) \in \mathbb{R}^2 \space | \space y^2 \lt x^2\}$

```desmos-graph
left=-5; right=5
top=5; bottom=-5
---
x^2-y^2 \gt 0
```

%%/cb%%

%%cb:1.2.5.5 c:4%%
#### Seja $f$ definida em $\mathbb{R}^2$ por $f(x,y) = \frac{1}{\sqrt{x^2+y^2-25}}$
Restrição:  
$$
\begin{align}
	x^2+y^2 -25 &\gt 0\\
	x^2+y^2 &\gt 25
\end{align}
$$

$Df:\{(x,y) \in \mathbb{R}^2 \space | \space x^2+y^2 \gt 25\}$

```desmos-graph
left=-10; right=10
top=10; bottom=-10
---
x^2+y^2 \gt 25
```

%%/cb%%

%%cb:1.2.5.5.1 c:5%%
Valores no tracejado não pertencem
%%/cb%%

%%cb:1.2.5.6 c:4%%
#### Seja $f$ definida em $\mathbb{R}^2$ por $f(x,y) = \log(9-x^2-9y^2)$
Restrição:  
$$
\begin{align*}
	9-x^2-9y^2 &\gt 0 \\
	-x^2-9y^2 &\gt -9 \\
	x^2-9y^2 &\lt 9 \\
	\frac{x^2}{9} + \frac{y^2}{1} &\lt 1
\end{align*}
$$

$Df:\{(x,y) \in \mathbb{R}^2 \space | \space \frac{x^2}{9} + \frac{y^2}{1} \lt 1\}$

```desmos-graph
left=-10; right=10
top=10; bottom=-10
---
\frac{x^2}{9} +\frac{y^2}{1} \lt 1
```

%%/cb%%

%%cb:1.2.5.6.1 c:5 label:rever%%
##### Pode sair no teste
$f:g \to \frac{x^2}{a^2} + \frac{y^2}{b^2} \lt 1$

%%/cb%%

%%cb:1.2.5.7 c:4%%
#### Função de Ramos
$$
f(x,y) = \begin{cases}
	\frac{x+y}{\sqrt{x^2-y^2}} &\quad se \space (x,y) \neq (0,0) \\
	\\
	1 &\quad se \space (x,y) = (0,0)
\end{cases} 
$$

Restrição:

$x^2 + y^2 \gt 0 \to$ unico ponto que não pode ser é $(0,0)$ então é $\mathbb{R}^2 \setminus \{0,0\}$

$Df:\{(x,y) \in \mathbb{R}^2 \setminus \{(0,0)\} \in \{(0,0)\}$

%%/cb%%

%%cb:2 c:1%%
# Aula - 24/02/2026
%%/cb%%

%%cb:2.1 c:2%%
Apresentação dos relatórios de grupo, após isso pequena introdução as funções  de varias variáveis
%%/cb%%

%%cb:3 c:1%%
# Aula — 03/03/2026
%%/cb%%

%%cb:3.1 c:2%%
## Distância
%%/cb%%

%%cb:3.1.1 c:3%%
### Em $\mathbb{R}$:
$d(p,x)=|x-p|$

%%/cb%%

%%cb:3.1.2 c:3%%
### Em $\mathbb{R}^2$:
$\sqrt{(x-P)^2+(y-Q)^2}$

!IMPORTANTE: tinha um gráfico no caderno, ver como inserir aqui

%%/cb%%

%%cb:3.1.3 c:3%%
### Em $\mathbb{R}^3$:
$\sqrt{(x-P_1)^2+(y-P_2)^2+(z-P_3)^2}$

%%/cb%%

%%cb:3.1.4 c:3%%
### Em R^n:
$d(P_1, P_n) = \sqrt{(x_1 - P_1)^2 + (x_2 - P_2)^2 + \space ... \space (x_n - P_n)^2 }$

!IMPORTANTE: adicionar grafico

%%/cb%%

%%cb:3.2 c:2%%
## Revisões limites
%%/cb%%

%%cb:3.2.1 c:3%%
### Propriedades dos Limites:
Se
$$
\begin{align*}
\lim_{(x,y)} \to (P,Q) &f(x,y) = L1 \\
&\text{e}\\
\lim_{(x,y)} \to (P,Q) &g(x,y) = L2
\end{align*}
$$ 

Soma:          $\lim_{(x,y)} \to (P,Q) (f+g) = L1 + L2$
 
Produto:       $\lim_{(x,y)} \to (P,Q) (f.g) = L1 . L2$

Quociente:     $\lim_{(x,y)} \to (P,Q) \frac{f}{g} = \frac{L1}{L2}$
 
Com Constante: $\lim_{(x,y)} \to (P,Q) Kf = K\lim_{(x,y)} \to (P,Q) f = KL1$

%%/cb%%

%%cb:3.2.2 c:3%%
### Exemplo:
$\lim_{(x,y)} \to (1,-1) \frac{3x^2(y^2-1)}{xy^2(y+1)}$

%%/cb%%

%%cb:3.2.2.1 c:4%%
$\lim_{(x,y)} \to (1,-1) \frac{3x^2(y^2-1)}{xy^2(y+1)} = \frac{0}{0}$
$\lim_{(x,y)} \to (1,-1) \frac{3x^2(y^2-1)}{xy^2(y+1)} = \frac{3x^2(y-1)(\cancel{y+1})}{xy^2(\cancel{y+1})} = \frac{3(-2)}{1(-1)^2} = \frac{-6}{1} = -6$
%%/cb%%

%%cb:3.3 c:2%%
## Teste dos dois caminhos
%%/cb%%

%%cb:3.3.1 c:3%%
### Como funciona:
**Substituir o y pelo que ele equivale**

**Para Retas:**
- $y = mx$
  
**Para Parabolas:**
- $y = mx^2$

%%/cb%%

%%cb:3.3.1.1 c:4%%
#### Exemplo
$$
	\lim_{(x,y)\to (0,0)} \frac{x^2y}{x^2+y^2} 
$$
==1ºRetas:==
$\lim_{(x,y)\to (0,0)} \frac{x^2(mx)}{x^2+(mx)^2} = 	\lim_{(x,y)\to (0,0)} \frac{x^3m}{x^2+m^2x^2} = \lim_{(x,y)\to (0,0)} \frac{\cancel{x^3}m}{\cancel{x^2}(1+m^2)} = \lim_{(x,y)\to (0,0)} \frac{xm}{1+m^2} = 0$

==2ºParabolas==
$\lim_{(x,y)\to (0,0)} \frac{x^2(mx^2)}{x^2+(mx^2)^2} = \lim_{(x,y)\to (0,0)} \frac{x^4m}{x^2+m^2x^4} = \lim_{(x,y)\to (0,0)} \frac{\cancel{x^4}m}{\cancel{x^2}(1+x^2m^2)} = \lim_{(x,y)\to (0,0)} \frac{x^2m}{1+x^2m^2} = 0$

%%/cb%%

%%cb:3.3.1.1.1 c:5%%
**==Limite Existe==**
Porque convergem os dois para o mesmo zero.
%%/cb%%

%%cb:3.3.1.1.2 c:5 label:nota%%
⚠️ Diferente → não existe  
Igual → pode existir
%%/cb%%

%%cb:4 c:1%%
# Aula — 09/03/2026
%%/cb%%

%%cb:4.1 c:2%%
## Exercício 1:
$\lim_{(x,y) \to (0,0)} \space \frac{x^2y}{x^4 + y^2}$ existe?

%%/cb%%

%%cb:4.1.1 c:3%%
### Reta
$$
\begin{align*}
   &\lim_{(x,y) \to (0,0)} \space \frac{x^2(mx)}{x^4 + (mx)^2} = \lim_{(x,y) \to (0,0)} \space \frac{x^3m}{x^4 + m^2x^2} = \lim_{(x,y) \to (0,0)} \space \frac{\cancel{x^3}m}{\cancel{x^2}(x^2 + m^2} \\ 
   <=> &\lim_{(x,y) \to (0,0)} \space \frac{xm}{x^2 + m^2} = \lim_{(x,y) \to (0,0)} \space \frac{0m}{0 + m^2} = \lim_{(x,y) \to (0,0)} \space \frac{0}{m^2} = 0
\end{align*}
$$

%%/cb%%

%%cb:4.1.2 c:3%%
### Parabola
$$
\begin{align*}
   &\lim_{(x,y) \to (0,0)} \space \frac{x^2(mx^2)}{x^4 + (mx^2)^2} = \lim_{(x,y) \to (0,0)} \space \frac{x^4m}{x^4 + m^2x^4} = \lim_{(x,y) \to (0,0)} \space \frac{x^4m}{x^4(1 + m^2} \\ 
   <=> &\lim_{(x,y) \to (0,0)} \space \frac{\cancel{x^4}m}{\cancel{x^4}(1 + m^2} = \lim_{(x,y) \to (0,0)} \space \frac{m}{1 + m^2}
\end{align*}
$$

%%/cb%%

%%cb:4.1.2.1 c:4 label:nota%%
Depende do valor de $m$ cada valor converge para um numero diferente
%%/cb%%

%%cb:4.1.3 c:3%%
### R:
Conclusão não existe limite

%%/cb%%

%%cb:4.2 c:2%%
## Exercício 2:
Considerar a função definida por:
$$
  f(x,y) =
  \begin{cases}
    \begin{align*}
      \frac{xy}{2x^2+y^2} &\space se (x,y) \neq (0,0) \\
      \\
      0 \quad \quad \quad &\space se (x,y) = 0
    \end{align*}
  \end{cases}
$$

%%/cb%%

%%cb:4.2.1 c:3%%
### Reta
$$
\lim_{(x,y) \to (0,0)} \frac{x(xm)}{2x^2+(mx)^2} = \lim_{(x,y) \to (0,0)} \frac{x(\cancel{x^2}m)}{\cancel{x^2}(2+m^2)} = \frac{m}{2+m^2} 
$$

%%/cb%%

%%cb:4.2.1.1 c:4%%
#### R:
Não existe limite!

%%/cb%%

%%cb:4.3 c:2%%
## Exercício 3:
Verifique se o limite desta função $\lim_{(x,y) \to (0,0)} \frac{xy^2}{x^2+y^2}$ existe ou não através dos seguintes caminhos:
reta $\to y=0$
parabola $\to y=x^2$

%%/cb%%

%%cb:4.3.1 c:3%%
### Reta
$y=0$

$$
\lim_{(x,y) \to (0,0)} \frac{xy^2}{x^2+y^2} = \lim_{(x,y) \to (0,0)} \frac{x0^2}{x^2+0^2} = \frac{0}{x^2} = 0
$$

%%/cb%%

%%cb:4.3.2 c:3%%
### Parabola
$y=x^2$
$$
\lim_{(x,y) \to (0,0)} \frac{xy^2}{x^2+y^2} = \lim_{(x,y) \to (0,0)} \frac{x(x^2)^2}{x^2+(x^2)^2} = \lim_{(x,y) \to (0,0)} \frac{x^5}{x^2+x^4} = \lim_{(x,y) \to (0,0)} \frac{\cancel{x^5}}{\cancel{x^2}(1+x^2)} = \lim_{(x,y) \to (0,0)} \frac{\cancel{x^3}}{1+\cancel{x^2}} = \frac{x}{1} = x  
$$

%%/cb%%

%%cb:4.3.2.1 c:4%%
#### R:
Não existe limite!

%%/cb%%

%%cb:4.4 c:2%%
## Exercício 4:
Considerar a função $f(x,y) = \frac{x^2y}{x^4+y^2}$

%%/cb%%

%%cb:4.4.1 c:3%%
### a)
Verifique o limite quando $(x,y) \to (0,0)$ pelos caminhos específicos de $y=0$ e $y=x^3$

%%/cb%%

%%cb:4.4.1.1 c:4%%
#### Reta:
$y=0$
$$
  \lim_{(x,y) \to (0,0)} \frac{x^2y}{x^2+y^2} = \frac{x^2.0}{x^2+0^2} = \frac{\cancel{x^2}}{\cancel{x^4}} = \frac{0}{x^2} = 0
$$

%%/cb%%

%%cb:4.4.1.1.1 c:5 label:nota%%
Da mesmo que ao cortar se restar algo para os dois valores
%%/cb%%

%%cb:4.4.1.2 c:4%%
#### Parabola:
$y=x^3$
$$
  \lim_{(x,y) \to (0,0)} \frac{x^2y}{x^2+y^2} = \frac{x^2x^3}{x^2+(x^3)^2} = \frac{x^{10}}{x^4 + x^6} = \frac{\cancel{x^10}}{\cancel{x^4}(1+ x^2)} = \frac{x^6}{1+x^2} = 0
$$

%%/cb%%

%%cb:4.4.1.2.1 c:5 label:nota%%
Possivelmente isto esta errado primeiro no caderno ao passar para aqui vi que no caderno quando mudei de y para o x^3 tinha mudado de produto para soma pondo x^2 + x^3 com isso na operação dava x^5 mas ajustei para produto e adaptei para o x^{10} mas depois volto a me enganar e faço soma e não distributiva, por isso toda esta resolução esta mal feita no caderno deixa-se assim porque foi assim que fiz mas fica registrado como sendo erra
%%/cb%%

%%cb:4.4.2 c:3%%
### b)
Em seguida analise o limite para as famílias gerias da curva $y=mx$ e $y=mx^2$

%%/cb%%

%%cb:4.4.2.1 c:4%%
#### Retas:
$y=mx$

$$
  \lim_{(x,y) \to (0,0)} \frac{x^2(mx)}{x^4+(mx)} = \lim_{(x,y) \to (0,0)} \frac{x^3}{x^4+m^2x^2} = \lim_{(x,y) \to (0,0)} \frac{x^3}{x^2(x^2+m^2} =  \lim_{(x,y) \to (0,0)}\frac{xm}{x^2+m^2} = 0
$$

%%/cb%%

%%cb:4.4.2.1.1 c:5%%
Depende do valor atribuído para m
%%/cb%%

%%cb:4.4.3 c:3%%
### c)
%%/cb%%

%%cb:4.4.3.1 c:4%%
#### R:
Pelo teste dos dois caminhos não existe limite

%%/cb%%

%%cb:5 c:1%%
# Aula - 10/03/2026
%%/cb%%

%%cb:5.1 c:2%%
Finalização dos relatórios de grupo e apresentação dos mesmos
%%/cb%%

%%cb:6 c:1%%
# Aula - 12/03/2026
%%/cb%%

%%cb:6.1 c:2%%
## Limites Iterados
$$
\underbrace{\lim_{(x,y) \to (P,Q)} f(x,y) = f(P,Q)}_{\text{limite duplo}}
$$

Se $\lim_{(x,y) \to (P,Q)} f(x,y)$ existe então é único

Se $\lim_{(x,y) \to (P,Q)} f(x,y) = L$ existe então também existem os ==Limites Iterados== e são iguais

$$
  \lim_{x \to P} \Big[ \lim_{y \to Q} f(x,y) \Big] = \lim_{y \to Q} \Big[ \lim_{x \to P} f(x,y) \Big]
$$

%%/cb%%

%%cb:6.1.1 c:3%%
### Exemplo:
$$
\lim_{(x,y) \to (P,Q)} \frac{x-y}{x+y}
$$

%%/cb%%

%%cb:6.1.1.1 c:4%%
#### Iterado:
$$
  \lim_{x \to 0} \Big[ \lim_{y \to 0} \frac{x-y}{x+y} \Big]
$$

%%/cb%%

%%cb:6.1.1.1.1 c:5%%
##### Resolução
$$
\begin{align*}
  \lim_{x \to 0} \Big[\underbrace{\lim_{y \to 0} \frac{x-y}{x+y}}_{\lim_{y \to 0} \frac{x}{x}}\Big]\\
  \\
  \frac{x}{x} = 1 = 1
\end{align*}
$$

%%/cb%%

%%cb:6.1.1.1.1.1 c:6 label:nota%%
Da função original remove-se a parte que corresponde ao limite que esta fora do parenteces
%%/cb%%

%%cb:6.1.1.2 c:4%%
#### Iterado:
$$
  \lim_{y \to 0} \Big[ \lim_{x \to 0} \frac{x-y}{x+y} \Big]
$$

%%/cb%%

%%cb:6.1.1.2.1 c:5%%
##### Resolução
$$
\begin{align*}
    \lim_{y \to 0} \Big[\underbrace{\lim_{x \to 0} \frac{x-y}{x+y}}_{\lim_{x \to 0} \frac{-y}{y}}\Big]\\
  \\
  \frac{-y}{y} = -1 = -1
\end{align*}
$$

%%/cb%%

%%cb:6.1.1.2.2 c:5%%
##### Conclusão:
$$
    \lim_{x \to 0} \Big[ \lim_{y \to 0} f(x,y) \Big] \neq \lim_{y \to 0} \Big[ \lim_{x \to 0} f(x,y) \Big]
$$

Portanto Limite não existe

%%/cb%%

%%cb:6.2 c:2%%
## ### Exercício — Apenas pela técnica do limite iterado
$$\lim_{(x,y)\to(0,0)} \frac{2x^2 - y^2}{x^2 + 3y^2}$$

%%/cb%%

%%cb:6.2.1 c:3%%
### a)
$\displaystyle\lim_{x \to 0}\left[\lim_{y \to 0} \frac{2x^2-y^2}{x^2+3y^2}\right]$

%%/cb%%

%%cb:6.2.1.1 c:4%%
#### Resolução
Limite interno ($y \to 0$):

$$\frac{2x^2 - 0}{x^2 + 0} = \frac{2x^2}{x^2} = 2$$

Limite externo ($x \to 0$): $\displaystyle\lim_{x \to 0} 2 = 2$

%%/cb%%

%%cb:6.2.2 c:3%%
### b)
$\displaystyle\lim_{y \to 0}\left[\lim_{x \to 0} \frac{2x^2-y^2}{x^2+3y^2}\right]$

%%/cb%%

%%cb:6.2.2.1 c:4%%
#### Resolução
Limite interno ($x \to 0$):

$$\frac{0 - y^2}{0 + 3y^2} = \frac{-y^2}{3y^2} = -\frac{1}{3}$$

Limite externo ($y \to 0$): $\displaystyle\lim_{y \to 0} \left(-\frac{1}{3}\right) = -\frac{1}{3}$

%%/cb%%

%%cb:6.2.3 c:3%%
### Conclusão:
Não existe limite pois são diferentes

%%/cb%%

%%cb:6.3 c:2%%
## Exercício: Duas Técnicas em Simultâneo
%%/cb%%

%%cb:6.3.1 c:3%%
### a)
$\displaystyle\lim_{(x,y)\to(0,0)} \frac{x^2}{x^2+y^2}$

%%/cb%%

%%cb:6.3.1.1 c:4%%
#### Limites iterados:
$$\lim_{x \to 0}\left[\lim_{y \to 0} \frac{x^2}{x^2+y^2}\right] = \lim_{x \to 0}\left[\frac{x^2}{x^2}\right] = \lim_{x \to 0} 1 = 1$$

$$\lim_{y \to 0}\left[\lim_{x \to 0} \frac{x^2}{x^2+y^2}\right] = \lim_{y \to 0}\left[\frac{0}{y^2}\right] = \lim_{y \to 0} 0 = 0$$

%%/cb%%

%%cb:6.3.1.2 c:4%%
#### Famílias
- Retas $y = mx$:

$$\frac{x^2}{x^2 + (mx)^2} = \frac{x^2}{x^2(1+m^2)} = \frac{1}{1+m^2}$$

Depende de $m \to$ **já não é preciso fazer** $y = mx^2$.

%%/cb%%

%%cb:6.3.1.3 c:4%%
#### Conclusão:
Não existe limite

%%/cb%%

%%cb:6.3.1.3.1 c:5 label:nota%%
Neste caso ambos os métodos demonstram que não existe o limite, mas nem sempre é assim, o limite iterado não é 100% correto em verificar isso.
%%/cb%%

%%cb:6.3.2 c:3%%
### b)
$f(x,y) = \dfrac{3xy^2}{x^2+y^2}$

%%/cb%%

%%cb:6.3.2.1 c:4%%
#### Limites iterados:
$$\lim_{x \to 0}\left[\lim_{y \to 0} \frac{3xy^2}{x^2+y^2}\right] = \lim_{x \to 0}\left[\frac{3x \cdot 0}{x^2}\right] = \lim_{x \to 0} 0 = 0$$

$$\lim_{y \to 0}\left[\lim_{x \to 0} \frac{3xy^2}{x^2+y^2}\right] = \lim_{y \to 0}\left[\frac{3y^2}{y^2}\right] = \lim_{y \to 0} 3 = 3$$

%%/cb%%

%%cb:6.3.2.2 c:4%%
#### Famílias
- retas $y = mx$:

$$\frac{3x(mx)^2}{x^2+(mx)^2} = \frac{3m^2x^3}{x^2+m^2x^2} = \frac{3m^2x^3}{x^2(1+m^2)} = \frac{3m^2x}{1+m^2} \xrightarrow{x\to 0} 0$$

- parábolas $y = mx^2$:

$$\frac{3x(mx^2)^2}{x^2+(mx^2)^2} = \frac{3m^2x^5}{x^2+m^2x^4} = \frac{3m^2x^3}{1+m^2x^2} \xrightarrow{x\to 0} 0$$

%%/cb%%

%%cb:6.3.2.2.1 c:5%%
Possível que esteja mal pelo menos parece
%%/cb%%

%%cb:6.4 c:2%%
## Considere a função:
$$
f(x,y) = \frac{xy}{x^2+y^2}, \quad (x,y) \neq (0,0) \qquad \text{e} \qquad f(0,0) = 0
$$

%%/cb%%

%%cb:6.4.1 c:3%%
### a) Calcule os limites iterados:
$$
\lim_{x \to 0}\left[\lim_{y \to 0} \frac{xy}{x^2+y^2}\right] = \lim_{x \to 0}\left[\frac{x \cdot 0}{x^2+0}\right] = \lim_{x \to 0} \frac{0}{x^2} = 0
$$

%%/cb%%

%%cb:6.4.2 c:3%%
### b) Caminhos:
%%/cb%%

%%cb:6.4.2.1 c:4%%
#### Retas
$y = mx$:

$$f(x,mx) = \frac{x(mx)}{x^2+(mx)^2} = \frac{mx^2}{x^2(1+m^2)} = \frac{m}{1+m^2}$$

Depende de $m$ → **já não é preciso fazer** $y = mx^2$.

%%/cb%%

%%cb:6.4.2.2 c:4%%
#### Parabolas
$y = mx^2$ (calculada na mesma):

$$f(x,mx^2) = \frac{x(mx^2)}{x^2+(mx^2)^2} = \frac{mx^3}{x^2+m^2x^4} = \frac{mx}{1+m^2x^2} \xrightarrow{x\to 0} 0$$

%%/cb%%

%%cb:6.5 c:2%%
## Derivadas Parciais
%%/cb%%

%%cb:6.5.1 c:3%%
### Relembrando derivadas:
**Recordando a derivada em AM1:** $\dfrac{df}{dx}$ para $y = f(x)$ — inclinação da tangente à curva.

**Funções de várias variáveis:** $z = f(x,y)$

%%/cb%%

%%cb:6.5.2 c:3%%
### Introdução
$g(x)=f(x,1) \to g'(x) = \frac{\delta f}{\delta x}(x,1)$
$\quad \quad \quad \quad \quad \uparrow$
$\quad \quad \quad \quad \quad \text{porque } y \text{ está fixo a } 1$
Considere uma função de duas variáveis $z=f(x,y)$ representada por uma superfície no espaço tridimensional.

Se fixar o $y=c$, a uma constante, obter a curva dada por:
$$
g(x) = f(x,c)
$$
que é uma função de uma variável

A derivada parcial desta função corresponde a derivada parcial de $f$ em relação a $x$, mantendo $y$ contrante.

$$
g'(x) = \frac{\delta f}{\delta x}(x,c)
$$

$$
  \frac{\delta z}{\delta y} = \frac{\delta f(x,y)}{\delta y} = fy(x,y) \Longrightarrow \text{todas iguais} 
$$

!IMPORTANTE: adicionar o grafico

%%/cb%%

%%cb:6.5.2.1 c:4 label:nota%%
Parecido com limite iterado mas neste caso não e dito como sendo a 0, mesmo sendo feito a zero.
%%/cb%%

%%cb:7 c:1%%
# Aula - 16/03/2026
%%/cb%%

%%cb:8 c:1%%
# Aula - 17/03/2026
%%/cb%%

%%cb:9 c:1%%
# Aula - 23/03/2026
%%/cb%%

%%cb:10 c:1%%
# Aula - 24/03/2026
%%/cb%%

%%cb:11 c:1%%
# Aula - 07/04/2026
%%/cb%%

%%cb:12 c:1%%
# Aula - 13/04/2026
%%/cb%%

%%cb:13 c:1%%
# Aula - 14/04/2026
%%/cb%%