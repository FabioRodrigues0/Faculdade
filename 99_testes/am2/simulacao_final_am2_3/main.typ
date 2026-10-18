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

*Observações:* Justifique todos os passos. Quando estudar limites por caminhos, apresente a conclusão. Quando determinar domínios, indique a condição algébrica e o esboço quando pedido.

#v(0.8em)

= 1. (3,5 valores)

Considere as seguintes funções.

a) Seja $f(x,y)=frac(sqrt(y-x^2), x^2-1)$. Determine e esboce o domínio da função.

b) Seja $g(x,y)=ln(x-y^2)$. Descreva e esboce o domínio da função.

c) Seja $h(x,y)=sqrt(36-4x^2-y^2)$. Determine o domínio da função e interprete geometricamente.

---

= 2. (3 valores)

Calcule os limites seguintes e discuta a continuidade das funções nos pontos indicados.

a) $display(lim_((x,y)->(1,2))) frac(6x^2 y, x^2+y^2)$

b) Verifique se existe:

$ display(lim_((x,y)->(0,0))) frac(x+y, x-y) $

usando os caminhos $x=2y$ e $y=2x$.

c) Considere:

$ F(x,y)=cases(
  frac(2x^2 y, x^2+y^2) & "se " (x,y)!=(0,0),
  0 & "se " (x,y)=(0,0),
) $

Verifique se $F$ é contínua em $(0,0)$ usando caminhos adequados.

---

= 3. (3,5 valores)

Considere:

$ f(x,y)=x^2+4y^2-6x+8y+20 $

a) Calcule $f_x$ e $f_y$.

b) Determine o ponto crítico.

c) Classifique o ponto crítico.

d) Interprete o resultado no contexto de uma temperatura numa placa eletrónica.

---

= 4. (3 valores)

Considere:

$ f(x,y)=x^3-3x y^2 $

a) Calcule $f_x$ e $f_y$.

b) Determine os pontos críticos.

c) Classifique os pontos críticos.

d) Explique, de forma curta, o significado de ponto de sela.

---

= 5. (4 valores)

Uma intensidade de sinal numa sala é modelada por:

$ I(x,y)=ln(x^2+y^2) $

Considere a região $R$ entre as circunferências de raios $1$ e $3$, apenas no primeiro quadrante.

a) Descreva $R$ em coordenadas polares.

b) Escreva a integral dupla de $I(x,y)$ sobre $R$ em coordenadas polares.

c) Calcule a integral.

d) Esboce a região $R$.

---

= 6. (3 valores)

Considere a equação diferencial:

$ x^2 y' - 2x y = 3y^4 $

a) Coloque a equação na forma $y'+P(x)y=Q(x)y^n$.

b) Identifique $P(x)$, $Q(x)$ e $n$.

c) Indique a substituição de Bernoulli adequada.

d) Escreva a EDO linear obtida após a substituição, sem a resolver completamente.

