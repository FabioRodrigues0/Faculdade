#set page(margin: 1.8cm, numbering: "1")
#set text(size: 10pt, lang: "pt")
#set heading(numbering: none)
#set enum(numbering: "a)", full: false)

#align(center)[
  #text(size: 15pt, weight: "bold")[Correção da Simulação Final AM2 3]

  #v(0.25em)
  #text(size: 10pt)[Foco: domínios, limites, extremos, polares e Bernoulli]
]

#v(0.8em)

== Avaliação rápida

#table(
  columns: (1.2fr, 2.5fr, 2.7fr),
  inset: 5pt,
  [Ex.], [Estado], [Prioridade],
  [1], [a) quase; b) bem; c) errado no tipo de região.], [Rever elipses: coeficientes diferentes em $x^2$ e $y^2$.],
  [2], [a) bem; b) erro de sinal; c) ideia certa, faltou prova geral.], [Muito importante: caminhos diferentes só servem para negar; para provar limite, usar majoração/polares.],
  [3], [derivadas e ponto crítico bem; classificação errada.], [Hessiano: $D>0$ e $f_(x x)>0$ dá mínimo, não máximo.],
  [4], [derivadas bem; pontos críticos incompleto.], [Quando $D=0$, usar caminhos para decidir sela.],
  [5], [começo em polares errado.], [Não esquecer $d A=r dif r dif theta$ e os limites da região.],
  [6], [não resolvido.], [Saber só pôr na forma de Bernoulli já deve dar pontos.],
)

#v(0.6em)

Estimativa, pelo que está no PDF: cerca de *10 a 12 valores*, dependendo da cotação parcial. Dá para subir depressa se corrigires 2b, 3c e o início das polares.

== 1. Domínios

=== a)

$ f(x,y)=frac(sqrt(y-x^2), x^2-1) $

Condições:

$ y-x^2 >= 0 quad => quad y >= x^2 $

$ x^2-1 != 0 quad => quad x != -1 and x != 1 $

Logo:

$ D_f = { (x,y) in RR^2 : y >= x^2 and x != -1 and x != 1 } $

O que fizeste está quase certo. No esboço, além da região acima da parábola $y=x^2$, devem ficar excluídas as retas verticais $x=-1$ e $x=1$ nos pontos onde pertenciam à região.

=== b)

$ g(x,y)=ln(x-y^2) $

Condição:

$ x-y^2 > 0 quad => quad x > y^2 $

Logo:

$ D_g = { (x,y) in RR^2 : x > y^2 } $

Isto está certo. A fronteira é a parábola horizontal $x=y^2$ e a região é à direita dela, sem incluir a fronteira.

=== c)

$ h(x,y)=sqrt(36-4x^2-y^2) $

Condição:

$ 36-4x^2-y^2 >= 0 $

$ 4x^2+y^2 <= 36 $

Dividindo por $36$:

$ frac(x^2,9)+frac(y^2,36) <= 1 $

Logo:

$ D_h = { (x,y) in RR^2 : frac(x^2,9)+frac(y^2,36) <= 1 } $

Aqui o teu erro foi transformar isto numa expressão parecida com $x^2+y^2$. Como o coeficiente de $x^2$ é $4$, não é circunferência: é uma *elipse*, com semi-eixo $3$ no eixo $x$ e semi-eixo $6$ no eixo $y$.

Geometricamente, o domínio é uma elipse preenchida no plano $x y$. O gráfico de $z=sqrt(36-4x^2-y^2)$ é a parte superior de um elipsoide.

== 2. Limites e continuidade

=== a)

$ display(lim_((x,y)->(1,2))) frac(6x^2 y, x^2+y^2) $

Como o denominador não é zero em $(1,2)$:

$ frac(6 dot 1^2 dot 2, 1^2+2^2)=frac(12,5) $

Está bem. A função é contínua em $(1,2)$ porque é quociente de polinómios e o denominador não anula nesse ponto.

=== b)

$ display(lim_((x,y)->(0,0))) frac(x+y, x-y) $

Pelo caminho $y=2x$:

$ frac(x+2x, x-2x)=frac(3x,-x)=-3 $

Pelo caminho $x=2y$:

$ frac(2y+y, 2y-y)=frac(3y,y)=3 $

Como os valores são diferentes:

$ display(lim_((x,y)->(0,0))) frac(x+y, x-y) " não existe" $

O teu erro foi só de sinal no caminho $y=2x$: $1-2=-1$, não $1$.

=== c)

$ F(x,y)=cases(
  frac(2x^2 y, x^2+y^2) & "se " (x,y)!=(0,0),
  0 & "se " (x,y)=(0,0),
) $

Pelos caminhos que fizeste:

$ y=m x quad => quad frac(2x^2(m x), x^2+(m x)^2)=frac(2m x, 1+m^2) -> 0 $

$ y=m x^2 quad => quad frac(2x^2(m x^2), x^2+(m x^2)^2)=frac(2m x^2, 1+m^2 x^2) -> 0 $

Esses caminhos dão $0$, mas isso sozinho ainda não prova que o limite existe. Para provar, usa uma majoração:

$ abs(frac(2x^2 y, x^2+y^2)) = 2 abs(y) frac(x^2, x^2+y^2) <= 2 abs(y) $

Como $2 abs(y) -> 0$ quando $(x,y)->(0,0)$, pelo teorema do confronto:

$ display(lim_((x,y)->(0,0))) frac(2x^2 y, x^2+y^2)=0 $

Como $F(0,0)=0$, a função é contínua em $(0,0)$.

#v(0.4em)

Resposta à tua nota a vermelho: podes dividir por $x^2$ quando estás num caminho e estás a estudar $x -> 0$ com $x != 0$. Não estás a avaliar no ponto $x=0$; estás a aproximar-te dele.

== 3. Extremos

$ f(x,y)=x^2+4y^2-6x+8y+20 $

=== a)

$ f_x=2x-6 $

$ f_y=8y+8 $

Está bem.

=== b)

Ponto crítico:

$ 2x-6=0 quad => quad x=3 $

$ 8y+8=0 quad => quad y=-1 $

Logo o ponto crítico é:

$ (3,-1) $

Está bem.

=== c)

Segundas derivadas:

$ f_(x x)=2, quad f_(y y)=8, quad f_(x y)=0 $

Determinante Hessiano:

$ D=f_(x x) f_(y y) - (f_(x y))^2 = 2 dot 8 - 0^2 = 16 $

Como:

$ D>0 " e " f_(x x)>0 $

então $(3,-1)$ é um *mínimo local*.

Aqui classificaste como máximo, mas o sinal certo dá mínimo. Regra: $D>0$ e $f_(x x)>0$ significa concavidade para cima, portanto mínimo.

=== d)

No contexto da temperatura, o ponto $(3,-1)$ representa o ponto da placa onde a temperatura atinge um valor mínimo local.

Se quiseres indicar o valor:

$ f(3,-1)=9+4-18-8+20=7 $

== 4. Ponto de sela

$ f(x,y)=x^3-3x y^2 $

=== a)

$ f_x=3x^2-3y^2 $

$ f_y=-6 x y $

As derivadas estão certas.

=== b)

Pontos críticos:

$ cases(
  3x^2-3y^2=0,
  -6 x y=0,
) $

Da primeira equação:

$ x^2=y^2 quad => quad y=x " ou " y=-x $

Da segunda:

$ x y=0 quad => quad x=0 " ou " y=0 $

A única possibilidade comum é:

$ (0,0) $

Logo o único ponto crítico é $(0,0)$.

=== c)

Segundas derivadas:

$ f_(x x)=6x, quad f_(y y)=-6x, quad f_(x y)=-6y $

No ponto $(0,0)$:

$ f_(x x)(0,0)=0, quad f_(y y)(0,0)=0, quad f_(x y)(0,0)=0 $

$ D(0,0)=0 $

O teste Hessiano é inconclusivo. Então usamos caminhos:

$ y=0 quad => quad f(x,0)=x^3 $

Quando $x>0$, $f(x,0)>0$. Quando $x<0$, $f(x,0)<0$. A função muda de sinal arbitrariamente perto de $(0,0)$.

Logo $(0,0)$ é *ponto de sela*.

=== d)

Um ponto de sela é um ponto crítico onde a função não tem máximo nem mínimo local: perto desse ponto a função sobe em algumas direções e desce noutras.

== 5. Coordenadas polares

$ I(x,y)=ln(x^2+y^2) $

A região está entre as circunferências de raios $1$ e $3$, no primeiro quadrante.

=== a)

Em polares:

$ x^2+y^2=r^2 $

Entre raios $1$ e $3$:

$ 1 <= r <= 3 $

Primeiro quadrante:

$ 0 <= theta <= pi/2 $

Logo:

$ R = { (r,theta) : 1 <= r <= 3, 0 <= theta <= pi/2 } $

=== b)

Como:

$ I(x,y)=ln(x^2+y^2)=ln(r^2) $

e:

$ d A = r dif r dif theta $

a integral é:

$ integral_0^(pi/2) integral_1^3 ln(r^2) r dif r dif theta $

O erro principal no teu começo foi esqueceres o jacobiano $r$ e usares limites que incluíam $r=0$. Aqui $r=0$ nem pertence à região, porque a região começa no raio $1$.

=== c)

$ integral_0^(pi/2) integral_1^3 ln(r^2) r dif r dif theta $

Como $ln(r^2)=2 ln r$:

$ integral 2r ln r dif r = r^2 ln r - frac(r^2,2) $

Então:

$ integral_1^3 ln(r^2) r dif r = [r^2 ln r - frac(r^2,2)]_1^3 $

$ = 9 ln 3 - frac(9,2) - (0 - frac(1,2)) $

$ = 9 ln 3 - 4 $

Logo:

$ integral_0^(pi/2) (9 ln 3 - 4) dif theta = frac(pi,2)(9 ln 3 - 4) $

=== d)

O esboço deve mostrar apenas um quarto de coroa circular no primeiro quadrante: fora do círculo de raio $1$ e dentro do círculo de raio $3$.

== 6. Bernoulli

$ x^2 y' - 2x y = 3y^4 $

=== a)

Primeiro divide-se por $x^2$ para ficar com coeficiente $1$ em $y'$:

$ y' - frac(2, x) y = frac(3, x^2) y^4 $

Comparando com:

$ y' + P(x)y = Q(x)y^n $

temos:

$ y' + (-frac(2,x)) y = frac(3,x^2) y^4 $

=== b)

$ P(x)=-frac(2,x), quad Q(x)=frac(3,x^2), quad n=4 $

=== c)

A substituição de Bernoulli é:

$ z = y^(1-n)=y^(-3) $

=== d)

A fórmula depois da substituição é:

$ z' + (1-n)P(x) z = (1-n)Q(x) $

Como $1-n=-3$:

$ z' + (-3)(-frac(2,x))z = (-3) frac(3,x^2) $

Logo:

$ z' + frac(6,x)z = -frac(9,x^2) $

Esta é a EDO linear obtida.

== Coisas para corrigir antes de fazeres mais uma

1. Em limites por caminhos, confirma sempre o sinal depois de substituir. No 2b, esse sinal mudou a conclusão.

2. Em domínios com $4x^2+y^2$, não trates como $x^2+y^2$. Coeficientes diferentes normalmente indicam elipse.

3. Em máximos e mínimos, não basta encontrar o ponto crítico. Classifica com:

$ D=f_(x x) f_(y y) - (f_(x y))^2 $

$ D>0, f_(x x)>0 => "mínimo"; quad D>0, f_(x x)<0 => "máximo"; quad D<0 => "sela"; quad D=0 => "inconclusivo" $

4. Em polares, escreve sempre esta linha antes de integrar:

$ x=r cos theta, quad y=r sin theta, quad x^2+y^2=r^2, quad d A = r dif r dif theta $

5. Em Bernoulli, primeiro divide para isolar $y'$. Só depois identificas $P(x)$, $Q(x)$ e $n$.
