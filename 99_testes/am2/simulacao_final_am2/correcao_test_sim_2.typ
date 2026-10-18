#set page(margin: 1.8cm, numbering: "1")
#set text(size: 10pt, lang: "pt")
#set heading(numbering: none)

#let box(title, body, fill: gray.lighten(88%)) = block(
  fill: fill,
  inset: 8pt,
  radius: 4pt,
  width: 100%,
  [
    *#title*

    #body
  ],
)

#let bom(body) = box("O que está bem", body, fill: green.lighten(82%))
#let erro(body) = box("O que corrigir", body, fill: red.lighten(88%))
#let nota(body) = box("Nota", body, fill: yellow.lighten(78%))

#align(center)[
  #text(size: 16pt, weight: "bold")[Correção — Test-sim-2]

  #v(0.25em)
  #text(size: 10pt)[Exercícios 4, 5 e 6]
]

#v(0.8em)

#nota[
Corrigi a parte nova do `Test-sim-2.pdf`: exercício 4, exercício 5 e início do exercício 6. A correção dos exercícios 1 a 3 continua no ficheiro anterior.
]

= 4. Volume sob $z=4-x^2-y^2$

== a) Região $D$

Acima do plano $x y$ significa:

$ z>=0 $

$ 4-x^2-y^2 >= 0 $

$ x^2+y^2 <= 4 $

Logo:

$ D={(x,y) in RR^2: x^2+y^2<=4} $

#bom[
A ideia está certa: identificaste que era preciso impor $z>=0$ e chegar a uma região circular.
]

#erro[
Cuidado com o raio: $x^2+y^2<=4$ significa raio $2$, porque $4=2^2$. Não escrevas como se fosse $x^2+y^2<=4^2$.
]

== b) Integral duplo

Em polares:

$ x^2+y^2=r^2 $

$ d A=r d r d theta $

$ 0<=r<=2 $

$ 0<=theta<=2pi $

Logo:

$ V=integral_0^(2pi) integral_0^2 (4-r^2) r d r d theta $

#bom[
A parte a verde que tens está certa: escolheste polares, puseste $0<=r<=2$ e $0<=theta<=2pi$, e não esqueceste o $r$ do Jacobiano.
]

#erro[
Na tentativa inicial faltava o fator $r$. Sem esse fator, o volume dá errado.
]

== c) Cálculo

$ (4-r^2)r=4r-r^3 $

$ integral_0^2 (4r-r^3) d r = [2r^2-frac(r^4,4)]_0^2 $

$ = 8-4=4 $

Depois:

$ V=integral_0^(2pi) 4 d theta=8pi $

#bom[
O resultado final $8pi$ está certo.
]

= 5. Carga no disco

== a) Domínio em cartesianas

O domínio vem do disco de raio $2$, não da densidade.

$ D={(x,y) in RR^2: x^2+y^2<=4} $

#erro[
Escreveste uma condição relacionada com $Q(x,y)=x+y+x^2+y^2$. Isso não define o domínio. A densidade diz “quanto há” em cada ponto; o disco diz “onde estamos a integrar”.
]

== b) Domínio em polares

Como é um disco de raio $2$:

$ 0<=r<=2 $

$ 0<=theta<=2pi $

#erro[
O limite de $r$ não depende de $x+y$. Em polares, o disco inteiro fica simplesmente $0<=r<=2$.
]

== c) Carga total

A densidade é:

$ Q(x,y)=x+y+x^2+y^2 $

Em polares:

$ x=r cos theta $

$ y=r sin theta $

$ x^2+y^2=r^2 $

Então:

$ Q(r,theta)=r cos theta+r sin theta+r^2 $

Com o Jacobiano:

$ Q(r,theta) d A=(r cos theta+r sin theta+r^2) r d r d theta $

Logo:

$ Q_T=integral_0^(2pi) integral_0^2 (r cos theta+r sin theta+r^2) r d r d theta $

$ = integral_0^(2pi) integral_0^2 (r^2 cos theta+r^2 sin theta+r^3) d r d theta $

Integrando em $r$:

