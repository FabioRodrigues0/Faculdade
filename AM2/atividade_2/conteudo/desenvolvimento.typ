// Substituir "Desenvolvimento" pelo título real do capítulo
= Calculo Gradiente

$
    J(w_1, w_2) = 1/2(4w_1^2 + w_1w_2 + 5w_2^2) \
    2w_1^2 + (w_1w_2)/2 + 5/2w_2^2
$
== Derivadas Parciais

$
& (partial J) / (partial w_1) = 4w_1 + w_2/2 \
\
& (partial J) / (partial w_2) = w_1/2 + 5w_2
$

== Gradiente

$
    & arrow(nabla)J(w_1; space w_2) = (4w_1 + 1/2w_2; space 1/2w_1 + 5w_2) \
    \
    & arrow(nabla)J(1; space 1) = (4 dot 1 + 1/2 dot 1; space 1/2 dot 1 + 5 dot 1\
    & arrow(nabla)J(1; space 1) = (9/2; space 11/2) \
    & arrow(nabla)J(1; space 1) = (4.5; space 5.5)
$

=  Gradiente descendente

$
    & w^((0))= (1; 1) arrow.r "Ponto inicial" \ \
    & w^((x+1)) = w^((x)) - alpha nabla J(w^((x))) arrow.r "Regra do gradiente descendente" \ \
$

== Primeira iteração

$
    & w^((1))= (1; 1) - alpha (4.5; space 5.5) \
    & w^((1))= (1; space 1) - (0.45; space 0.55) \
    &  w^((1))= (0.55; space 0.45)
$

== Segunda iteração

$
    & nabla J(w^((1))) = (2.425; space 2.525) \ \
    & w^((2)) = w^((1)) - alpha dot nabla J(w^((1))) \
    & w^((2)) = (0.55; space 0.45) - 0.1 dot (2.425; space 2.525) \
    & w^((2)) = (0.55; space 0.45) - (0.2425; space 0.2525) \
    & w^((2)) = (0, 3074; space 0.1975)
$

== Terceira iteração

$
    & nabla J(w^((2))) = (1,32875; space 1.14125) \ \
    & w^((3)) = w^((2)) - alpha dot nabla J(w^((2))) \
    & w^((3)) = (0.3075; space 0.1975) - 0.1 dot (1.32875; space 1.14125) \
    & w^((3)) = (0.3075; space 0.1975) - (0.132875; space 0.114125) \
    & w^((3)) = (0.174625; space 0.083375)
$

== Quarta iteracão

$
    & nabla J(w^((3))) = (0.8185375; space 0.51298125) \ \
    & w^((4)) = w^((3)) - alpha dot nabla J(w^((3))) \
    & w^((4)) = (0.174625; space 0.083375) - 0.1 dot (1.32875; space 1.14125) \
    & w^((4)) = (0.174625; space 0.083375) - (0.08185375; space 0.051398125) \
    & w^((4)) = (0.09277125; space 0.031976875)
$

= Gráfico

#import "@preview/cetz:0.3.2": canvas, draw

#let scale = 5

#let point(w1, w2) = (w1 * scale, w2 * scale)

#let p0 = point(1, 1)
#let p1 = point(0.55, 0.45)
#let p2 = point(0.3074, 0.1975)
#let p3 = point(0.174625, 0.083375)
#let p4 = point(0.09277125, 0.031976875)

#figure(
  canvas(length: 1cm, {
    // Curvas de nível aproximadas
    // Representam valores constantes de J(w1,w2)

    draw.rect(
        (0, 0),
        (5.5, 5.5),
        stroke: gray + 0.8pt,
        fill: gradient.radial(
            (rgb("#b40426"), 0%),
            (rgb("#dd4f33"), 18%),
            (rgb("#e16845"), 30%),
            (rgb("#f9a825"), 48%),
            (rgb("#f9d057"), 62%),
            (rgb("#336699"), 80%),
            (rgb("#003377"), 100%),
            center: (15%, 88%),
            focal-center: (10%, 93%),
            focal-radius: 2%,
            radius: 110%,
        )
    )

    // Eixos
    draw.line((-0.3, 0), (5.5, 0), mark: (end: ">"))
    draw.line((0, -0.3), (0, 5.5), mark: (end: ">"))

    draw.content((5.7, -0.1), [$w_1$])
    draw.content((-0.2, 5.7), [$w_2$])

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
      draw.content(p0, [$w^((0))$],padding: (0, .2) , anchor: "south-west")
      draw.content(p1, [$w^((1))$], padding: (0, .3), anchor: "south-west")
      draw.content(p2, [$w^((2))$], padding: (0, .35) ,anchor: "south-west")
      draw.content(p3, [$w^((3))$], padding: (.2, -.55) ,anchor: "south-west")
      draw.content(p4, [$w^((4))$], padding: (-.1, .4) ,anchor: "south-west")

    // Mínimo
    draw.circle((0, 0), radius: 0.08, fill: green)
      draw.content((-0.5, -0.45), [$(0,0)$])

    // Título interno
    draw.content(
      (2.8, 6.2),
      [Gradiente descendente para $J(w_1,w_2)$],
      anchor: "center",
    )
  }),
  caption: [
    Representação geométrica do gradiente descendente a partir de
      $w^((0)) = (1,1)$ até $w^((4))$.
  ],
)

// Local Variables:
// typst-preview--master-file: "/var/home/fabio/Documents/into_sparta_life/02_faculdade/03_trabalhos_praticos/am2/atividade_2/main.typ"
// End:
