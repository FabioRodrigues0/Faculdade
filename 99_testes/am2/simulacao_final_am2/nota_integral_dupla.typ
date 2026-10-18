#set page(margin: 1.8cm)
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
  #text(size: 16pt, weight: "bold")[Nota rápida — Integrais duplas]
]

#v(0.8em)

= Ideia geral

Uma integral dupla calcula uma acumulação numa região $D$:

$ integral.double_D f(x,y) d A $

Para calcular, transforma-se numa integral iterada.

#nota[
A integral de dentro é feita primeiro. O resultado fica dependente da variável da integral de fora.
]

= Em cartesianas

Se a região for:

$ a <= x <= b $

$ c(x) <= y <= d(x) $

então:

$ integral_a^b integral_(c(x))^(d(x)) f(x,y) d y d x $

Lê-se:

1. integrar primeiro em $y$;
2. tratar $x$ como constante;
3. obter uma função de $x$;
4. integrar depois em $x$.

Exemplo de leitura:

$ integral_a^b [ integral_(c(x))^(d(x)) f(x,y) d y ] d x $

= Em polares

Usa-se quando aparece uma região circular, como:

$ x^2+y^2 <= R^2 $

Substituições:

$ x = r cos theta $

$ y = r sin theta $

$ x^2+y^2 = r^2 $

$ d A = r d r d theta $

#nota[
O fator $r$ no fim é obrigatório. Ele é o Jacobiano da mudança para coordenadas polares.
]

Se a região for um disco de raio $R$:

$ 0 <= r <= R $

$ 0 <= theta <= 2pi $

então:

$ integral_0^(2pi) integral_0^R f(r,theta) r d r d theta $

Lê-se:

1. integrar primeiro em $r$;
2. tratar $theta$ como constante;
3. obter uma função de $theta$;
4. integrar depois em $theta$.

= Para o exercício 4

Antes de calcular, identifica:

1. a função que representa a altura;
2. a condição para estar acima do plano $x y$;
3. a região $D$ no plano;
4. se a região é circular, muda para polares.

