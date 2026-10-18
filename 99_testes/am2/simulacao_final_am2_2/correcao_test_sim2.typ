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
#let nota(body) = box("Nota para amanhã", body, fill: yellow.lighten(78%))

#align(center)[
  #text(size: 16pt, weight: "bold")[Correção — Test-sim2]

  #v(0.25em)
  #text(size: 10pt)[Foco para o teste final]
]

#v(0.8em)

#nota[
Corrigi apenas o que aparece feito no `Test-sim2.pdf`: exercício 1, início do 2, exercício 3 e início do 4. Para amanhã, o mais rentável é consolidar: domínios/esboços, limites por caminhos, derivadas parciais, pontos críticos e classificação.
]

= 1. Domínios

== a) $f(x,y)=frac(sqrt(y-x^2),1-x^2)$

Restrições:

$ y-x^2 >= 0 quad => quad y>=x^2 $

$ 1-x^2 != 0 quad => quad x != plus.minus 1 $

Logo:

$ D_f={(x,y) in RR^2: y>=x^2 and x != plus.minus 1} $

#bom[
Está praticamente certo. Identificaste as duas restrições importantes: raiz no numerador e denominador diferente de zero.
]

#erro[
No esboço, além da região acima da parábola $y=x^2$, tens de excluir as retas verticais $x=1$ e $x=-1$.
]

== b) $g(x,y)=ln(x-y^2)$

Restrição:

$ x-y^2>0 $

$ x>y^2 $

Logo:

$ D_g={(x,y) in RR^2: x>y^2} $

#bom[
A condição algébrica está certa.
]

#erro[
O esboço tem de ser uma parábola horizontal: $x=y^2$, aberta para a direita. A região é à direita da parábola, sem incluir a curva. Não é a parábola vertical $y=x^2$.
]

== c) $h(x,y,z)=sqrt(9-x^2-y^2-z^2)$

Restrição:

$ 9-x^2-y^2-z^2 >= 0 $

$ x^2+y^2+z^2 <= 9 $

Logo:

$ D_h={(x,y,z) in RR^3: x^2+y^2+z^2<=9} $

Interpretação: bola fechada de raio $3$ centrada na origem.

#bom[
Está certo. Disseste corretamente que é uma bola, não apenas uma circunferência.
]

= 2. Limites e continuidade

Pelo que aparece no PDF, o exercício 2 ficou quase em branco.

#nota[
Para amanhã: se o denominador não anula no ponto, substitui diretamente. Se der $0/0$ ou expressão problemática, usa caminhos.
]

Exemplo da alínea a):

$ display(lim_((x,y)->(2,1))) frac(3x^2 y, x^2+y^2) $

Como o denominador em $(2,1)$ é $4+1=5$, substitui:

$ frac(3(2)^2(1), (2)^2+(1)^2)=frac(12,5) $

= 3. Pontos críticos e sela

Função:

$ f(x,y)=x^3-3x y^2 $

== a) Derivadas parciais

$ f_x=3x^2-3y^2 $

$ f_y=-6x y $

#erro[
Aqui esteve o erro mais importante. Em $f_x$, a derivada de $x^3$ é $3x^2$, não $3x$. Em $f_y$, a derivada de $-3x y^2$ em ordem a $y$ é $-6x y$.
]

== b) Pontos críticos

Resolver:

$ f_x=0 quad "e" quad f_y=0 $

$ 3x^2-3y^2=0 quad => quad x^2=y^2 $

$ -6x y=0 quad => quad x=0 " ou " y=0 $

A única solução comum é:

$ (0,0) $

== c) Classificação

Segundas derivadas:

$ f_(x x)=6x $

$ f_(y y)=-6x $

$ f_(x y)=-6y $

No ponto $(0,0)$:

$ f_(x x)(0,0)=0, quad f_(y y)(0,0)=0, quad f_(x y)(0,0)=0 $

O teste da Hessiana fica inconclusivo.

Mas, por exemplo, no caminho $y=0$:

$ f(x,0)=x^3 $

Isto muda de sinal perto de $0$: para $x>0$ é positivo; para $x<0$ é negativo.

Logo $(0,0)$ é ponto de sela.

#erro[
Tentaste usar Hessiana, mas com as derivadas erradas. Além disso, neste exercício a Hessiana dá inconclusiva no ponto crítico, por isso é preciso olhar para caminhos/sinais da função.
]

== d) Interpretação

O ponto $(0,0)$ não é máximo nem mínimo. É ponto de sela: a função sobe numa direção e desce noutra.

= 4. Mínimo da temperatura

Função:

$ T(x,y)=x^2+4y^2-4x+8y+10 $

== a) Ponto crítico

$ T_x=2x-4 $

$ T_y=8y+8 $

Resolver:

$ 2x-4=0 quad => quad x=2 $

$ 8y+8=0 quad => quad y=-1 $

Ponto crítico:

$ (2,-1) $

#erro[
Aqui erraste o sinal do $y$. De $8y+8=0$ vem $8y=-8$, logo $y=-1$, não $y=1$.
]

== b) Classificação

Segundas derivadas:

$ T_(x x)=2 $

$ T_(y y)=8 $

$ T_(x y)=0 $

Determinante da Hessiana:

$ D=T_(x x) T_(y y) - (T_(x y))^2 $

$ D=2 dot 8 - 0^2=16>0 $

Como $T_(x x)=2>0$, o ponto crítico é mínimo local.

Como a função é quadrática com termos positivos em $x^2$ e $y^2$, é também mínimo global.

#erro[
Não é ponto de sela. Para ser sela, no teste de segunda derivada teria de dar $D<0$. Aqui dá $D>0$ e $T_(x x)>0$, logo mínimo.
]

== c) Interpretação

No ponto $(2,-1)$, a temperatura atinge o valor mínimo do modelo. Fisicamente, é a posição da placa onde a temperatura modelada é mais baixa.

= Método rápido para amanhã — pontos críticos

Para uma função $f(x,y)$:

1. Calcular $f_x$ e $f_y$.
2. Resolver o sistema $f_x=0$, $f_y=0$.
3. Calcular $f_(x x)$, $f_(y y)$, $f_(x y)$.
4. Calcular:

$ D=f_(x x) f_(y y) - (f_(x y))^2 $

5. Classificar:

#table(
  columns: (auto, 1fr),
  inset: 6pt,
  align: (left, left),
  [$D>0$ e $f_(x x)>0$], [mínimo local],
  [$D>0$ e $f_(x x)<0$], [máximo local],
  [$D<0$], [ponto de sela],
  [$D=0$], [teste inconclusivo; tentar caminhos/sinais],
)

= Prioridade de revisão

#table(
  columns: (auto, 1fr),
  inset: 6pt,
  align: (left, left),
  [1], [Domínios e esboços: raiz, denominador, logaritmo, esfera/bola.],
  [2], [Limites: substituição quando dá; caminhos quando aparece problema.],
  [3], [Derivadas parciais e pontos críticos.],
  [4], [Polares/Jacobiano em exercícios de disco.],
  [5], [Bernoulli só se ainda tiveres energia; saber ao menos pôr na forma e identificar $n$.],
)

= Resumo

#table(
  columns: (auto, auto, 1fr),
  inset: 6pt,
  align: (left, left, left),
  [*Alínea*], [*Estado*], [*Comentário*],
  [1.a], [Quase], [Condições certas; falta excluir bem $x=plus.minus 1$ no esboço.],
  [1.b], [Quase], [Condição certa; esboço deve ser parábola horizontal.],
  [1.c], [Certa], [Boa interpretação como bola em $RR^3$.],
  [2], [Pouco feito], [Treinar substituição direta e caminhos.],
  [3.a], [Errada], [Derivadas parciais erradas, sobretudo $x^3$ e $y^2$.],
  [3.b-c], [Parcial], [Ponto crítico correto é só $(0,0)$; é sela, mas por caminhos, não Hessiana normal.],
  [4.a], [Quase], [Derivadas certas; erro de sinal deu ponto $(2,1)$ em vez de $(2,-1)$.],
  [4.b-c], [Parcial], [Classificação correta é mínimo, não sela.],
)
