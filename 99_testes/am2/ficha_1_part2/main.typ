#import "@local/physics-draw:0.1.0" as pd
#import "@preview/cetz:0.3.3": canvas, draw

= Ficha 1 — Parte 2 (Domínios ex 6-10)

#let wrong(body) = text(fill: red, strike(body))
#let right(body) = text(fill: green.darken(20%), weight: "bold", body)
#let note(body) = block(
  fill: yellow.lighten(70%),
  inset: 8pt,
  radius: 4pt,
  width: 100%,
  [*Nota:* #body],
)
#let regra(body) = block(
  fill: blue.lighten(80%),
  inset: 8pt,
  radius: 4pt,
  width: 100%,
  [*Regra geral:* #body],
)

== Como decidir o domínio passo-a-passo

#regra[
  *3 restrições básicas:*\
  1. *Denominador* $!= 0$ \
  2. *Radicando de raiz índice par* $>= 0$ (ou $> 0$ se a raiz está no denominador)\
  3. *Argumento de logaritmo* $> 0$\
  \
  *Identificar a forma geométrica da fronteira:*\
  - $x + y = k$ → reta\
  - $x^2 + y^2 = r^2$ → circunferência\
  - $y = x^2$ → parábola vertical (aberta para cima)\
  - $x = y^2$ → parábola horizontal (aberta para direita)\
  - $x^2/a^2 + y^2/b^2 = 1$ → elipse\
  - $x y = 0$ → eixos coordenados\
  - $y = m x$ → reta por origem (separa quadrantes)
]

== 6. $x + y - 1 + z^2 = 0, quad z >= 0$

#wrong[6. n/d]

#right[
  Isolar $z$:\
  $z^2 = 1 - x - y$\
  $z = sqrt(1 - x - y)$ (porque $z >= 0$)\
  \
  Para $z$ existir: radicando $>= 0$:\
  $1 - x - y >= 0 quad <=> quad x + y <= 1$\
  \
  $D = {(x,y) in RR^2 : x + y <= 1}$
]

#note[
  Fronteira: reta $x + y = 1$ (passa em $(1,0)$ e $(0,1)$).\
  Domínio é o *semiplano abaixo/esquerda* da reta, *incluindo* a reta (porque $<=$, não estrito).
]

#canvas(length: 0.6cm, {
  pd.plane-axes(x-min: -4, x-max: 5, y-min: -4, y-max: 5, color: black)
  // reta x+y=1 vai de (-3,4) a (4,-3)
  for x in range(-4, 5) {
    let xx = x
    let top = 1 - xx
    draw.line((xx, -4), (xx, calc.min(top, 5)), stroke: blue.lighten(55%) + 0.6pt)
  }
  draw.line((-4, 5), (5, -4), stroke: blue + 1pt)
  draw.content((3.5, -1.8), [$x + y = 1$])
  draw.content((-1.5, -1.5), [$D$])
})

== 7. $f(x,y) = sqrt(y - x^2) / (1 - x^2)$

#wrong[
  $1 - x^2 != 0$\
  $-x^2 != -1 (times 1)$\
  $x^2 != 1$\
  $x != sqrt(1)$\
  $x = 1 and x = -1$\
  \
  $y - x^2 >= 0$\
  $-x^2 >= -y (times 1)$\
  $x^2 >= y$
]

#right[
  *Restrição 1* (denominador):\
  $1 - x^2 != 0 quad <=> quad x^2 != 1 quad <=> quad x != plus.minus 1$\
  \
  *Restrição 2* (raiz no numerador, índice par, NÃO está no denominador):\
  $y - x^2 >= 0 quad <=> quad y >= x^2$\
  \
  $D = {(x,y) in RR^2 : y >= x^2 and x != plus.minus 1}$
]

#note[
  *Erro grave de inequação:* multiplicar por $-1$ INVERTE a desigualdade.\
  $-x^2 >= -y$ #text(red)[$arrow.r.long$] $times (-1)$ #text(red)[$arrow.r.long$] $x^2 <= y$ (não $>=$!)\
  Ou seja $y >= x^2$ (região *ACIMA* da parábola, incluindo a curva).\
  \
  *Erro de notação:* $x = sqrt(1)$ não tem sentido aqui. Querias dizer $x != plus.minus 1$ (excluídos).\
  Escrever "$x = 1$ and $x = -1$" é impossível (x não pode ser dois valores). Usar $x in {1, -1}$ para descrever *valores excluídos*.
]

