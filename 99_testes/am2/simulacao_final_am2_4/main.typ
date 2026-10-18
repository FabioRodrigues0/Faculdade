#set page(margin: 1.8cm, numbering: "1")
#set text(size: 10pt, lang: "pt")
#set heading(numbering: none)
#set enum(numbering: "a)", full: false)

#align(center)[
  #text(size: 16pt, weight: "bold")[Análise Matemática II]

  #v(0.25em)
  #text(size: 10pt)[Simulação de Teste — 20 valores]
]

#v(0.8em)

*Observações:* Justifique os cálculos efetuados. Quando estudar limites por caminhos, apresente a conclusão. Quando determinar domínios, indique a condição algébrica e o esboço quando pedido.

#v(0.8em)

= 1. (3,5 valores)

Considere as seguintes funções.

a) Seja $f(x,y)=frac(sqrt(25-x^2-4y^2), x-y)$. Determine e esboce o domínio da função.

b) Seja $g(x,y)=ln(y-x^2)+sqrt(9-x^2-y^2)$. Descreva o domínio da função.

c) Seja $h(x,y,z)=sqrt(16-x^2-y^2-z^2)$. Determine o domínio da função e interprete geometricamente.

---

= 2. (3 valores)

Calcule os limites seguintes e discuta a continuidade das funções nos pontos indicados.

a) $display(lim_((x,y)->(2,-1))) frac(4x y^2, x^2+y^2)$

b) Verifique se existe:

$ display(lim_((x,y)->(0,0))) frac(x^2-y^2, x^2+y^2) $

usando os caminhos $y=0$ e $x=0$.

c) Considere:

$ F(x,y)=cases(
  frac(x^2 y, x^2+y^2) & "se " (x,y)!=(0,0),
  0 & "se " (x,y)=(0,0),
) $

Verifique se $F$ é contínua em $(0,0)$.

---

= 3. (3 valores)

Considere:

$ f(x,y)=-x^2-2y^2+4x-8y+5 $

a) Calcule $f_x$ e $f_y$.

b) Determine o ponto crítico.

c) Classifique o ponto crítico.

d) Interprete o resultado no contexto de uma função de lucro de uma aplicação.

---

= 4. (3 valores)

Considere:

$ f(x,y)=x^2-y^2+2x+4y $

a) Calcule $f_x$ e $f_y$.

b) Determine os pontos críticos.

c) Classifique os pontos críticos.

d) Explique, de forma curta, como reconheceu o tipo de ponto obtido.

---

= 5. (4 valores)

Uma densidade de calor numa placa circular é modelada por:

$ T(x,y)=x+y $

Considere a região $R$ do primeiro quadrante limitada por:

$ x^2+y^2 <= 4 $

a) Descreva $R$ em coordenadas polares.

b) Escreva a integral dupla de $T(x,y)$ sobre $R$ em coordenadas polares.

c) Calcule a integral.

d) Esboce a região $R$.

---

= 6. (3,5 valores)

Considere a equação diferencial:

$ x y' + y = x^2 y^3 $

a) Coloque a equação na forma $y'+P(x)y=Q(x)y^n$.

b) Identifique $P(x)$, $Q(x)$ e $n$.

c) Indique a substituição de Bernoulli adequada.

d) Escreva a EDO linear obtida após a substituição.

e) Sem resolver completamente, indique qual seria o próximo passo para resolver a EDO linear.
