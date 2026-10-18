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

*Observações:* Justifique todos os passos. Apresente as conclusões de forma explícita. Quando for pedido esboço, represente a região no plano adequado.

#v(0.8em)

= 1. (3 valores)

Considere as seguintes funções.

a) Seja $f(x,y)=frac(sqrt(y-x^2), 1-x^2)$. Determine e esboce o domínio da função.

b) Seja $g(x,y)=ln(x-y^2)$. Descreva e esboce o domínio da função.

c) Seja $h(x,y,z)=sqrt(9-x^2-y^2-z^2)$. Determine o domínio da função e interprete geometricamente.

---

= 2. (3 valores)

Calcule os limites seguintes e discuta a continuidade das funções nos pontos indicados.

a) $display(lim_((x,y)->(2,1))) frac(3x^2 y, x^2+y^2)$

b) Verifique se existe:

$ display(lim_((x,y)->(0,0))) frac(x+y, x-y) $

usando os caminhos $x=2y$ e $y=2x$.

c) Considere:

$ F(x,y)=cases(
  frac(x^2 y, x^2+y^2) & "se " (x,y)!=(0,0),
  0 & "se " (x,y)=(0,0),
) $

Verifique se $F$ é contínua em $(0,0)$.

---

= 3. (3 valores)

Considere:

$ f(x,y)=x^3-3x y^2 $

a) Calcule $f_x$ e $f_y$.

b) Determine os pontos críticos.

c) Classifique os pontos críticos.

d) Interprete o resultado obtido.

---

= 4. (3,5 valores)

Numa placa de um processador, a temperatura em função da posição é modelada por:

$ T(x,y)=x^2+4y^2-4x+8y+10 $

a) Determine os pontos críticos de $T$.

b) Classifique cada ponto crítico.

c) Interprete fisicamente o resultado no contexto da temperatura da placa.

---

= 5. (3,5 valores)

Uma superfície usada num modelo de renderização é dada por:

$ z=9-x^2-y^2 $

a) Determine a região $D$ do plano $x y$ onde a superfície está acima do plano $x y$.

b) Escreva o integral duplo que calcula o volume dessa região.

c) Use coordenadas polares para calcular o volume.

d) Explique o papel do fator que aparece quando se passa para coordenadas polares.

---

= 6. (4 valores)

Um sistema distribuído tem desempenho normalizado $y=y(x)$ modelado por:

$ x^2 y' - 2x y = 3y^4, quad y(1)=frac(1,2) $

a) Coloque a equação na forma adequada.

b) Identifique $P(x)$, $Q(x)$ e $n$.

c) Indique a substituição a usar.

d) Resolva a equação diferencial e aplique a condição inicial.

