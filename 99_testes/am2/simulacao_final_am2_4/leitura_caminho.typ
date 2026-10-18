#set page(margin: 1.4cm)
#set text(size: 9.5pt, lang: "pt")
#set heading(numbering: none)

#align(center)[#text(size: 14pt, weight: "bold")[AM2 — Leitura Rápida Antes do Teste]]

#v(0.5em)

== Domínios

Ver primeiro as restrições:

- Denominador: $!=0$
- Raiz quadrada: radicando $>=0$
- Logaritmo: argumento $>0$

Exemplos de formas:

$ x^2+y^2 <= r^2 $: disco/círculo de raio $r$.

$ frac(x^2,a^2)+frac(y^2,b^2) <= 1 $: elipse, semi-eixos $a$ e $b$.

$ x^2+y^2+z^2 <= r^2 $: bola em $RR^3$.

$ y>x^2 $: acima da parábola $y=x^2$.

$ x>y^2 $: à direita da parábola $x=y^2$.

== Limites

Se o ponto não anula o denominador, substituição direta.

Se for forma indeterminada, testar caminhos.

Retas:

$ y=m x $

Parábolas:

$ y=m x^2 $

Ou os caminhos indicados no enunciado:

$ y=2x $: substituir todos os $y$ por $2x$.

$ x=2y $: substituir todos os $x$ por $2y$.

Conclusão:

- Valores diferentes em caminhos diferentes: limite não existe.
- Valores iguais nas retas/parábolas: nos caminhos estudados tende para esse valor.

Continuidade em $(0,0)$:

1. Ver se $f(0,0)$ está definido.
2. Calcular limite pelos caminhos pedidos.
3. Comparar limite com $f(0,0)$.

== Derivadas e Pontos Críticos

Ponto crítico:

$ f_x=0 " e " f_y=0 $

Depois classificar com:

$ D=f_(x x) f_(y y)-(f_(x y))^2 $

Tabela:

$ D>0 " e " f_(x x)>0 => "mínimo" $

$ D>0 " e " f_(x x)<0 => "máximo" $

$ D<0 => "ponto de sela" $

$ D=0 => "inconclusivo" $

Não classificar substituindo na função original. Substituir na função só dá o valor do máximo/mínimo.

== Polares

Escrever sempre:

$ x=r cos theta $

$ y=r sin theta $

$ x^2+y^2=r^2 $

$ d A = r dif r dif theta $

Regiões comuns:

$ x^2+y^2 <= 4 $: $0 <= r <= 2$

Primeiro quadrante: $0 <= theta <= pi/2$

Semicírculo superior: $0 <= theta <= pi$

Coroa entre raios $1$ e $3$: $1 <= r <= 3$

Integral:

$ integral integral_R f(x,y) dif A = integral integral f(r cos theta, r sin theta) r dif r dif theta $

Não esquecer o $r$ do jacobiano.

== Integrais Duplas

Se for retângulo:

$ a <= x <= b, quad c <= y <= d $

$ integral_a^b integral_c^d f(x,y) dif y dif x $

Se a região for circular, normalmente compensa usar polares.

Se aparece $x^2+y^2$, quase sempre substituir por $r^2$.

Se aparece $x+y$, substituir por:

$ r cos theta + r sin theta $

== Bernoulli

Forma:

$ y' + P(x)y = Q(x)y^n $

Passos:

1. Dividir primeiro para o coeficiente de $y'$ ficar $1$.
2. Identificar $P(x)$, $Q(x)$ e $n$.
3. Se $n != 0$ e $n != 1$, é Bernoulli.
4. Substituir:

$ z=y^(1-n) $

EDO linear:

$ z' + (1-n)P(x)z=(1-n)Q(x) $

Exemplo rápido:

$ x y' + y = x^2 y^3 $

$ y' + frac(1,x)y = x y^3 $

$ P(x)=frac(1,x), quad Q(x)=x, quad n=3 $

$ z=y^(-2) $

$ z' - frac(2,x)z=-2x $

== Erros a evitar

- Logaritmo nunca pode ter argumento $0$.
- Raiz quadrada pode ter radicando $0$.
- Em caminhos, não misturar $x=2y$ com $y=2x$.
- Em $D>0$, olhar para o sinal de $f_(x x)$.
- Em polares, substituir também $x$ e $y$, não só $x^2+y^2$.
- Em Bernoulli, não identificar $P$ e $Q$ antes de dividir pelo coeficiente de $y'$.
