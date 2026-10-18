= Ficha 1 — Domínios (ex 1-5)

#let wrong(body) = text(fill: red, strike(body))
#let right(body) = text(fill: green.darken(20%), weight: "bold", body)
#let note(body) = block(
  fill: yellow.lighten(70%),
  inset: 8pt,
  radius: 4pt,
  width: 100%,
  [*Nota:* #body],
)

== 1. $f(x,y) = 2x + 3y$

#wrong[$D = { RR }$]
#right[$D = RR^2$]

#note[Função polinomial — sem restrições. Domínio é o plano todo $RR^2$, não $RR$.]

*Imagem:* $"Im"(f) = RR$

#note[$f$ é linear sobrejetiva. Variando $x, y$ em $RR^2$ cobre-se todo $RR$.]

== 2. $f(x,y) = (2x)/(x^2 + y^2 + 1)$

#wrong[
  $x^2 + y^2 + 1 != 0$\
  $x^2 + y^2 != 1$\
  $D = { RR \\ x^2 + y^2 = 1 }$
]

#right[
  $x^2 + y^2 + 1 != 0$\
  $x^2 + y^2 != -1$\
  $D = RR^2$
]

#note[
  *Erro de sinal:* ao passar o $+1$ para o outro lado fica $-1$, não $+1$.\
  Como $x^2 + y^2 >= 0$ sempre, então $x^2 + y^2 + 1 >= 1 > 0$ em todo o $RR^2$.\
  Denominador *nunca* anula → não há restrição → $D = RR^2$.
]

== 3. $f(x,y) = (3x^2 + y)/(x^2 + y^2)$

#wrong[
  $x^2 + y^2 != 0$\
  $x^2 != -y^2$\
  $D = { RR }$
]

#right[
  $x^2 + y^2 != 0$\
  $D = RR^2 \\ {(0,0)}$
]

#note[
  $x^2 + y^2 = 0$ acontece *apenas* em $(0,0)$ (soma de dois quadrados só é zero se ambos forem zero).\
  Falta excluir o ponto $(0,0)$ do domínio. Resposta `$D = RR$` é dupla erro: notação ($RR^2$) e omissão da origem.
]

== 4. $f(x,y) = (x^3)/(x - y)$

#right[
  $x - y != 0$\
  $x != y$\
  $D = RR^2 \\ {(x,y): y = x}$
]

#note[Correto. Apenas ajustar notação para $RR^2$.]

== 5. $f(x,y) = (2x + y)/sqrt(x^2 - y)$

#wrong[
  $x^2 - y >= 0$\
  $x^2 >= y$\
  $D = { RR \\ x^2 >= y }$
]

#right[
  $x^2 - y > 0$ #text(red)[(estrito!)]\
  $y < x^2$\
  $D = {(x,y) in RR^2 : y < x^2}$
]

#note[
  *Erro crítico — denominador com raiz:*\
  - Numa raiz simples: radicando $>= 0$ basta.
  - Numa raiz *no denominador*: radicando tem de ser *estritamente* $> 0$ (se for $0$, denominador $= 0$ → indefinido).\
  Por isso $x^2 - y > 0$ (não $>=$), ou seja $y < x^2$ (região *abaixo* da parábola, sem a curva).\
  \
  *Notação invertida:* `${RR backslash x^2 >= y}$` lê-se "R menos a região" — confuso e incorreto. Escrever sempre `${(x,y) in RR^2 : "condição"}`.
]

== Resumo de erros

#table(
  columns: (auto, auto, 1fr),
  inset: 6pt,
  align: (center, center, left),
  [*Ex*], [*Status*], [*Problema*],
  [1], [#text(orange)[⚠]], [Notação $RR$ vs $RR^2$ + falta resposta imagem],
  [2], [#text(red)[✗]], [Sinal errado: $!= -1$ (não $+1$)],
  [3], [#text(red)[✗]], [Falta excluir $(0,0)$],
  [4], [#text(green.darken(20%))[✓]], [Correto (só ajustar $RR^2$)],
  [5], [#text(red)[✗]], [$>=$ deve ser $>$ (denominador com raiz)],
)

== Padrões a corrigir

1. *Notação:* domínio em $RR^2$, escrever `${(x,y) in RR^2 : "..."}`.
2. *Sinais ao passar termos:* $+1$ passa como $-1$, não $+1$.
3. *Soma de quadrados $= 0$:* só em ponto isolado $(0,0)$. Excluir explicitamente.
4. *Raiz no denominador:* radicando $> 0$ (estrito), não $>=$.
5. *Verificar caso limite* antes de concluir (substituir ponto suspeito).

// Local Variables:
// typst-preview--master-file: "/var/home/fabio/Documents/into_sparta_life/02_faculdade/99_testes/am2/ficha_1_part1/main.typ"
// End:
