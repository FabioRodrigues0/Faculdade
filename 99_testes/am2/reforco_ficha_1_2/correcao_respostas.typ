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

#let bom(body) = box("O que estava bem", body, fill: green.lighten(82%))
#let erro(body) = box("O que corrigir", body, fill: red.lighten(88%))
#let nota(body) = box("Nota", body, fill: yellow.lighten(78%))

#align(center)[
  #text(size: 16pt, weight: "bold")[Correção das respostas feitas]

  #v(0.25em)
  #text(size: 10pt)[Reforço Ficha 1 + Ficha 2]
]

#v(0.8em)

#nota[
Corrigi apenas o que aparece preenchido no `main_resolucao.pdf`: exercícios 1 a 4. Os restantes estavam em branco.
]

= 1. $f(x,y)=2x+3y$

Pedido: domínio e imagem.

Solução:

$ D_f=RR^2 $

$ Im(f)=RR $

#bom[
Se a tua intenção era escrever $D=RR^2$, essa parte está certa: a função é polinomial e não tem restrições.
]

#erro[
O esboço não era necessário aqui e ficou enganador. Não há uma região triangular ou limitada para representar. O domínio é o plano todo.

Também faltou responder à imagem: como $2x+3y$ pode dar qualquer número real, $Im(f)=RR$.
]

= 2. $f(x,y)=frac(2x, x^2+y^2+1)$

Pedido: domínio.

Solução:

$ x^2+y^2+1 != 0 $

Mas como:

$ x^2+y^2 >= 0 $

então:

$ x^2+y^2+1 >= 1 $

Logo o denominador nunca anula:

$ D_f=RR^2 $

#bom[
Começaste bem ao olhar para o denominador.
]

#erro[
O erro foi transformar isto numa circunferência/região excluída. A equação $x^2+y^2+1=0$ daria $x^2+y^2=-1$, que não tem soluções reais.

Portanto não se exclui nenhuma circunferência. O domínio é o plano todo.
]

= 3. $f(x,y)=frac(3x^2+y, x^2+y^2)$

Pedido: domínio.

Solução:

$ x^2+y^2 != 0 $

A soma de quadrados só é zero quando os dois são zero:

$ x=0 quad "e" quad y=0 $

Logo:

$ D_f=RR^2 \\ {(0,0)} $

#bom[
Identificaste que a restrição vinha do denominador $x^2+y^2$.
]

#erro[
O erro foi concluir como se houvesse uma curva/circunferência. Aqui não há circunferência: $x^2+y^2=0$ é apenas o ponto $(0,0)$.

O esboço correto é o plano todo com a origem retirada.
]

= 4. $f(x,y)=frac(x^3, x-y)$

Pedido: domínio.

Solução:

$ x-y != 0 $

$ x != y $

Logo:

$ D_f=RR^2 \\ {(x,y) in RR^2: x=y} $

#bom[
A condição $x-y!=0$ e a passagem para $x!=y$ estão certas.
]

#erro[
O que faltou foi representar corretamente: exclui-se a reta $y=x$, não uma circunferência/elipse.

Na notação, evita escrever algo como “$RR^2$ tal que $x!=y$” sem indicar que estás a retirar a reta. Uma forma clara é:

$ D_f={(x,y) in RR^2: x!=y} $
]

= Resumo

#table(
  columns: (auto, auto, 1fr),
  inset: 6pt,
  align: (left, left, left),
  [*Ex.*], [*Estado*], [*Comentário*],
  [1], [Parcial], [Domínio provavelmente certo, mas faltou a imagem e o esboço não fazia sentido.],
  [2], [Parcial], [Boa identificação do denominador, mas conclusão errada: não há restrição real.],
  [3], [Parcial], [Restrição certa, mas conclusão geométrica errada: exclui-se só $(0,0)$.],
  [4], [Quase], [Condição certa; faltou notar que a fronteira excluída é a reta $y=x$.],
)

