#set page(margin: 1.8cm, numbering: "1")
#set text(size: 11pt, lang: "pt")
#set heading(numbering: none)

#let nota(body) = block(
  fill: yellow.lighten(78%),
  inset: 8pt,
  radius: 4pt,
  width: 100%,
  body,
)

#align(center)[
  #text(size: 16pt, weight: "bold")[Guia — Exercício 4]

  #v(0.25em)
  #text(size: 10pt)[Volume sob $z=4-x^2-y^2$]
]

#v(0.8em)

#nota[
Isto é a resolução-guia. Podes escrever isto noutra cor no teu PDF para ficar claro que foi dado como apoio.
]

= Enunciado resumido

Uma superfície é dada por:

$ z=4-x^2-y^2 $

Pretende-se calcular o volume da parte da superfície acima do plano $x y$.

= a) Região $D$

Estar acima do plano $x y$ significa:

$ z >= 0 $

Como:

$ z=4-x^2-y^2 $

então:

$ 4-x^2-y^2 >= 0 $

Passando os termos quadráticos para o outro lado:

$ 4 >= x^2+y^2 $

ou seja:

$ x^2+y^2 <= 4 $

Logo:

$ D={(x,y) in RR^2: x^2+y^2 <= 4} $

#nota[
Esta região é um disco centrado na origem com raio $2$, porque $x^2+y^2 <= 2^2$.
]

= b) Integral duplo do volume

O volume é:

$ V=integral.double_D "altura" d A $

A altura é a própria função:

$ 4-x^2-y^2 $

Logo:

$ V=integral.double_D (4-x^2-y^2) d A $

Como a região $D$ é circular, é mais simples usar coordenadas polares.

Em polares:

$ x^2+y^2=r^2 $

$ d A = r d r d theta $

O disco $x^2+y^2 <= 4$ fica:

$ 0 <= r <= 2 $

$ 0 <= theta <= 2pi $

Portanto:

$ V=integral_0^(2pi) integral_0^2 (4-r^2) r d r d theta $

#nota[
O $r$ fora de $(4-r^2)$ é o Jacobiano. É obrigatório quando se passa para polares.
]

= c) Cálculo do volume

Começamos por simplificar o integrando:

$ (4-r^2)r = 4r-r^3 $

Então:

$ V=integral_0^(2pi) integral_0^2 (4r-r^3) d r d theta $

Integramos primeiro em ordem a $r$:

$ integral_0^2 (4r-r^3) d r $

Primitiva:

$ integral (4r-r^3) d r = 2r^2 - frac(r^4,4) $

Aplicando de $0$ a $2$:

$ [2r^2 - frac(r^4,4)]_0^2 $

$ = (2 dot 2^2 - frac(2^4,4)) - (0) $

$ = (8 - frac(16,4)) $

$ = 8-4 $

$ = 4 $

Agora fica:

$ V=integral_0^(2pi) 4 d theta $

$ V= [4theta]_0^(2pi) $

$ V=4(2pi)-4(0) $

$ V=8pi $

Resposta:

$ V=8pi $

= Ideia para memorizar

1. Achar onde $z>=0$.
2. Essa região é o $D$.
3. Volume é sempre $integral.double_D "altura" d A$.
4. Se aparecer $x^2+y^2$, pensar em polares.
5. Em polares, nunca esquecer $d A = r d r d theta$.

