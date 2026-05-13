// Substituir "Desenvolvimento" pelo título real do capítulo
= Calculo Gradiente

$
J(w_1, w_2) = 1/2(4w_1^2 + w_1w_2 + 5w_2^2) \
2w_1^2 + 1/2w_1w_2 + 5/2w_2^2
$
== Derivadas Parciais

$
& (partial J) / (partial w_1) = 4w_1 + 1/2w_2 \
\
& (partial J) / (partial w_2) = 1/2w_1 + 5w_2
$

== Gradiente

$
    & arrow(nabla)J(w_1, w_2) = (4w_1 + 1/2w_2,1/2w_1 + 5w_2) \
    \
    & arrow(nabla)J(1, 1) = (4 dot 1 + 1/2 dot 1, 1/2 dot 1 + 5 dot 1\
        & arrow(nabla)J(1, 1) = (4.5, 5.5)
$

=  Gradiente descendente

$
    x_(k+1) = x_k - alpha nabla J(x_k) \ \

w_1 = w_1 - alpha(4w_1 + 1/2w_2) \
w_1 = 1 - 0.1(4.5) = 0.55 \

w_2 = w_2 - alpha(2w_1 + 5w_2) \
w_2 = 1 - 0.1(5.5) = 0.45
$

= Grafico

#import "@preview/cetz:0.3.2": canvas, draw

#let scale = 5

#let point(w1, w2) = (w1 * scale, w2 * scale)

#let p0 = point(1, 1)
#let p1 = point(0.55, 0.45)
#let p2 = point(0.3075, 0.1975)
#let p3 = point(0.174625, 0.083375)
#let p4 = point(0.10060625, 0.03295625)

#figure(
  canvas(length: 1cm, {
    // Eixos
    draw.line((-0.3, 0), (5.5, 0), mark: (end: ">"))
    draw.line((0, -0.3), (0, 5.5), mark: (end: ">"))

    draw.content((5.7, -0.1), [$w_1$])
    draw.content((-0.2, 5.7), [$w_2$])
    // Curvas de nível aproximadas
    // Representam valores constantes de J(w1,w2)

    draw.rect(
      (0, 0),
      (5, 5),
      stroke: gray + 0.8pt,
      fill: gradient.linear(rgb("#336699"), rgb("#f9d057"), angle: 115deg)
    )

    draw.arc(
      (4, 0),
      radius: (4, 3.1),
      stop: 90deg,
      start: 0deg,
      stroke: gray + 0.8pt,
      fill: gradient.linear(rgb("#336699"), rgb("#f9d057"), angle: 115deg),
      mode: "PIE"
    )

    draw.arc(
      (3.2, 0),
      radius: (3.2, 2.4),
      stop: 90deg,
      start: 0deg,
      stroke: gray + 0.8pt,
      mode: "PIE"
    )

    draw.arc(
      (2.4, 0),
      radius: (2.4, 1.8),
      stop: 90deg,
      start: 0deg,
      stroke: gray + 0.8pt,
      fill: rgb("#f9d057"),
      mode: "PIE"
    )

    draw.arc(
      (1.6, 0),
      radius: (1.6, 1.2),
      stop: 90deg,
      start: 0deg,
      stroke: gray + 0.8pt,
      fill: gradient.linear(rgb("#f9d057"), rgb("#b40426"), angle: 115deg),
      mode: "PIE"
    )

    draw.arc(
      (0.8, 0),
      radius: (0.8, 0.6),
      stop: 90deg,
      start: 0deg,
      stroke: gray + 0.8pt,
      fill: rgb("#b40426"),
      mode: "PIE"
    )



    // Caminho do gradiente descendente
    draw.line(
      p0,
      p1,
      p2,
      p3,
      p4,
      stroke: blue + 1.5pt,
      mark: (end: ">"),
    )

    // Pontos das iterações
    draw.circle(p0, radius: 0.07, fill: red)
    draw.circle(p1, radius: 0.07, fill: red)
    draw.circle(p2, radius: 0.07, fill: red)
    draw.circle(p3, radius: 0.07, fill: red)
    draw.circle(p4, radius: 0.07, fill: red)

    // Labels
      draw.content(p0, [$w^{(0)}$],padding: (0, .2) , anchor: "south-west")
      draw.content(p1, [$w^{(1)}$], padding: (0, .3), anchor: "south-west")
      draw.content(p2, [$w^{(2)}$], padding: (0, .35) ,anchor: "south-west")
      draw.content(p3, [$w^{(3)}$], padding: (.2, -.55) ,anchor: "south-west")
      draw.content(p4, [$w^{(4)}$], padding: (-.1, .4) ,anchor: "south-west")

    // Mínimo
    draw.circle((0, 0), radius: 0.08, fill: green)
    draw.content((0.2, -0.25), [mínimo $(0,0)$])

    // Título interno
    draw.content(
      (2.8, 6.2),
      [Gradiente descendente para $J(w_1,w_2)$],
      anchor: "center",
    )
  }),
  caption: [
    Representação geométrica do gradiente descendente a partir de
    $w^{(0)} = (1,1)$ até $w^{(4)}$.
  ],
)
