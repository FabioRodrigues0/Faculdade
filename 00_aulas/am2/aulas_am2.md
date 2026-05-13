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
$f(x,y)$ onde $(x,y) in D$  
$f : D subset RR^(2) -> RR$  
$(x,y) -> z = f(x,y)$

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
- $f : RR^(n) -> RR$ → **Escalar**
- $f: RR^n -> RR^n$ → **Vetorial**

%%/cb%%

%%cb:1.2.2.1 c:4%%
⚠️ Nota:
Função vetorial pode ser $RR^n -> RR^m$
%%/cb%%

%%cb:1.2.3 c:3%%
### Restrições de domínio
- Denominador $!= 0$
- Raiz quadrada $gt.eq  0$
- Raiz cúbica → sem restrição
- Logaritmos:
    - argumento $> 0$
    - base $> 0$ e $!= 1$

%%/cb%%

%%cb:1.2.4 c:3%%
### Exemplo sem restrições
$f(x,y)=x^2+y^2$

- Domínio: $RR ^2$
- Contradomínio: $RR ^+$

%%/cb%%

%%cb:1.2.4.1 c:4 label:nota%%
Parecido com uma circunferência, pelo que os outros e prof. disseram não entendi a referencia mas a mim fez me lembrar do teorema de Pitágoras.
%%/cb%%

%%cb:1.2.5 c:3%%
### Domínios com restrições
%%/cb%%

%%cb:1.2.5.1 c:4%%
#### ### Seja $f$ definida em $RR^2$ por $f(x,y) = sqrt{x^2+y^2-9}$
Restrição: 
$$
& x^2 + y^(2) - 9 & >= 0 \ 
& x^2+ y^(2) & >= 9
$$
$D f : {(x,y) in RR^(2) space| space x^(2)+ y^(2) >= 9 }$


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
#### Seja $f$ definida em $RR^2$ por $f(x,y) = sqrt(9-x^2+y^2)$
Restrição:  
$$
9 - x² + y² & >= 0 \ 
x²+ y² & <= 9
$$

$D f : {(x,y) in RR^(2) space | space x^(2)+ y^(2) lt.eq 9 }$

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
#### Seja $f$ definida em $RR^2$ por $f(x,y) = ln(x-y)$
Restrição:  
$$
x - y & gt 0 \ 
- y & gt -x \ 
y & lt x
$$

$D f : {(x,y) in RR^(2) space| space y lt x }$

```desmos-graph
left=-5; right=5
top=5; bottom=-5
---
\log(x-y) \gt 0
```

%%/cb%%

%%cb:1.2.5.4 c:4%%
#### Seja $f$ definida em $RR^2$ por $f(x,y) = frac(x y,sqrt(x^2-y^2))$
Restrição:  
$$
 x^(2)- y^(2) & gt 0 \ 
 - y^(2) & gt- x^(2) \ 
 y^(2) & lt x^(2) 
$$

$D f : {(x,y) in RR^(2) space| space y^(2) lt x^(2)}$

```desmos-graph
left=-5; right=5
top=5; bottom=-5
---
x^2-y^2 \gt 0
```

%%/cb%%

%%cb:1.2.5.5 c:4%%
#### Seja $f$ definida em $RR ^2$ por $f (x,y) = frac(1, sqrt(x^(2)+ y^(2)- 2 5))$
Restrição:  
$$
	x^2+y^2 -25 & gt 0 \
	x^2+y^2 & gt 25
$$

$D f : {(x,y) in RR^(2) space| space x^(2)+ y^(2) gt 25 }$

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
#### Seja $f$ definida em $RR ^2$ por $f(x,y) = log(9-x^2-9y^2)$
Restrição:  
$$
& 9 - x^(2)- 9 y^(2) & gt 0 \ 
& - x^(2)- 9 y^(2) & gt -9 \ 
& x^(2)- 9 y^(2) & lt 9 \ 
& frac(x^(2), 9) + frac(y^(2), 1) & lt 1
$$

$D f : {(x,y) in RR^(2) space| space frac(x^(2), 9) + frac(y^(2), 1) lt 1 }$

```desmos-graph
left=-10; right=10
top=10; bottom=-10
---
\frac{x^2}{9} +\frac{y^2}{1} \lt 1
```

%%/cb%%

%%cb:1.2.5.6.1 c:5 label:rever%%
##### Pode sair no teste
$f : g -> frac(x^(2), a^(2)) + frac(y^(2), b^(2)) lt 1$

%%/cb%%

%%cb:1.2.5.7 c:4%%
#### Função de Ramos
$$
f (x,y) = cases(frac(x + y, sqrt(x^(2)- y^(2))) & quad s e space(x,y) != (0,0),, 1 & quad s e space(x,y) = (0,0)) 
$$

Restrição:

$x^2 + y^2 gt 0 arrow.r $ unico ponto que não pode ser é $(0,0)$ então é $R^2 without  \{0,0\}$