$ integral_0^2 (r^2 cos theta+r^2 sin theta+r^3) d r $

$ = frac(8,3) cos theta+frac(8,3) sin theta+4 $

Depois em $theta$:

$ integral_0^(2pi) (frac(8,3) cos theta+frac(8,3) sin theta+4) d theta $

Os termos com $cos theta$ e $sin theta$ anulam em $[0,2pi]$.

Logo:

$ Q_T=integral_0^(2pi) 4 d theta=8pi $

#bom[
Tinham-te faltado as substituições certas, mas a tua dúvida era boa: quando aparecem $x$ e $y$ dentro da função, tens mesmo de substituir ambos por $r cos theta$ e $r sin theta$.
]

== d) Fator extra em polares

O fator é o $r$ do Jacobiano:

$ d A = r d r d theta $

#nota[
Em cartesianas, um pedacinho de área é $d x d y$. Em polares, os pedacinhos não têm todos o mesmo tamanho: quanto maior o raio, maior o arco. Por isso aparece o fator $r$.
]

= 6. Bernoulli

Equação:

$ x^2 y' - 2x y = 3y^4, quad y(1)=frac(1,2) $

== a) Forma de Bernoulli

Antes de identificar $P(x)$ e $Q(x)$, divide tudo por $x^2$:

$ y' - frac(2,x)y = frac(3,x^2)y^4 $

Esta é a forma:

$ y' + P(x)y = Q(x)y^n $

== b) Identificação

$ P(x)=-frac(2,x) $

$ Q(x)=frac(3,x^2) $

$ n=4 $

#erro[
Na tua folha identificaste o $n=4$, isso está certo. Mas $P$ e $Q$ só aparecem depois de dividir por $x^2$. Não se usa $P=x^2 y'-2x y$.
]

== c) Substituição

Em Bernoulli:

$ z=y^(1-n) $

Como $n=4$:

$ z=y^(-3) $

== d) Resolução

Usa-se a transformação:

$ z' + (1-n)P(x)z=(1-n)Q(x) $

Como $1-n=-3$:

$ z' + (-3)(-frac(2,x))z=(-3)frac(3,x^2) $

$ z' + frac(6,x)z = -frac(9,x^2) $

Agora é uma EDO linear.

Fator integrante:

$ mu(x)=e^(integral frac(6,x) d x)=x^6 $

Então:

$ (x^6 z)' = x^6(-frac(9,x^2)) $

$ (x^6 z)' = -9x^4 $

Integrando:

$ x^6 z = -frac(9x^5,5)+C $

$ z = -frac(9,5x)+frac(C,x^6) $

Como $z=y^(-3)$:

$ y^(-3)=-frac(9,5x)+frac(C,x^6) $

Condição inicial:

$ y(1)=frac(1,2) $

$ y(1)^(-3)=(frac(1,2))^(-3)=8 $

$ 8=-frac(9,5)+C $

$ C=frac(49,5) $

Resposta:

$ y^(-3)=-frac(9,5x)+frac(49,5x^6) $

= Resumo

#table(
  columns: (auto, auto, 1fr),
  inset: 6pt,
  align: (left, left, left),
  [*Alínea*], [*Estado*], [*Comentário*],
  [4.a], [Quase], [Região certa; cuidado para não trocar $4$ por $4^2$.],
  [4.b], [Quase/Certa], [A versão a verde está certa; faltava o $r$ na tentativa inicial.],
  [4.c], [Certa], [Resultado $8pi$ correto.],
  [5.a], [Errada], [O domínio vem do disco, não da densidade.],
  [5.b], [Errada], [$r$ vai de $0$ a $2$, não depende de $x+y$.],
  [5.c], [Parcial], [Faltou substituir $x$ e $y$ por polares e usar o Jacobiano.],
  [5.d], [Parcial], [Sabias que era o Jacobiano; faltava explicar que $d A=r d r d theta$.],
  [6.a-b], [Parcial], [Identificaste $n=4$, mas faltou dividir por $x^2$ antes de achar $P$ e $Q$.],
  [6.c-d], [Não feito], [Agora tens a estrutura completa para comparar com o caderno.],
)
