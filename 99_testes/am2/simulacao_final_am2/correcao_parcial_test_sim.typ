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
#let nota(body) = box("Nota", body, fill: yellow.lighten(78%))

#align(center)[
  #text(size: 16pt, weight: "bold")[Correção parcial — Test-sim]

  #v(0.25em)
  #text(size: 10pt)[Corrigido até ao exercício 3]
]

#v(0.8em)

#nota[
Corrigi apenas o que aparece resolvido em `Test-sim.pdf`: exercícios 1, 2 e 3. O resto fica em branco para continuares.
]

= 1. Domínios

== a) $f(x,y)=frac(2x-y, sqrt(x^2-y))$

Como a raiz está no denominador:

$ x^2-y > 0 $

$ y < x^2 $

Logo:

$ D_f={(x,y) in RR^2: y<x^2} $

#bom[
Chegaste à condição essencial $y<x^2$. A ideia principal está certa.
]

#erro[
Na escrita do domínio, não pode ficar $y != x^2$. Isso só excluía a parábola, mas aceitava pontos acima dela. Como a raiz está no denominador, tem de ser mesmo $y<x^2$.

No esboço, a região é abaixo da parábola $y=x^2$, sem incluir a própria parábola.
]

== b) $g(x,y)=ln(x y)$

O argumento do logaritmo tem de ser positivo:

$ x y > 0 $

Isto acontece em dois casos:

$ x>0 " e " y>0 $

ou

$ x<0 " e " y<0 $

Logo:

$ D_g={(x,y): x>0 and y>0} union {(x,y): x<0 and y<0} $

#bom[
A condição $x y>0$ está certa.
]

#erro[
Faltava concluir os casos. Produto positivo significa sinais iguais: 1.º quadrante e 3.º quadrante. Os eixos ficam excluídos.
]

== c) $h(x,y)=sqrt(25-x^2-4y^2)$

Como é uma raiz no numerador:

$ 25-x^2-4y^2 >= 0 $

$ x^2+4y^2 <= 25 $

Forma padrão:

$ frac(x^2,25)+frac(y^2,25/4) <= 1 $

Logo o domínio é a elipse:

$ D_h={(x,y) in RR^2: frac(x^2,25)+frac(y^2,25/4)<=1} $

#bom[
Percebeste que era preciso impor o radicando maior ou igual a zero.
]

#erro[
O erro foi transformar a elipse numa circunferência. Não podes passar de $x^2+4y^2<=25$ para $x^2+y^2<=25/4$.

O coeficiente $4$ só afeta o termo em $y$. A região correta é uma elipse com semieixo $5$ no eixo $x$ e semieixo $5/2$ no eixo $y$.
]

= 2. Limites e continuidade

== a) $display(lim_((x,y)->(1,2))) frac(4x^2 y, x^2+y^2)$

A função é contínua no ponto, porque o denominador não anula em $(1,2)$.

$ frac(4(1)^2(2), (1)^2+(2)^2)=frac(8,5) $

Logo:

$ display(lim_((x,y)->(1,2))) frac(4x^2 y, x^2+y^2)=frac(8,5) $

#bom[
Está certo. O valor $8/5$ e a conclusão de continuidade no ponto estão bem.
]

== b) $display(lim_((x,y)->(0,0))) frac(x^3-y^3, x^3+y^3)$

Pelo caminho $y=m x$:

$ frac(x^3-(m x)^3, x^3+(m x)^3)=frac(x^3(1-m^3), x^3(1+m^3)) $

$ =frac(1-m^3, 1+m^3) $

Como o resultado depende de $m$, o limite não existe.

#bom[
Está certo. Usaste bem a família $y=m x$ e concluíste que depende de $m$.
]

#erro[
Só faltava cuidado formal: quando $m=-1$, o denominador dessa expressão anula. Mas isso não muda a conclusão principal; basta escolher dois valores de $m$ válidos que deem resultados diferentes.
]

== c) Continuidade de $F$ em $(0,0)$

$ F(x,y)=cases(
  frac(2x^2 y, x^2+y^2) & "se " (x,y)!=(0,0),
  0 & "se " (x,y)=(0,0),
) $

Pelo caminho $y=m x$:

$ frac(2x^2(m x), x^2+(m x)^2)=frac(2m x^3, x^2(1+m^2))=frac(2m x, 1+m^2) -> 0 $

Pelo caminho $y=m x^2$:

$ frac(2x^2(m x^2), x^2+(m x^2)^2)=frac(2m x^4, x^2(1+m^2 x^2))=frac(2m x^2, 1+m^2 x^2) -> 0 $

Como $F(0,0)=0$, conclui-se que a função é contínua em $(0,0)$ no critério usado na disciplina.

#bom[
Está bem encaminhado e a conclusão está certa: a função é contínua em $(0,0)$.
]

#erro[
Na primeira família, cuidado com a simplificação: depois de substituir $y=m x$, fica $frac(2m x,1+m^2)$, não apenas uma expressão dependente de $m$. Como ainda tem $x$ e $x->0$, o limite dá $0$.
]

= 3. Derivadas parciais

$ f(x,y)=x^2+2x y+y^2 $

== a) Derivadas

$ f_x=2x+2y=2(x+y) $

$ f_y=2x+2y=2(x+y) $

#bom[
Está certo.
]

== b) No ponto $(1,2)$

$ f_x(1,2)=2(1+2)=6 $

$ f_y(1,2)=2(1+2)=6 $

#bom[
Está certo.
]

== c) Interpretação geométrica

No ponto $(1,2)$, a superfície tem inclinação $6$ na direção de $x$ e inclinação $6$ na direção de $y$.

#erro[
A tua resposta estava demasiado vaga. Não é “uma reta”; é a inclinação da superfície $z=f(x,y)$ quando se varia uma variável e se mantém a outra fixa.
]

== d) Maior influência

Como:

$ f_x(1,2)=f_y(1,2)=6 $

as duas variáveis têm a mesma influência local na variação da função nesse ponto.

#bom[
A conclusão está certa: têm a mesma influência.
]

= Resumo

#table(
  columns: (auto, auto, 1fr),
  inset: 6pt,
  align: (left, left, left),
  [*Alínea*], [*Estado*], [*Comentário*],
  [1.a], [Quase], [Condição certa, mas domínio deve ser $y<x^2$, não $y!=x^2$.],
  [1.b], [Parcial], [Faltava separar em 1.º e 3.º quadrantes.],
  [1.c], [Parcial], [Radicando certo, mas a região é elipse, não circunferência.],
  [2.a], [Certa], [Valor e continuidade corretos.],
  [2.b], [Certa], [Boa conclusão por dependência de $m$.],
  [2.c], [Quase], [Conclusão certa; só ajustar a simplificação.],
  [3.a-b], [Certa], [Derivadas e valores no ponto corretos.],
  [3.c], [Parcial], [Faltou interpretar como inclinação/taxa de variação da superfície.],
  [3.d], [Certa], [Mesma influência local.],
)