$D f:\{(x,y) in  RR^2 without  \{(0,0)\} in  \{(0,0)\}$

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
### Em $RR$:
$d(p,x)=|x-p|$

%%/cb%%

%%cb:3.1.2 c:3%%
### Em $RR ^2$:
$sqrt((x-P)^2+(y-Q)^2)$

!IMPORTANTE: tinha um gráfico no caderno, ver como inserir aqui

%%/cb%%

%%cb:3.1.3 c:3%%
### Em $RR ^3$:
$sqrt((x-P_1)^2+(y-P_2)^2+(z-P_3)^2)$

%%/cb%%

%%cb:3.1.4 c:3%%
### Em $RR^n$:
$d(P_1, P_n) = sqrt((x_1 - P_1)^2 + (x_2 - P_2)^2 + space ... space (x_n - P_n)^2 )$

!IMPORTANTE: adicionar grafico

%%/cb%%

%%cb:3.2 c:2%%
## Revisões limites
%%/cb%%

%%cb:3.2.1 c:3%%
### Propriedades dos Limites:
Se
$$
#math.equation(block: true, numbering: none)[
$ lim_((x,y)) ->(P,Q) & f(x,y) = L 1 \ & "e" \ lim_((x,y)) ->(P,Q) & g(x,y) = L 2 $
]
$$ 

Soma:          $lim_((x,y)) arrow.r  (P,Q) (f+g) = "L1" + "L2"$
 
Produto:       $lim_((x,y)) arrow.r  (P,Q) (f.g) = "L1" . "L2"$

Quociente:     $lim_((x,y)) arrow.r  (P,Q) f/g = "L1"/"L2"$
 
Com Constante: $lim_((x,y)) -> (P,Q) space  K f = K lim_((x,y)) -> (P,Q) f = K"L1"$

%%/cb%%

%%cb:3.2.2 c:3%%
### Exemplo:
$lim_((x,y)) arrow.r  (1,-1) frac(3x^2(y^2-1), x y^2(y+1))$

%%/cb%%

%%cb:3.2.2.1 c:4%%
$$
lim_((x,y)) -> (1,-1) frac(3x^(2)(y^(2)-1), x y^(2)(y+1)) = 0/0
$$
$$
lim_((x,y)) -> (1,- 1) frac(3 x^(2)(y^(2)- 1), x y^(2)(y + 1)) = frac(3 x^(2)(y - 1)(cancel(y + 1)), x y^(2)(cancel(y + 1))) = frac(3 (- 2), 1 (- 1)^(2)) = frac(- 6, 1) = - 6
$$
%%/cb%%

%%cb:3.3 c:2%%
## Teste dos dois caminhos
%%/cb%%

%%cb:3.3.1 c:3%%
### Como funciona:
**Substituir o y pelo que ele equivale**

**Para Retas:**
- $y = m x$
  
**Para Parabolas:**
- $y = m x ^2$

%%/cb%%

%%cb:3.3.1.1 c:4%%
#### Exemplo
$$
	lim_((x,y)-> (0,0)) frac(x^(2)y, x^(2)+ y^(2))
$$
==1ºRetas:==
$l i m_((x,y)-> (0,0)) frac(x^(2)(m x), x^(2)+ (m x)^(2)) = lim_((x,y)-> (0,0)) frac(x^(3)m, x^(2)+ m^(2)x^(2)) = lim_((x,y)-> (0,0)) frac(cancel(x^(3))m, cancel(x^(2))(1 + m^(2))) = lim_((x,y)-> (0,0)) frac(x m, 1 + m^(2)) = 0$

==2ºParabolas==
$lim_((x,y)-> (0,0)) frac(x^(2)(m x^(2)), x^(2)+ (m x^(2))^(2)) = lim_((x,y)-> (0,0)) frac(x^(4)m, x^(2)+ m^(2)x^(4)) = lim_((x,y)-> (0,0)) frac(cancel(x^(4))m, cancel(x^(2))(1 + x^(2)m^(2))) = lim_((x,y)-> (0,0)) frac(x^(2)m, 1 + x^(2)m^(2)) = 0$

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
$lim_((x,y) -> (0,0)) space frac(x^(2)y, x^(4) + y^(2))$ existe?

%%/cb%%

%%cb:4.1.1 c:3%%
### Reta
$$
& lim_((x,y) ->(0,0)) space frac(x²(m x), x^(4) +(m x)²) = lim_((x,y) ->(0,0)) space frac(x^(3)m, x^(4) + m²x²) = lim_((x,y) -> (0,0)) space frac(cancel(x^(3))m, cancel(x²(x² + m²))) \ 
<=> & lim_((x,y) ->(0,0)) space frac(x m, x² + m²) = lim_((x,y) ->(0,0)) space frac(0 m, 0 + m²) = lim_((x,y) ->(0,0)) space frac(0, m²) = 0
$$

%%/cb%%

%%cb:4.1.2 c:3%%
### Parabola
$$
  & op("lim", limits: #true)_((x,y) -> (0,0)) space frac(x^(2)(m x^(2)), x^(4) + (m x^(2))^(2)) = op("lim", limits: #true)_((x,y) -> (0,0)) space frac(x^(4) m, x^(4) + m^(2) x^(4)) = op("lim", limits: #true)_((x,y) -> (0,0)) space frac(x^(4) m, x^(4)(1 + m^(2))) \
  arrow.l.r.double & op("lim", limits: #true)_((x,y) -> (0,0)) space frac(cancel(x^(4)) m, cancel(x^(4))(1 + m^(2))) = op("lim", limits: #true)_((x,y) -> (0,0)) space frac(m, 1 + m^(2))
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
  f (x,y) = cases(#math.equation(block: true, numbering: none)[
frac(x y, 2 x^(2)+ y^(2)) & space s e(x,y) !=(0,0) \ \ 0 quad quad quad & space s e(x,y) = 0
])
$$

%%/cb%%

%%cb:4.2.1 c:3%%
### Reta
$$
lim_((x,y) -> (0,0)) frac(x (x m), 2 x^(2)+ (m x)^(2)) = lim_((x,y) -> (0,0)) frac(x (cancel(x^(2))m), cancel(x^(2))(2 + m^(2))) = frac(m, 2 + m^(2))
$$

%%/cb%%

%%cb:4.2.1.1 c:4%%
#### R:
Não existe limite!

%%/cb%%

%%cb:4.3 c:2%%
## Exercício 3:
Verifique se o limite desta função $lim_((x,y) -> (0,0)) frac(x y^(2), x^(2)+ y^(2))$ existe ou não através dos seguintes caminhos:
reta $arrow.r  y=0$
parabola $arrow.r   y=x^2$

%%/cb%%

%%cb:4.3.1 c:3%%
### Reta
$y=0$

$$
lim_((x,y) -> (0,0)) frac(x y^(2), x^(2)+ y^(2)) = lim_((x,y) -> (0,0)) frac(x 0^(2), x^(2)+ 0^(2)) = frac(0, x^(2)) = 0
$$

%%/cb%%

%%cb:4.3.2 c:3%%
### Parabola
$y=x^2$
$$
lim_((x,y) -> (0,0)) frac(x y^(2), x^(2)+ y^(2)) = lim_((x,y) -> (0,0)) frac(x (x^(2))^(2), x^(2)+ (x^(2))^(2)) = lim_((x,y) -> (0,0)) frac(x^(5), x^(2)+ x^(4)) = lim_((x,y) -> (0,0)) frac(cancel(x^(5)), cancel(x^(2))(1 + x^(2))) = lim_((x,y) -> (0,0)) frac(cancel(x^(3)), 1 + cancel(x^(2))) = x/1 = x
$$

%%/cb%%

%%cb:4.3.2.1 c:4%%
#### R:
Não existe limite!

%%/cb%%

%%cb:4.4 c:2%%
## Exercício 4:
Considerar a função $f(x,y) = frac(x^2y,x^4+y^2)$

%%/cb%%

%%cb:4.4.1 c:3%%
### a)
Verifique o limite quando $(x,y) arrow.r  (0,0)$ pelos caminhos específicos de $y=0$ e $y=x^3$

%%/cb%%

%%cb:4.4.1.1 c:4%%
#### Reta:
$y=0$
$$
  lim_((x,y) -> (0,0)) frac(x^(2)y, x^(2)+ y^(2)) = frac(x^(2). 0, x^(2)+ 0^(2)) = frac(cancel(x^(2)), cancel(x^(4))) = frac(0, x^(2)) = 0
$$

%%/cb%%

%%cb:4.4.1.1.1 c:5 label:nota%%
Da mesmo que ao cortar se restar algo para os dois valores
%%/cb%%

%%cb:4.4.1.2 c:4%%
#### Parabola:
$y=x^3$
$$
lim_((x,y) -> (0,0)) frac(x^(2)y, x^(2)+ y^(2)) = frac(x^(2)x^(3), x^(2)+ (x^(3))^(2)) = frac(x^(1 0), x^(4) + x^(6)) = frac(cancel(x^(1)0), cancel(x^(4))(1 + x^(2))) = frac(x^(6), 1 + x^(2)) = 0
$$

%%/cb%%

%%cb:4.4.1.2.1 c:5 label:nota%%
Possivelmente isto esta errado primeiro no caderno ao passar para aqui vi que no caderno quando mudei de y para o x^3 tinha mudado de produto para soma pondo x^2 + x^3 com isso na operação dava x^5 mas ajustei para produto e adaptei para o x^{10} mas depois volto a me enganar e faço soma e não distributiva, por isso toda esta resolução esta mal feita no caderno deixa-se assim porque foi assim que fiz mas fica registrado como sendo erra
%%/cb%%

%%cb:4.4.2 c:3%%
### b)
Em seguida analise o limite para as famílias gerias da curva $y=m x$ e $y=m x^2$

%%/cb%%

%%cb:4.4.2.1 c:4%%
#### Retas:
$y=m x$

$$
lim_((x,y) -> (0,0)) frac(x^(2)(m x), x^(4)+ (m x)) = lim_((x,y) -> (0,0)) frac(x^(3), x^(4)+ m^(2)x^(2)) = lim_((x,y) -> (0,0)) frac(x^(3), x^(2)(x^(2)+ m^(2)) = lim_((x,y) -> (0,0))frac(x m, x^(2)+ m^(2))) = 0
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
underbrace(lim_((x,y) -> (P,Q)) f (x,y) = f (P,Q))_("limite duplo")
$$

Se $lim_((x,y) arrow.r  (P,Q)) f(x,y)$ existe então é único

Se $lim_((x,y) arrow.r  (P,Q)) f(x,y) = L$ existe então também existem os ==Limites Iterados== e são iguais

$$
 lim_(x -> P) lim_(y -> Q) f (x,y) = lim_(y -> Q) lim_(x -> P) f (x,y)
$$

%%/cb%%

%%cb:6.1.1 c:3%%
### Exemplo:
$$
lim_((x,y) -> (P,Q)) frac(x - y, x + y)
$$

%%/cb%%

%%cb:6.1.1.1 c:4%%
#### Iterado:
$$
  lim_(x -> 0) lim_(y -> 0) frac(x - y, x + y)
$$

%%/cb%%

%%cb:6.1.1.1.1 c:5%%
##### Resolução
$$
lim_(x -> 0) underbrace(lim_(y -> 0) frac(x - y, x + y))_(lim_(y -> 0) x/x) \ \ 
x/x = 1 = 1
$$

%%/cb%%

%%cb:6.1.1.1.1.1 c:6 label:nota%%
Da função original remove-se a parte que corresponde ao limite que esta fora do parenteces
%%/cb%%

%%cb:6.1.1.2 c:4%%
#### Iterado:
$$
  lim_(y -> 0) lim_(x -> 0) frac(x - y, x + y)
$$

%%/cb%%

%%cb:6.1.1.2.1 c:5%%
##### Resolução
$$
lim_(y -> 0) underbrace(lim_(x -> 0) frac(x - y, x + y))_(lim_(x -> 0) frac(- y, y)) \ \ 
frac(- y, y) = - 1 = - 1
$$

%%/cb%%

%%cb:6.1.1.2.2 c:5%%
##### Conclusão:
$$
    lim_(x -> 0) lim_(y -> 0) f (x,y) != lim_(y -> 0) lim_(x -> 0) f (x,y)
$$

Portanto Limite não existe

%%/cb%%

%%cb:6.2 c:2%%
## ### Exercício — Apenas pela técnica do limite iterado
$$lim_((x,y)-> (0,0)) frac(2 x^(2) - y^(2), x^(2) + 3 y^(2))$$

%%/cb%%

%%cb:6.2.1 c:3%%
### a)
$lim_(x -> 0)[ lim_(y -> 0) frac(2 x^(2)- y^(2), x^(2)+ 3 y^(2)) ]$

%%/cb%%

%%cb:6.2.1.1 c:4%%
#### Resolução
Limite interno ($y \to 0$):

$$frac(2 x^(2) - 0, x^(2) + 0) = frac(2 x^(2), x^(2)) = 2$$

Limite externo ($x arrow.r  0$): $lim_(x -> 0) 2 = 2$

%%/cb%%

%%cb:6.2.2 c:3%%
### b)
$lim_(y -> 0)[ lim_(x -> 0) frac(2 x^(2)- y^(2), x^(2)+ 3 y^(2)) ]$

%%/cb%%

%%cb:6.2.2.1 c:4%%
#### Resolução
Limite interno ($x arrow.r  0$):

$$frac(0 - y^(2), 0 + 3 y^(2)) = frac(- y^(2), 3 y^(2)) = - 1/3$$

Limite externo ($y arrow.r  0$): $lim_(y -> 0) (- 1/3) = - 1/3$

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
$lim_((x,y)-> (0,0)) frac(x^(2), x^(2)+ y^(2))$

%%/cb%%

%%cb:6.3.1.1 c:4%%
#### Limites iterados:
$$lim_(x -> 0)[ lim_(y -> 0) frac(x^(2), x^(2)+ y^(2)) ] = lim_(x -> 0)[ frac(x^(2), x^(2)) ] = lim_(x -> 0) 1 = 1$$

$$lim_(y -> 0)[ lim_(x -> 0) frac(x^(2), x^(2)+ y^(2)) ] = lim_(y -> 0)[ frac(0, y^(2)) ] = lim_(y -> 0) 0 = 0$$

%%/cb%%

%%cb:6.3.1.2 c:4%%
#### Famílias
- Retas $y = m x$:

$$frac(x^(2), x^(2) + (m x)^(2)) = frac(x^(2), x^(2)(1 + m^(2))) = frac(1, 1 + m^(2))$$

Depende de $m arrow.r $ **já não é preciso fazer** $y = m x^2$.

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
$f (x,y) = display(frac(3 x y^(2), x^(2)+ y^(2)))$

%%/cb%%

%%cb:6.3.2.1 c:4%%
#### Limites iterados:
$$lim_(x -> 0)[ lim_(y -> 0) frac(3 x y^(2), x^(2)+ y^(2)) ] = lim_(x -> 0)[ frac(3 x dot 0, x^(2)) ] = lim_(x -> 0) 0 = 0$$

$$lim_(y -> 0)[ lim_(x -> 0) frac(3 x y^(2), x^(2)+ y^(2)) ] = lim_(y -> 0)[ frac(3 y^(2), y^(2)) ] = lim_(y -> 0) 3 = 3$$

%%/cb%%

%%cb:6.3.2.2 c:4%%
#### Famílias
- retas $y = m x$:

$$frac(3 x (m x)^(2), x^(2)+ (m x)^(2)) = frac(3 m^(2)x^(3), x^(2)+ m^(2)x^(2)) = frac(3 m^(2)x^(3), x^(2)(1 + m^(2))) = frac(3 m^(2)x, 1 + m^(2)) limits(arrow.r.long)^(x -> 0) 0$$

- parábolas $y = m x^2$:

$$frac(3 x (m x^(2))^(2), x^(2)+ (m x^(2))^(2)) = frac(3 m^(2)x^(5), x^(2)+ m^(2)x^(4)) = frac(3 m^(2)x^(3), 1 + m^(2)x^(2)) limits(arrow.r.long)^(x -> 0) 0$$

%%/cb%%

%%cb:6.3.2.2.1 c:5%%
Possível que esteja mal pelo menos parece
%%/cb%%

%%cb:6.4 c:2%%
## Considere a função:
$$
f (x,y) = frac(x y, x^(2)+ y^(2)), quad (x,y) != (0,0) wide "e" wide f (0,0) = 0
$$

%%/cb%%

%%cb:6.4.1 c:3%%
### a) Calcule os limites iterados:
$$
lim_(x -> 0)[ lim_(y -> 0) frac(x y, x^(2)+ y^(2)) ] = lim_(x -> 0)[ frac(x dot 0, x^(2)+ 0) ] = lim_(x -> 0) frac(0, x^(2)) = 0
$$

%%/cb%%

%%cb:6.4.2 c:3%%
### b) Caminhos:
%%/cb%%

%%cb:6.4.2.1 c:4%%
#### Retas
$y = m x$:

$$f (x,m x) = frac(x (m x), x^(2)+ (m x)^(2)) = frac(m x^(2), x^(2)(1 + m^(2))) = frac(m, 1 + m^(2))$$

Depende de $m$ → **já não é preciso fazer** $y = m x^2$.

%%/cb%%

%%cb:6.4.2.2 c:4%%
#### Parabolas
$y = m x^2$ (calculada na mesma):

$$f (x,m x^(2)) = frac(x (m x^(2)), x^(2)+ (m x^(2))^(2)) = frac(m x^(3), x^(2)+ m^(2)x^(4)) = frac(m x, 1 + m^(2)x^(2)) limits(arrow.r.long)^(x -> 0) 0$$

%%/cb%%

%%cb:6.5 c:2%%
## Derivadas Parciais
%%/cb%%

%%cb:6.5.1 c:3%%
### Relembrando derivadas:
**Recordando a derivada em AM1:** $display(frac(d f, d x))$ para $y = f(x)$ — inclinação da tangente à curva.

**Funções de várias variáveis:** $z = f(x,y)$

%%/cb%%

%%cb:6.5.2 c:3%%
### Introdução
$g (x)= f (x,1) -> g '(x) = frac(delta f, delta x)(x,1)$
$quad quad quad quad quad arrow.t$
$quad quad quad quad quad "porque" y "está fixo a" 1$
Considere uma função de duas variáveis $z=f(x,y)$ representada por uma superfície no espaço tridimensional.

Se fixar o $y=c$, a uma constante, obter a curva dada por:
$$
g(x) = f(x,c)
$$
que é uma função de uma variável

A derivada parcial desta função corresponde a derivada parcial de $f$ em relação a $x$, mantendo $y$ contrante.

$$
g '(x) = frac(delta f, delta x)(x,c)
$$

$$
  frac(delta z, delta y) = frac(delta f (x,y), delta y) = f y (x,y) arrow.r.double.long "todas iguais"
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

%%cb:12.1 c:2%%
## Teste
%%/cb%%

%%cb:13 c:1%%
# Aula - 14/04/2026
%%/cb%%

%%cb:14 c:1%%
# Aula - 20/04/2026
%%/cb%%

%%cb:14.1 c:2%%
## Regra da Cadeia para funções de multi variáveis
%%/cb%%

%%cb:14.1.1 c:3%%
### Seja uma função $f(x,y)$ multivariável e de duas funções $x(t)$ e $y(t)$ a regra da cadeia para múltiplas variáveis é dada por:
$$
frac(d, d t) thin f (x (t), y (t)) = frac(d f, d x) dot frac(d x, d t) + frac(d f, d y) dot frac(d y, d t)
$$

%%/cb%%

%%cb:14.1.2 c:3%%
### Exemplo:
Derivada de $z$?
$$
& z = sin(x y) \ 
& x = 3 t \ 
& y = t^(2)
$$

%%/cb%%

%%cb:14.1.2.1 c:4%%
$$
& z = sin(x y) cases(space frac(d f, d x) = y cos(x y), space frac(d f, d y) = x cos x y) \ 
& x = frac(d x, d t) = 3 \ 
& y = frac(d y, d t) = 2 t
$$
Substituir o $x$ e $y$ em $z$ pelos valores de $x$ e $y$:
$$
& frac(d z, d t) = y cos(x y). 3 + x cos(x y). 2 t \ 
& frac(d z, d t) = 3 t^(2)cos(3 t . t^(2)) + 3 t cos(3 t . t^(2)). 2 t \ 
& frac(d z, d t) = 3 t^(2)cos(3 t^(3))t + 6 t^(2)cos(3 t^(2)) \ 
& frac(d z, d t) = 9 t^(2)cos(3 t^(2))
$$
%%/cb%%

%%cb:14.1.3 c:3%%
### Exercício 1:
$x=x²+3y²$; $x = sin t$; $y=cos t$

%%/cb%%

%%cb:14.1.3.1 c:4%%
$$
& x = cos t \ 
& y = sin t \ \ 
& z = cases(frac(d f, d x) = 2 x, frac(d f, d y) = 6 y)
$$
$$
& frac(d z, d t) = 2 x . cos t + 6 y(- sin t) \
& frac(d z, d t) = 2 x cos t - 6 y sin t \ 
& frac(d z, d t) = 2 . sin t cos t - 6 cos t sin t \ 
& frac(d z, d t) = - 4 sin t cos t
$$
%%/cb%%

%%cb:14.1.4 c:3%%
### Derivação Implícita
$$
& y = x ² wide quad <- \ 
& quad wide wide wide | space "forma explicita" \
& y = a x + b quad <- \ \ \ 
& x ² + y ² = 4 -> "form implicita"
$$
Permite-nos encontrar a derivada de uma equação sempre que esta esteja resolvida para $y$ mas principalmente quando isolar o $y$ é muito trabalhoso ou impossível

%%/cb%%

%%cb:14.1.5 c:3%%
### Exemplo:
%%/cb%%

%%cb:14.1.5.1 c:4%%
$x² + y² + x y =3$
$frac(d, d x)(x ² + y ² + x y) = 2 x + R C + R C = 0$
$$
& 2 x + 2 y frac(d y, d x) + y + x frac(d y, d x) = 0 \ 
& 2 y frac(d y, d x) + x frac(d y, d x) = - 2 x - y \ 
& frac(d y, d x)(2 y + x) = - 2 x - y \ 
& #box(stroke: 0.5pt, inset: 2pt, baseline: 20%)[$ frac(d y, d x) = frac(- 2 x - y, 2 y + x) $]
$$
%%/cb%%

%%cb:14.1.5.1.1 c:5%%
C.AUX
Para $f=y²$
$$
& frac(d f, d x) = frac(delta f, delta x) underbrace(frac(d x, d x))_(1) + frac(delta f, delta x) frac(d y, d x) \ \ 
& cases(frac(d f, d x) = 0, frac(d f, d y) = 2 y) \ \ 
& frac(d f, d x) = 2 y frac(d y, d x)
$$
Para $f=x y$
$$
& cases(frac(d f, d x) = y, frac(d f, d y) = x) \ \ 
& frac(d f, d x) = frac(delta f, delta x) underbrace(frac(d x, d x))_(1) + frac(delta f, delta x) frac(d y, d x) \
& frac(d f, d x) = y + x frac(d y, d x)
$$
%%/cb%%

%%cb:14.1.6 c:3%%
### Exercício 2:
$$
x² + x² = 1
$$

%%/cb%%

%%cb:14.1.6.1 c:4%%
$2x + R C = 0$
Para $f=y²$
$$
& frac(d f, d x) = frac(delta f, delta x) underbrace(frac(d x, d x))_(1) + frac(delta f, delta x) frac(d y, d x) \ \ 
& cases(frac(d f, d x) = 0, frac(d f, d y) = 2 y) \ \ 
& frac(d f, d x) = 2 x + 2 y frac(d y, d x) = 0 \ 
& 2 y frac(d y, d x) = - 2 x \ 
& frac(d y, d x) = - frac(2 x, 2 y) \ 
& frac(d y, d x) = - x/y
$$
%%/cb%%

%%cb:14.1.7 c:3%%
### Exercício 3:
$$
x^3 + x y + x^3 = 0
$$

%%/cb%%

%%cb:14.1.7.1 c:4%%
Para $f: x y$
$$
& cases(frac(d f, d x) = y, frac(d f, d y) = x) \ \ 
& frac(d f, d x) = frac(delta f, delta x) underbrace(frac(d x, d x))_(1) + frac(delta f, delta x) \ 
& frac(d f, d x) = y . cancel(1) + x frac(d y, d x)
$$
Para $f: y^3$
$$
& cases(frac(d f, d y) = 3 y ², frac(d f, d x) = 0) \ \ 
& frac(d f, d x) = cancel(frac(delta f, delta x) frac(d x, d x)) + frac(delta f, delta x) frac(d y, d x) \ \ 
& 2 x + y + x frac(d y, d x) + 3 y ² frac(d y, d x) = 0 \ 
&(x + 3 y ²) frac(d y, d x) = - 2 x - y \ 
& frac(d y, d x) = - frac(2 x - y, x + 3 y ²)
$$
%%/cb%%

%%cb:14.1.8 c:3%%
### Exercício 4:
$$
x^3 + y^3 = 6x y
$$

%%/cb%%

%%cb:14.1.8.1 c:4%%
$3x² + R C = R C$
Para $f: y^3$
$$
& frac(d f, d x) = frac(delta f, delta x) frac(d x, d x) + frac(delta f, delta y) frac(d y, d x) \ \ 
& cases(frac(d f, d y) = 3 y ², frac(d f, d x) = 0) \ \ 
& frac(d f, d x) = 3 y ² frac(d y, d x)
$$
Para $6x y$
$$
& frac(d f, d x) = frac(delta f, delta x) frac(d x, d x) + frac(delta f, delta y) frac(d y, d x) \ \ 
& cases(frac(d f, d x) = 6 x, frac(d f, d y) = 6 y) \ \ 
& frac(d f, d x) = 6 y . 1 + 6 x frac(d y, d x) \ 
& 3 x ² + 3 y ² frac(d y, d x) + 6 y = 6 x frac(d y, d x) \ 
& 3 y ² frac(d y, d x) - 6 x frac(d y, d x) = - 3 x ² - 6 y \ 
& frac(d y, d x)(3 y ² - 6 y) = - 3 x ² - 6 y \ 
& frac(d y, d x) = frac(- 3 x ² - 6 y, 3 y ² - 6 x)
$$
%%/cb%%

%%cb:15 c:1%%
# Aula - 21/04/2026
%%/cb%%

%%cb:15.1 c:2%%
## Logaritmos
No calculo diferencial, diferenciação Logaritmos é um método utilizado para diferenciar funções matemáticas compostas.
A derivada logarítmica de uma função.
Essa técnica é realizada em casos que é fácil diferenciar o logaritmo de uma função em vez da própria função

%%/cb%%

%%cb:15.1.1 c:3%%
### Relembrar
$$
f (x) = ln (x) -> f '(x) = frac((x)', x)
$$

%%/cb%%

%%cb:15.1.2 c:3%%
### Propriedades
a) $ln(1) = 0$
b) $ln_e^1 = 0$
c) $ln (1/a) = cancel(ln (1)) - ln (a) = - ln (a)$
d) $ln (a/b) = ln (a) - ln (b)$ se $a$ e $b gt 0$
e) $ln(a^N) = n ln(a)$ se $a gt 0$ e $n in NN$
f) $ln (a^(P/Q)) = P/Q ln (a)$
g) $ln (a) = ln (a) + ln (b)$

%%/cb%%

%%cb:15.1.3 c:3%%
### Exemplo 1:
$$
y=(2x^3 + 5x)^4
$$

%%/cb%%

%%cb:15.1.3.1 c:4%%
1º Adicionamos o $\ln$
$$
& ln(y) = ln((2 x^(3) + 5 x)^(4)) \ 
& ln(y) = 4 ln(2 x^(3) + 5 x)
$$
%%/cb%%

%%cb:15.1.3.2 c:4%%
2º Derivamos os dois lados
$$
& 1/y frac(d y, d x) =(4)'ln(2 x^(3) + 5 x) + 4 ln(2 x^(3) + 5 x)' \ 
& 1/y frac(d y, d x) = 4(frac((2 x^(3) + 5 x)',(2 x^(3) + 5 x)) \ 
& 1/y frac(d y, d x) = 4(frac((6 x^(2) + 5)',(2 x^(3) + 5 x)) \ 
& frac(d y, d x) = 4 y(frac((6 x^(2) + 5)',(2 x^(3) + 5 x)) \ 
& frac(d y, d x) = 4(2 x^(3) + 5 x)(frac((6 x^(2) + 5)',(2 x^(3) + 5 x))) \ 
& frac(d y, d x) = 4(2 x^(3) + 5 x)^(3)(6 x^(2) + 5)
$$
%%/cb%%

%%cb:15.1.4 c:3%%
### Exemplo 2:
$$
y = frac(x^(3/4)(x^(2)+ 1)^(1/2), (3 x + 2)^(5))
$$

%%/cb%%

%%cb:15.1.4.1 c:4%%
$$
& ln(y) = ln(frac(x^(3/4)(x^(2)+ 1)^(1/2),(3 x + 2)^(5))) \ 
& ln(y) = ln(x^(3/4)(x^(2)+ 1)^(1/2)) - l n((3 x + 2)^(5)) \ 
& ln(y) = ln(x^(3/4)) + ln(x^(2)+ 1)^(1/2)) - 5 l n((3 x + 2)) \ 
& ln(y) = 3/4ln(x) + 1/2ln(x^(2)+ 1) - 5 l n(3 x + 2) \ \ 
& 1/y frac(d y, d x) = 3/41/x + frac(1, cancel(2))frac(cancel(2)x, x^(2) + 1) - 5 frac(3, 3 x + 2) \ 
& 1/y frac(d y, d x) = frac(3, 4 x) + frac(x, x^(2) + 1) - frac(1 5, 3 x + 2) \ 
& frac(d y, d x) = y frac(3, 4 x) + frac(x, x^(2) + 1) - frac(1 5, 3 x + 2) \ 
& frac(d y, d x) = frac(x^(3/4)(x^(2)+ 1)^(1/2),(3 x + 2)^(5))frac(3, 4 x) + frac(x, x^(2) + 1) - frac(1 5, 3 x + 2)
$$
%%/cb%%

%%cb:16 c:1%%
# Aula - 27/04/2026
%%/cb%%

%%cb:16.1 c:2%%
## Extremos de Funções de varias Variáveis
Também podemos chamar de Optimização

%%/cb%%

%%cb:16.1.1 c:3%%
### Pontos Extremos
Extremos Relativos que também são conhecidos como extremos locais

%%/cb%%

%%cb:16.1.1.1 c:4%%
Uma função $f(x,y)$ possui um máximo relativo em ponto $(x_0,y_0)$ se:
$$
f(x_0,y_0) gt.eq f(x,y)
$$
!importante gráfico, 3 dimensões onde demostrar um ponto de cada lado do máximo são menores do que o máximo, por ser em 3 dimensões fica como se fosse um chapéu de bico, e "disco" em baixo como se fosse um disco, marcar mesmo com o nome disco
%%/cb%%

%%cb:16.1.1.2 c:4%%
De forma análoga
uma função $f(x,y)$ possui em minimo local em ponto $(x_0,y_0)$ se:
$$
f(x_0,y_0) lt.eq f(x,y)
$$
!importante gráfico, 3 dimensões onde demostrar um ponto de cada lado do minimo são maiores do que o minimo, por ser em 3 dimensões fica como se fosse um cone com vértice virado para baixo, e "disco" em baixo como se fosse um disco, marcar mesmo com o nome disco
%%/cb%%

%%cb:16.1.2 c:3%%
### Formula 1: (condição para a existência de um extremo (extremante local))
%%/cb%%

%%cb:16.1.2.1 c:4%%
#### Primeiro Passo
Se $z=f(x,y)$ admite um extremo para valores $x=x_0$ e $y=y_0$ então cada derivada parcial de 1º ordem de $z$ anula-se para valores das variáveis independentes $x$, $y$ ou existam.
Assim nos pontos extremos
$$
(delta f) / (delta x) = 0 space   "e" space  (delta f) / (delta y) = 0 
$$
ou existam no ponto $(x_0, y_0)$

%%/cb%%

%%cb:16.1.2.2 c:4%%
#### Segundo Passo
Portanto as soluções desse sistema
$$
cases((delta f) / (delta x) = 0, (delta f) / (delta y) = 0) arrow.r "Resultado são os pontos criticos da função f"
$$

%%/cb%%

%%cb:16.1.2.2.1 c:5 label:nota%%
Outros nomes que são comum serem dados:
- candidatos a extremos
- Pontos estacionário
%%/cb%%

%%cb:16.1.2.2.2 c:5%%
##### Ponto Sela
Se não for um extremo local de sela(inflexão) é o ponto critico mas não é um ponto extremo
Sabemos que:
- se for máximo $f(x_0,y_0) gt.eq  f(x,y)$
- se for minimo $f(x_0,y_0) lt.eq f(x,y)$

Mas se for Sela:

Uma função diferencial $f(x,y)$ tem um ponto de sela em um ponto critico $(x_0, y_0)$ se em todo disco aberto centrado em $(x_0,y_0)$ existem
pontos do domínio $(x,y)$ onde $f(x_0,y_0) gt  f(x,y)$ e pontos do domínio $(x,y)$ onde $f(x_0,y_0) lt  f(x,y)$

%%/cb%%

%%cb:__new__1777410845526 c:3%%
### Exemplo 1:
$$
f(x,y) = y² - x²
$$

%%/cb%%

%%cb:17 c:1%%
# Aula - 28/04/2026
%%/cb%%