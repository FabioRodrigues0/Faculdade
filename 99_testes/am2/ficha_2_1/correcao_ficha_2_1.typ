#set page(margin: 1.8cm, numbering: "1")
#set text(size: 10pt, lang: "pt")
#set heading(numbering: none)

#let box-note(title, body, fill: yellow.lighten(78%)) = block(
  fill: fill,
  inset: 8pt,
  radius: 4pt,
  width: 100%,
  [
    *#title*

    #body
  ],
)

#let duvida(body) = box-note("Dúvida / correção", body, fill: red.lighten(87%))
#let regra(body) = box-note("Regra", body, fill: blue.lighten(84%))

#align(center)[
  #text(size: 16pt, weight: "bold")[Correção — Ficha 2-1]

  #v(0.25em)
  #text(size: 10pt)[AM2 — Derivadas parciais de 1.ª ordem]
]

#v(0.8em)

#regra[
Ao derivar em ordem a $x$, o $y$ fica constante. Ao derivar em ordem a $y$, o $x$ fica constante.
]

= Exercício 1 — Derivadas parciais

== a) $f(x,y)=sqrt(x^2+y^2)$

Escreve-se como potência:

$ f(x,y)=(x^2+y^2)^(1/2) $

=== Derivada parcial em ordem a $x$

$ f_x(x,y)=frac(1,2)(x^2+y^2)^(-1/2) dot 2x $

$ f_x(x,y)=frac(x, sqrt(x^2+y^2)) $

=== Derivada parcial em ordem a $y$

$ f_y(x,y)=frac(1,2)(x^2+y^2)^(-1/2) dot 2y $

$ f_y(x,y)=frac(y, sqrt(x^2+y^2)) $

#duvida[
Não é $sqrt(2x)$ nem $sqrt(2y)$. A raiz fica no denominador porque:

$ (x^2+y^2)^(-1/2)=frac(1, sqrt(x^2+y^2)) $
]

== b) $z=(x^2-x y+y^2)^4$

Definir a parte de dentro:

$ u=x^2-x y+y^2 $

Então:

$ f=u^4 $

=== Derivada parcial em ordem a $x$

$ f_x=4u^3 dot u_x $

Como:

$ u_x=2x-y $

fica:

$ f_x(x,y)=4(x^2-x y+y^2)^3(2x-y) $

=== Derivada parcial em ordem a $y$

$ f_y=4u^3 dot u_y $

Como:

$ u_y=-x+2y $

fica:

$ f_y(x,y)=4(x^2-x y+y^2)^3(-x+2y) $

#duvida[
Em $f_x$, o $y$ é constante:

- $(x^2)'=2x$
- $(-x y)'=-y$
- $(y^2)'=0$

Em $f_y$, o $x$ é constante:

- $(x^2)'=0$
- $(-x y)'=-x$
- $(y^2)'=2y$
]

== c) $f(x,y)=frac(sin(x y^2), x^2+1)$

Aqui há regra da cadeia por causa do seno e regra do quociente quando se deriva em ordem a $x$.

=== Derivada parcial em ordem a $x$

Se:

$ N=sin(x y^2), quad D=x^2+1 $

então:

$ N_x=cos(x y^2) dot y^2 $

$ D_x=2x $

Logo:

$ f_x=frac(N_x D - N D_x, D^2) $

$ f_x(x,y)=frac(y^2 cos(x y^2)(x^2+1)-2x sin(x y^2), (x^2+1)^2) $

#duvida[
Em ordem a $x$, o denominador $x^2+1$ também varia. Por isso aparece o termo:

$ -2x sin(x y^2) $

Esse termo vem da regra do quociente.
]

=== Derivada parcial em ordem a $y$

Em ordem a $y$, o denominador $x^2+1$ é constante.

$ f_y(x,y)=frac(cos(x y^2) dot 2x y, x^2+1) $

Resposta:

$ f_y(x,y)=frac(2x y cos(x y^2), x^2+1) $

#duvida[
A derivada de $x^2+1$ em ordem a $y$ é $0$, porque não há $y$ no denominador. Por isso podes tratar $frac(1, x^2+1)$ como constante nesta derivada.
]

== d) $f(x,y)=ln(x+x^2 y^3)$

Usa-se:

$ (ln u)'=frac(u',u) $

com:

$ u=x+x^2 y^3 $

=== Derivada parcial em ordem a $x$

$ u_x=1+2x y^3 $

Logo:

$ f_x(x,y)=frac(1+2x y^3, x+x^2 y^3) $

#duvida[
Ao derivar em ordem a $x$, o $y^3$ mantém-se constante. O que muda é o $x^2$:

$ (x^2 y^3)_x=2x y^3 $

Mas também existe o termo $x$, cuja derivada é $1$. Esse $1$ não pode desaparecer.
]

=== Derivada parcial em ordem a $y$

$ u_y=3x^2 y^2 $

Logo:

$ f_y(x,y)=frac(3x^2 y^2, x+x^2 y^3) $

== e) $f(x,y)=x sin(y)+y ln(x)$

=== Derivada parcial em ordem a $x$

Em ordem a $x$, $sin(y)$ e $y$ são constantes:

$ f_x(x,y)=sin(y)+frac(y,x) $

=== Derivada parcial em ordem a $y$

Em ordem a $y$, $x$ e $ln(x)$ são constantes:

$ f_y(x,y)=x cos(y)+ln(x) $

#duvida[
Sim, há dois termos. Deriva-se termo a termo:

- $x sin(y)$
- $y ln(x)$

Em cada termo, só a variável da derivada muda; a outra fica constante.
]

= Exercício 2 — Derivada em ordem a $x$

$ f(x,y)=cases(
  sin(frac(x^2 y, x^2+y^2)) & "se " (x,y)!=(0,0),
  0 & "se " (x,y)=(0,0),
) $

Na tua folha aparece o pedido de $f_x$. Por isso a correção aqui fica só nessa parte.

== Para $(x,y)!=(0,0)$

Definir:

$ u=frac(x^2 y, x^2+y^2) $

Então:

$ f=sin(u) $

Pela regra da cadeia:

$ f_x=cos(u) dot u_x $

Agora calcula-se $u_x$ pela regra do quociente:

$ u_x=frac((2x y)(x^2+y^2)-x^2 y(2x), (x^2+y^2)^2) $

Desenvolvendo:

$ u_x=frac(2x^3 y+2x y^3-2x^3 y, (x^2+y^2)^2) $

$ u_x=frac(2x y^3, (x^2+y^2)^2) $

Logo:

$ f_x(x,y)=cos(frac(x^2 y, x^2+y^2)) dot frac(2x y^3, (x^2+y^2)^2) $

Resposta:

$ f_x(x,y)=frac(2x y^3 cos(frac(x^2 y, x^2+y^2)), (x^2+y^2)^2) $

#duvida[
Aqui é cadeia + quociente.

Primeiro deriva-se o seno:

$ sin(u)'=cos(u) dot u' $

Depois deriva-se o que está dentro do seno, que é um quociente.
]

= Avaliação do que fizeste

#table(
  columns: (auto, auto, 1fr),
  inset: 6pt,
  align: (left, left, left),
  [*Alínea*], [*Estado*], [*Comentário*],
  [1.a], [Errada], [
    A ideia de derivar a raiz estava identificada, mas aplicaste mal a regra da cadeia. O resultado não é $sqrt(2x)$ nem $sqrt(2y)$; fica $x/sqrt(x^2+y^2)$ e $y/sqrt(x^2+y^2)$.
  ],
  [1.b], [Errada, mas com pista certa], [
    Percebeste que era preciso derivar a parte de dentro, mas esqueceste a derivada da potência exterior. Faltou sempre o fator $4(x^2-x y+y^2)^3$.
  ],
  [1.c em $x$], [Parcial], [
    Estavas no caminho certo por tentares usar quociente, mas a derivada do numerador e o sinal da regra do quociente ficaram mal. Em $x$, $sin(x y^2)$ deriva para $y^2 cos(x y^2)$.
  ],
  [1.c em $y$], [Quase], [
    A tua dúvida estava bem colocada: como $x^2+1$ não tem $y$, essa parte fica constante. Só faltava derivar o seno por cadeia: $2x y cos(x y^2)$.
  ],
  [1.d em $x$], [Quase], [
    Apanhaste o termo $2x y^3$, mas faltou a derivada do $x$, que é $1$. Por isso o numerador correto é $1+2x y^3$.
  ],
  [1.d em $y$], [Parcial], [
    A estrutura $u'/u$ estava certa. O erro foi na derivada de $y^3$: deve dar $3y^2$, logo o numerador é $3x^2 y^2$.
  ],
  [1.e], [Não resolvida], [
    A dúvida “dois em função?” é mesmo o ponto principal: deriva-se termo a termo. Aqui não era uma só regra; era separar $x sin(y)$ e $y ln(x)$.
  ],
  [2], [Não resolvida], [
    A pergunta “produto + quociente?” estava perto: é cadeia + quociente. Primeiro o seno dá cosseno da parte de dentro, depois deriva-se o quociente.
  ],
)

= Padrões a corrigir

1. Em derivadas parciais, a outra variável fica constante.
2. Em funções compostas, usar sempre regra da cadeia.
3. Em quocientes, verificar se o denominador depende da variável da derivada.
4. Em logaritmos, não esquecer a derivada da parte de dentro inteira.
5. Antes de simplificar, escrever a estrutura: fora e dentro.
