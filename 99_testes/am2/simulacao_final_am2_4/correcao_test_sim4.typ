#set page(margin: 1.7cm, numbering: "1")
#set text(size: 10pt, lang: "pt")
#set heading(numbering: none)

#align(center)[
  #text(size: 15pt, weight: "bold")[Correção Rápida — Test-sim-4]
]

#v(0.6em)

== 1. Domínios

=== a)

$ f(x,y)=frac(sqrt(25-x^2-4y^2), x-y) $

Condições:

$ 25-x^2-4y^2 >= 0 quad => quad x^2+4y^2 <= 25 $

$ x-y != 0 quad => quad x != y $

Logo:

$ D_f={ (x,y) in RR^2 : x^2+4y^2 <= 25 " e " x != y } $

Equivalente:

$ frac(x^2,25)+frac(y^2,25/4) <= 1 $

O que fizeste está quase certo. Atenção: a elipse tem semi-eixo $5$ em $x$ e $5/2$ em $y$. A reta $x=y$ fica excluída dentro da elipse.

=== b)

$ g(x,y)=ln(y-x^2)+sqrt(9-x^2-y^2) $

Condições:

$ y-x^2 > 0 quad => quad y>x^2 $

$ 9-x^2-y^2 >= 0 quad => quad x^2+y^2 <= 9 $

Logo:

$ D_g={ (x,y) in RR^2 : y>x^2 " e " x^2+y^2 <= 9 } $

Estavas bem na ideia. Só cuidado: para raiz quadrada é $>=0$, não $>0$. O logaritmo é que obriga a $>0$.

=== c)

$ h(x,y,z)=sqrt(16-x^2-y^2-z^2) $

$ 16-x^2-y^2-z^2 >= 0 quad => quad x^2+y^2+z^2 <= 16 $

Logo:

$ D_h={ (x,y,z) in RR^3 : x^2+y^2+z^2 <= 16 } $

É uma bola fechada de raio $4$ centrada na origem. A tua interpretação estava certa; a notação com $[-4,4]$ sozinha não descreve a bola.

== 2. Limites

=== a)

$ display(lim_((x,y)->(2,-1))) frac(4x y^2, x^2+y^2) $

Substituição direta:

$ frac(4 dot 2 dot (-1)^2, 2^2+(-1)^2)=frac(8,5) $

Tinhas o numerador certo, mas o denominador é $4+1=5$, não $3$.

=== b)

$ display(lim_((x,y)->(0,0))) frac(x^2-y^2, x^2+y^2) $

Pelo caminho $y=0$:

$ frac(x^2-0, x^2+0)=1 $

Pelo caminho $x=0$:

$ frac(0-y^2, 0+y^2)=-1 $

Como os valores são diferentes, o limite *não existe*. A tua conta estava certa; a conclusão é que ficou mal escrita.

=== c)

$ F(x,y)=cases(
  frac(x^2 y, x^2+y^2) & "se " (x,y)!=(0,0),
  0 & "se " (x,y)=(0,0),
) $

Pelas retas $y=m x$:

$ frac(x^2(m x), x^2+(m x)^2)=frac(m x,1+m^2) -> 0 $

Pelas parábolas $y=m x^2$:

$ frac(x^2(m x^2), x^2+(m x^2)^2)=frac(m x^2,1+m^2 x^2) -> 0 $

Pelo critério usado nas aulas, nos caminhos estudados o limite tende para $0$. Como $F(0,0)=0$, conclui-se continuidade em $(0,0)$.

== 3. Extremo

$ f(x,y)=-x^2-2y^2+4x-8y+5 $

$ f_x=-2x+4, quad f_y=-4y-8 $

Ponto crítico:

$ -2x+4=0 => x=2 $

$ -4y-8=0 => y=-2 $

Logo: $(2,-2)$.

Segundas derivadas:

$ f_(x x)=-2, quad f_(y y)=-4, quad f_(x y)=0 $

$ D=(-2)(-4)-0^2=8 $

Como $D>0$ e $f_(x x)<0$, o ponto $(2,-2)$ é *máximo local*.

Aqui tinhas o ponto certo, mas classificaste ao contrário. Para lucro, representa a combinação onde o lucro atinge um máximo local.

== 4. Solução curta

$ f(x,y)=x^2-y^2+2x+4y $

$ f_x=2x+2, quad f_y=-2y+4 $

$ 2x+2=0 => x=-1 $

$ -2y+4=0 => y=2 $

Ponto crítico: $(-1,2)$.

$ f_(x x)=2, quad f_(y y)=-2, quad f_(x y)=0 $

$ D=2 dot (-2)-0^2=-4 $

Como $D<0$, o ponto $(-1,2)$ é *ponto de sela*.

== 5. Solução curta

$ T(x,y)=x+y $

Região:

$ x^2+y^2 <= 4 $, primeiro quadrante.

Em polares:

$ 0 <= r <= 2, quad 0 <= theta <= pi/2 $

$ x=r cos theta, quad y=r sin theta, quad d A=r dif r dif theta $

Integral:

$ integral_0^(pi/2) integral_0^2 (r cos theta + r sin theta) r dif r dif theta $

$ = integral_0^(pi/2) integral_0^2 r^2 (cos theta + sin theta) dif r dif theta $

$ = frac(8,3) integral_0^(pi/2) (cos theta + sin theta) dif theta $

$ = frac(8,3) (1+1)=frac(16,3) $

== 6. Solução curta

$ x y' + y = x^2 y^3 $

Divide por $x$:

$ y' + frac(1,x)y = x y^3 $

Logo:

$ P(x)=frac(1,x), quad Q(x)=x, quad n=3 $

Substituição:

$ z=y^(1-n)=y^(-2) $

EDO linear:

$ z' + (1-n)P(x)z=(1-n)Q(x) $

$ z' - frac(2,x)z = -2x $

Próximo passo: calcular o fator integrante da EDO linear.

== Prioridade final

1. Domínio: log $>0$, raiz par $>=0$, denominador $!=0$.

2. Caminhos: se dois caminhos dão valores diferentes, o limite não existe.

3. Hessiano: $D>0$ com $f_(x x)<0$ é máximo; $D>0$ com $f_(x x)>0$ é mínimo; $D<0$ é sela.

4. Polares: nunca esquecer $d A=r dif r dif theta$.

5. Bernoulli: primeiro dividir para ficar $y' + P(x)y = Q(x)y^n$.