#canvas(length: 0.6cm, {
  pd.plane-axes(x-min: -4, x-max: 4, y-min: -2, y-max: 6, color: black)
  // região y >= x²
  let pts = (-3, -2.5, -2, -1.5, -1, -0.5, 0, 0.5, 1, 1.5, 2, 2.5, 3)
  for x in pts {
    let xx = x
    let bot = xx * xx
    if bot < 6 {
      draw.line((xx, bot), (xx, 6), stroke: blue.lighten(55%) + 0.6pt)
    }
  }
  // parábola y = x²
  let pb = ()
  let i = -2.5
  while i <= 2.5 {
    pb.push((i, i * i))
    i = i + 0.25
  }
  for j in range(0, pb.len() - 1) {
    draw.line(pb.at(j), pb.at(j + 1), stroke: blue + 1pt)
  }
  // retas verticais excluídas
  draw.line((1, -2), (1, 6), stroke: (paint: red, thickness: 1pt, dash: "dashed"))
  draw.line((-1, -2), (-1, 6), stroke: (paint: red, thickness: 1pt, dash: "dashed"))
  draw.content((2.3, 4), [$y = x^2$])
  draw.content((1.4, -1.4), text(fill: red)[$x = 1$])
  draw.content((-1.5, -1.4), text(fill: red)[$x = -1$])
  draw.content((0, 4.5), [$D$])
})

== 8. $f(x,y) = x ln(x - y^2)$

#right[
  Argumento de log $> 0$:\
  $x - y^2 > 0 quad <=> quad x > y^2$\
  \
  $D = {(x,y) in RR^2 : x > y^2}$
]

#note[
  Fronteira: parábola *horizontal* $x = y^2$ (aberta para a *direita*).\
  Domínio é a região *à direita* da parábola, *sem* a curva (porque $>$, estrito).\
  \
  *Distinguir:*\
  - $y = x^2$ → parábola vertical (depende de $x$, abre p/ cima)\
  - $x = y^2$ → parábola horizontal (depende de $y$, abre p/ direita)
]

#canvas(length: 0.6cm, {
  pd.plane-axes(x-min: -2, x-max: 6, y-min: -4, y-max: 4, color: black)
  // região x > y²
  let yvals = (-2.5, -2, -1.5, -1, -0.5, 0, 0.5, 1, 1.5, 2, 2.5)
  for y in yvals {
    let yy = y
    let left = yy * yy
    if left < 6 {
      draw.line((left, yy), (6, yy), stroke: blue.lighten(55%) + 0.6pt)
    }
  }
  // parábola x = y² (tracejada — excluída)
  let pb = ()
  let i = -2.0
  while i <= 2.0 {
    pb.push((i * i, i))
    i = i + 0.2
  }
  for j in range(0, pb.len() - 1) {
    draw.line(pb.at(j), pb.at(j + 1), stroke: (paint: blue, thickness: 1pt, dash: "dashed"))
  }
  draw.content((4.5, 2.5), [$x = y^2$])
  draw.content((3, 0.5), [$D$])
  draw.content((-0.5, 3.2), text(fill: red, size: 8pt)[fronteira excluída])
})

== 9. $f(x,y) = ln(x y)$

#right[
  Argumento de log $> 0$:\
  $x y > 0$\
  \
  Caso A: $x > 0 and y > 0$ → *1º quadrante*\
  Caso B: $x < 0 and y < 0$ → *3º quadrante*\
  \
  $D = {(x,y) : x > 0 and y > 0} union {(x,y) : x < 0 and y < 0}$
]

#note[
  *Produto positivo* $arrow.r$ ambos com mesmo sinal:\
  - ambos positivos → 1º quadrante\
  - ambos negativos → 3º quadrante\
  \
  Eixos $x = 0$ e $y = 0$ *excluídos* (porque tornariam $x y = 0$, não $> 0$).\
  Logo: 1º e 3º quadrantes *abertos* (sem os eixos).
]

#canvas(length: 0.6cm, {
  pd.plane-axes(x-min: -4, x-max: 4, y-min: -4, y-max: 4, color: black)
  // 1º quadrante (x>0, y>0)
  for x in range(1, 4) {
    draw.line((x, 0.2), (x, 4), stroke: blue.lighten(55%) + 0.6pt)
  }
  // 3º quadrante (x<0, y<0)
  for x in range(-3, 0) {
    draw.line((x, -4), (x, -0.2), stroke: blue.lighten(55%) + 0.6pt)
  }
  draw.content((2.5, 2.5), [$D_1$])
  draw.content((-2.5, -2.5), [$D_2$])
  draw.content((2.5, -2.5), text(fill: red, size: 9pt)[$x y < 0$])
  draw.content((-2.5, 2.5), text(fill: red, size: 9pt)[$x y < 0$])
})

