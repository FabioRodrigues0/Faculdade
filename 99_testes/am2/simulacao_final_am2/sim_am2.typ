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

*Observações:* Justifique todos os passos. Sempre que estudar um limite por caminhos, conclua explicitamente sobre a existência do limite. Sempre que for pedido esboço, represente a região no plano adequado.

#v(0.8em)

= 1. (3,5 valores)

Considere as seguintes funções.

a) Seja $f(x,y)=frac(2x-y, sqrt(x^2-y))$. Determine e esboce o domínio da função.

b) Seja $g(x,y)=ln(x y)$. Descreva e esboce o domínio da função.

c) Seja $h(x,y)=sqrt(25-x^2-4y^2)$. Determine o domínio da função e interprete geometricamente a região obtida.

---

= 2. (3,5 valores)

Calcule os limites seguintes e discuta a continuidade das funções nos pontos indicados.

a) $display(lim_((x,y)->(1,2))) frac(4x^2 y, x^2+y^2)$

b) $display(lim_((x,y)->(0,0))) frac(x^3-y^3, x^3+y^3)$

c) Considere

$ F(x,y)=cases(
  frac(2x^2 y, x^2+y^2) & "se " (x,y)!=(0,0),
  0 & "se " (x,y)=(0,0),
) $

Verifique se $F$ é contínua em $(0,0)$.

---

= 3. (3 valores)

Considere a função:

$ f(x,y)=x^2+2x y+y^2 $

a) Calcule $f_x$ e $f_y$.

b) Calcule $f_x(1,2)$ e $f_y(1,2)$.

c) Interprete geometricamente os valores obtidos no ponto $(1,2)$.

d) No ponto $(1,2)$, qual das variáveis tem maior influência na variação da função? Justifique.

---

= 4. (3 valores)

Uma superfície usada num modelo gráfico é dada por:

$ z=4-x^2-y^2 $

e pretende-se calcular o volume da parte da superfície acima do plano $x y$.

a) Determine a região $D$ do plano $x y$ onde a superfície está acima do plano.

b) Escreva o integral duplo que calcula esse volume.

c) Use coordenadas polares para calcular o volume.

---

= 5. (3,5 valores)

Uma carga elétrica está distribuída num disco de raio $2$, centrado na origem. A densidade de carga é dada por:

$ Q(x,y)=x+y+x^2+y^2 $

a) Escreva o domínio de integração em coordenadas cartesianas.

b) Escreva o mesmo domínio em coordenadas polares.

c) Calcule a carga total do disco.

d) Explique de onde vem o fator que multiplica $d r d theta$ quando se passa para coordenadas polares.

---

= 6. (3,5 valores)

Considere a equação diferencial:

$ x^2 y' - 2x y = 3 y^4, quad y(1)=frac(1,2) $

a) Coloque a equação na forma de Bernoulli.

b) Identifique $P(x)$, $Q(x)$ e $n$.

c) Indique a substituição adequada.

d) Resolva a equação diferencial e aplique a condição inicial.
