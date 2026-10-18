#set page(margin: 1.7cm, numbering: "1")
#set text(size: 10pt, lang: "pt")
#set heading(numbering: "1.1.")
#set enum(numbering: "1.a)", full: false)

#let resposta(body) = block(
  fill: gray.lighten(88%),
  inset: 8pt,
  radius: 4pt,
  width: 100%,
  body,
)

#let nota(body) = block(
  fill: yellow.lighten(75%),
  inset: 8pt,
  radius: 4pt,
  width: 100%,
  [*Nota:* #body],
)

#align(center)[
  #text(size: 16pt, weight: "bold")[AM2 — Ficha de Reforço]

  #v(0.3em)
  #text(size: 10pt)[Junção: Ficha 1 + Ficha 2]
]

#v(0.8em)

#nota[
Esta ficha não é uma cópia integral das Listas 1 e 2. É uma ficha de reforço com os tipos de exercício que ficaram por consolidar: domínios, esboços, limites, continuidade, caminhos, limites iterados, derivadas parciais, interpretação e quociente incremental.
]

= Parte A — Domínios e Esboços

== 1. Função polinomial e imagem

Dada $f: RR^2 -> RR$, $f(x,y)=2x+3y$:

1. Determine o domínio.
2. Determine a imagem.

#resposta[
Espaço para resposta:

#v(3cm)
]

== 2. Denominador que nunca anula

Determine o domínio:

$ f(x,y)=frac(2x, x^2+y^2+1) $

#resposta[
Espaço para resposta:

#v(3cm)
]

== 3. Soma de quadrados no denominador

Determine o domínio:

$ f(x,y)=frac(3 x^2+y, x^2+y^2) $

#resposta[
Espaço para resposta:

#v(3cm)
]

== 4. Reta excluída

Determine o domínio:

$ f(x,y)=frac(x^3, x-y) $

#resposta[
Espaço para resposta:

#v(3cm)
]

== 5. Raiz no denominador

Determine e esboce o domínio:

$ f(x,y)=frac(2x+y, sqrt(x^2-y)) $

#resposta[
Espaço para resposta:

#v(4cm)
]

== 6. Reta como fronteira do domínio

Represente graficamente o domínio dado por:

$ x+y-1+z^2=0, quad z>=0 $

#resposta[
Espaço para resposta:

#v(4cm)
]

== 7. Raiz no numerador e denominador algébrico

Determine e esboce o domínio:

$ f(x,y)=frac(sqrt(y-x^2), 1-x^2) $

#resposta[
Espaço para resposta:

#v(4cm)
]

== 8. Logaritmo e parábola horizontal

Determine e esboce o domínio:

$ f(x,y)=x ln(x-y^2) $

#resposta[
Espaço para resposta:

#v(4cm)
]

== 9. Produto dentro do logaritmo

Determine e esboce o domínio:

$ f(x,y)=ln(x y) $

#resposta[
Espaço para resposta:

#v(4cm)
]

== 10. Elipse

Determine e esboce o domínio:

$ f(x,y)=sqrt(16-4x^2-y^2) $

#resposta[
Espaço para resposta:

#v(4cm)
]

= Parte B — Limites e Continuidade

== 11. Limites por substituição

Calcule os limites e indique se há continuidade no ponto:

1. $display(lim_((x,y)->(1,2))) frac(5x^2 y, x^2+y^2)$
2. $display(lim_((x,y)->(2,1))) (x+3y^2)$
3. $display(lim_((x,y)->(2,4))) frac(x+y, x-y)$
4. $display(lim_((x,y)->(-1,2))) e^(x y)$

#resposta[
Espaço para resposta:

#v(6cm)
]

== 12. Caminhos com retas e parábolas

Estude:

$ display(lim_((x,y)->(0,0))) frac(x^3-y^3, x^3+y^3) $

Use pelo menos $y=m x$ e $y=m x^2$.

#resposta[
Espaço para resposta:

#v(5cm)
]

== 13. Continuidade por ramos

Verifique se é contínua em $(0,0)$:

$ f(x,y)=cases(
  frac(3x^2 y, x^2+y^2) & "se " (x,y)!=(0,0),
  0 & "se " (x,y)=(0,0),
) $

#resposta[
Espaço para resposta:

#v(5cm)
]

== 14. Dois caminhos impostos

Verifique se o limite existe usando os caminhos $x=2y$ e $y=2x$:

$ display(lim_((x,y)->(0,0))) frac(x+y, x-y) $

#resposta[
Espaço para resposta:

#v(4cm)
]

== 15. Caminhos em torno de outro ponto

Estude a continuidade em $(1,2)$:

$ f(x,y)=cases(
  frac((x-1)^2(y-2), (x-1)^2+(y-2)^2) & "se " (x,y)!=(1,2),
  5 & "se " (x,y)=(1,2),
) $

Use uma família de retas e uma família de parábolas que passem por $(1,2)$.

#resposta[
Espaço para resposta:

#v(7cm)
]

== 16. Limites iterados

Calcule e compare:

$ f(x,y)=frac(x-y, x+y^2) $

1. $display(lim_(x->0)) [display(lim_(y->0)) f(x,y)]$
2. $display(lim_(y->0)) [display(lim_(x->0)) f(x,y)]$

#resposta[
Espaço para resposta:

#v(5cm)
]

== 17. Estabilidade numérica

Considere:

$ f(x,y)=frac(x^2 y, x^4+y^2) $

Analise os caminhos $y=x^2$ e $y=0$. Conclua se o limite em $(0,0)$ existe.

#resposta[
Espaço para resposta:

#v(5cm)
]

= Parte C — Derivadas Parciais

== 18. Raiz e regra da cadeia

Calcule $f_x$ e $f_y$:

$ f(x,y)=sqrt(x^2+y^2) $

#resposta[
Espaço para resposta:

#v(4cm)
]

== 19. Potência composta

Calcule $f_x$ e $f_y$:

$ z=(x^2-x y+y^2)^4 $

#resposta[
Espaço para resposta:

#v(5cm)
]

== 20. Seno com quociente

Calcule $f_x$ e $f_y$:

$ f(x,y)=frac(sin(x y^2), x^2+1) $

#resposta[
Espaço para resposta:

#v(6cm)
]

== 21. Logaritmo com produto

Calcule $f_x$ e $f_y$:

$ f(x,y)=ln(x+x^2 y^3) $

#resposta[
Espaço para resposta:

#v(5cm)
]

== 22. Produto de funções

Calcule $f_x$ e $f_y$:

$ f(x,y)=x sin(y)+y ln(x) $

#resposta[
Espaço para resposta:

#v(5cm)
]

== 23. Função definida por ramos

Considere:

$ f(x,y)=cases(
  sin(frac(x^2 y, x^2+y^2)) & "se " (x,y)!=(0,0),
  0 & "se " (x,y)=(0,0),
) $

Calcule $f_x$ para $(x,y)!=(0,0)$.

#resposta[
Espaço para resposta:

#v(6cm)
]

== 24. Interpretação geométrica

Considere uma função $z=f(x,y)$. Explique o significado geométrico de:

1. $f_x(x_0,y_0)$
2. $f_y(x_0,y_0)$

#resposta[
Espaço para resposta:

#v(4cm)
]

== 25. Derivadas e interpretação no ponto

Considere:

$ f(x,y)=x^2+2x y+y^2 $

1. Calcule $f_x$ e $f_y$.
2. Calcule $f_x(1,2)$ e $f_y(1,2)$.
3. Diga qual variável tem maior influência no ponto $(1,2)$.
4. Mostre que $f(x,y)=(x+y)^2$.

#resposta[
Espaço para resposta:

#v(7cm)
]

== 26. Quociente incremental

Usando a definição, calcule:

$ f_x(1,2) quad "para" quad f(x,y)=x y $

#resposta[
Espaço para resposta:

#v(5cm)
]

== 27. Erro comum

Um aluno afirmou:

$ frac(partial, partial x)(x y)=x $

Explique o erro cometido.

#resposta[
Espaço para resposta:

#v(4cm)
]

== 28. Contexto aplicado

O atraso numa rede é dado por:

$ D(x,y)=ln(x+y) $

1. Calcule $D_x$ e $D_y$.
2. Interprete o significado das derivadas parciais.

#resposta[
Espaço para resposta:

#v(5cm)
]

== 29. Temperatura numa placa

$ T(x,y)=100-x^2-2y^2 $

1. Calcule $T_x$ e $T_y$.
2. Determine as taxas de variação no ponto $(1,1)$.
3. Indique em que direção a temperatura diminui mais rapidamente.

#resposta[
Espaço para resposta:

#v(6cm)
]

#pagebreak()

= Gabarito Rápido

== Domínios

1. $D=RR^2$, $Im(f)=RR$.

2. $D=RR^2$.

3. $D=RR^2 \\ {(0,0)}$.

4. $D=RR^2 \\ {(x,y): x=y}$.

5. $D={(x,y) in RR^2: y < x^2}$.

6. $z=sqrt(1-x-y)$, logo $D={(x,y): x+y<=1}$.

7. $D={(x,y) in RR^2: y>=x^2 and x != plus.minus 1}$.

8. $D={(x,y) in RR^2: x>y^2}$.

9. $D={(x,y): x>0 and y>0} union {(x,y): x<0 and y<0}$.

10. $D={(x,y) in RR^2: x^2/4 + y^2/16 <= 1}$.

== Limites

11. $2$, $5$, $-3$, $e^(-2)$.

12. Não existe; nas retas $y=m x$ fica $frac(1-m^3,1+m^3)$.

13. É contínua; por exemplo, $abs(frac(3x^2 y, x^2+y^2)) <= 3 abs(y) -> 0$.

14. Não existe: em $x=2y$ dá $3$; em $y=2x$ dá $-3$.

15. O limite dá $0$, mas $f(1,2)=5$, logo não é contínua.

16. Primeiro iterado: $1$. Segundo iterado: $-1$.

17. Em $y=x^2$ dá $1/2$; em $y=0$ dá $0$. O limite não existe.

== Derivadas

18. $f_x=frac(x, sqrt(x^2+y^2))$, $f_y=frac(y, sqrt(x^2+y^2))$.

19. $z_x=4(x^2-x y+y^2)^3(2x-y)$, $z_y=4(x^2-x y+y^2)^3(-x+2y)$.

20. $f_x=frac(y^2 cos(x y^2)(x^2+1)-2x sin(x y^2), (x^2+1)^2)$.

$f_y=frac(2x y cos(x y^2), x^2+1)$.

21. $f_x=frac(1+2x y^3, x+x^2 y^3)$, $f_y=frac(3x^2 y^2, x+x^2 y^3)$.

22. $f_x=sin(y)+frac(y,x)$, $f_y=x cos(y)+ln(x)$.

23. $f_x=frac(2x y^3 cos(frac(x^2 y, x^2+y^2)), (x^2+y^2)^2)$.

24. $f_x$ mede a inclinação da superfície na direção de $x$; $f_y$ mede a inclinação na direção de $y$.

25. $f_x=2x+2y$, $f_y=2x+2y$. Em $(1,2)$: ambos $6$; têm igual influência.

26. $f_x(1,2)=2$.

27. O erro é esquecer que, em ordem a $x$, $y$ é constante. Logo $frac(partial, partial x)(x y)=y$.

28. $D_x=D_y=frac(1,x+y)$; cada uma mede o aumento do atraso ao aumentar uma variável mantendo a outra fixa.

29. $T_x=-2x$, $T_y=-4y$. Em $(1,1)$: $T_x=-2$, $T_y=-4$; diminui mais rapidamente na direção positiva de $y$.