== 10. $f(x,y) = sqrt(16 - 4x^2 - y^2)$

#right[
  Radicando $>= 0$:\
  $16 - 4x^2 - y^2 >= 0$\
  $4x^2 + y^2 <= 16$\
  $x^2/4 + y^2/16 <= 1$\
  \
  $D = {(x,y) in RR^2 : x^2/4 + y^2/16 <= 1}$
]

#note[
  Fronteira: *elipse* com semieixos $a = 2$ (eixo $x$) e $b = 4$ (eixo $y$).\
  Domínio = interior + fronteira da elipse (inclui a curva porque $<=$, não estrito).\
  \
  *Como identificar semieixos:*\
  - Forma padrão: $x^2/a^2 + y^2/b^2 = 1$
  - Aqui: $4x^2 = x^2/(1\/4)$, então $a^2 = 1/4$... espera!
  - Refazer: $4x^2 + y^2 <= 16$ → dividir por 16: $x^2/4 + y^2/16 <= 1$ → $a^2 = 4$ ($a = 2$), $b^2 = 16$ ($b = 4$).
]

#canvas(length: 0.5cm, {
  pd.plane-axes(x-min: -4, x-max: 4, y-min: -5, y-max: 5, color: black)
  // elipse a=2, b=4
  let pts = ()
  let t = 0
  while t < 360 {
    let rad = t * 3.14159 / 180
    pts.push((2 * calc.cos(rad), 4 * calc.sin(rad)))
    t = t + 5
  }
  // preenchimento (linhas verticais)
  for x in (-1.8, -1.4, -1.0, -0.6, -0.2, 0.2, 0.6, 1.0, 1.4, 1.8) {
    let xx = x
    let yy = 4 * calc.sqrt(1 - xx * xx / 4)
    draw.line((xx, -yy), (xx, yy), stroke: blue.lighten(55%) + 0.6pt)
  }
  // contorno
  for j in range(0, pts.len() - 1) {
    draw.line(pts.at(j), pts.at(j + 1), stroke: blue + 1pt)
  }
  draw.line(pts.at(pts.len() - 1), pts.at(0), stroke: blue + 1pt)
  draw.content((0, 0), [$D$])
  draw.content((2.6, 0.3), [$a=2$])
  draw.content((0.5, 4.4), [$b=4$])
})

== Resumo de erros

#table(
  columns: (auto, auto, 1fr),
  inset: 6pt,
  align: (center, center, left),
  [*Ex*], [*Status*], [*Problema*],
  [6], [#text(orange)[—]], [Não tentado],
  [7], [#text(red)[✗]], [Inequação invertida ($x^2 >= y$ em vez de $y >= x^2$) + notação impossível ($x = 1$ AND $x = -1$)],
  [8], [#text(orange)[—]], [Não tentado],
  [9], [#text(orange)[—]], [Não tentado],
  [10], [#text(orange)[—]], [Não tentado],
)

== Padrões a memorizar (decidir o quadrante/região)

#regra[
  *1. Multiplicar inequação por $-1$ inverte o sinal:*\
  $-x^2 >= -y quad arrow.r quad times(-1) quad arrow.r quad x^2 <= y$\
  \
  *2. Produto $> 0$:* ambos com mesmo sinal → 1º e 3º quadrantes.\
  *Produto $< 0$:* sinais opostos → 2º e 4º quadrantes.\
  \
  *3. Soma de quadrados:* $x^2 + y^2 = 0$ só em $(0,0)$. Sempre $>= 0$.\
  \
  *4. Raiz no denominador:* radicando *estrito* $> 0$ (não $>=$).\
  \
  *5. Distinguir parábolas:*\
  - $y >= x^2$ → ACIMA da parábola vertical (aberta p/ cima)\
  - $x >= y^2$ → À DIREITA da parábola horizontal (aberta p/ direita)\
  \
  *6. Identificar semieixos elipse:* normalizar para $x^2/a^2 + y^2/b^2 = 1$. Onde $a^2$ está no denominador de $x^2$ e $b^2$ no de $y^2$.\
  \
  *7. Fronteira incluída ($<=, >=$):* linha contínua / com igualdade.\
  *Fronteira excluída ($<, >$):* linha tracejada / sem igualdade.
]

// Local Variables:
// typst-preview--master-file: "/var/home/fabio/Documents/into_sparta_life/02_faculdade/99_testes/am2/ficha_1_part2/main.typ"
// End:
