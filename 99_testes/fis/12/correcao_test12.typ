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
#let nota(body) = box("Nota para o teste", body, fill: yellow.lighten(78%))

#align(center)[
  #text(size: 16pt, weight: "bold")[Correção — Teste 12]

  #v(0.25em)
  #text(size: 10pt)[Física — simulação de teste final]
]

#v(0.8em)

#nota[
Corrigi o que aparece feito no `Test-12.pdf`. Há exercícios em branco, mas deixo a solução esperada e o arranque de cada um para poderes rever rapidamente. O mais importante nesta correção: em projéteis, o tempo vem da equação vertical; em elevadores, a balança mede a normal $N$, não a massa; em forças variáveis, primeiro passas de força para aceleração ou para trabalho.
]

= 1. Força dependente do tempo

Dados: $m=2.0 " kg"$, $F(t)=8+4t$, repouso na origem.

== a) Aceleração

$ a(t)=frac(F(t),m)=frac(8+4t,2)=4+2t $

== b) Velocidade em $t=3.0 " s"$

Como parte do repouso:

$ v(t)=integral (4+2t) dif t = 4t+t^2 $

$ v(3)=4(3)+3^2=12+9=21 " m/s" $

== c) Posição em $t=3.0 " s"$

$ x(t)=integral (4t+t^2) dif t = 2t^2+frac(t^3,3) $

$ x(3)=2(3)^2+frac(3^3,3)=18+9=27 " m" $

#bom[
Percebeste que o exercício era sobre obter $v(3)$ e $x(3)$ a partir da expressão dada.
]

#erro[
Faltou o passo essencial: $F=m a$. A força não é diretamente a velocidade. Primeiro calculas $a(t)$, depois integras uma vez para $v(t)$ e outra vez para $x(t)$.
]

= 2. Travagem com aceleração constante

Dados: $v_0=22.0 " m/s"$, $v=0$, $Delta x=48.0 " m"$.

== a) Aceleração

$ v^2=v_0^2+2a Delta x $

$ 0^2=22^2+2a(48) $

$ a=frac(-22^2,96)=-5.04 " m/s"^2 $

== b) Tempo de travagem

$ v=v_0+a t $

$ 0=22-5.04t $

$ t=frac(22,5.04)=4.36 " s" $

#erro[
Ficou em branco. Este é dos exercícios mais diretos: quando tens velocidade inicial, velocidade final e distância, usa logo $v^2=v_0^2+2a Delta x$.
]

= 3. Projétil

Dados: $y_0=10.0 " m"$, $v_0=20.0 " m/s"$, $theta=35 degree$.

== a) Componentes da velocidade inicial

$ v_(0x)=v_0 cos theta =20 cos(35 degree)=16.38 " m/s" $

$ v_(0y)=v_0 sin theta =20 sin(35 degree)=11.47 " m/s" $

#bom[
Esta alínea está bem. As componentes foram calculadas corretamente.
]

== b) Tempo até ao solo

Usa-se a equação vertical e mete-se $y=0$:

$ 0=10+11.47t-4.9t^2 $

Passando para a forma normal:

$ 4.9t^2-11.47t-10=0 $

$ t=frac(11.47 plus.minus sqrt((-11.47)^2-4(4.9)(-10)),2(4.9)) $

$ t=frac(11.47 plus.minus sqrt(327.6),9.8) $

Raiz física:

$ t=frac(11.47+18.10,9.8)=3.02 " s" $

#erro[
A equação vertical estava bem montada, mas a fórmula resolvente foi aplicada com sinais e denominador errados. O denominador é $2a=2(4.9)=9.8$, não $20$. Além disso, a raiz física é a positiva.
]

== c) Alcance horizontal

$ x=v_(0x)t=16.38(3.02)=49.5 " m" $

#erro[
O valor $5.40 " m"$ ficou baixo porque usaste o tempo errado. O método estava certo: depois de saber o tempo, multiplicas por $v_(0x)$.
]

== d) Altura máxima

Na altura máxima, $v_y=0$:

$ v_y^2=v_(0y)^2-2g Delta y $

$ 0=11.47^2-2(9.8) Delta y $

$ Delta y=frac(11.47^2,19.6)=6.71 " m" $

Como a bola já parte a $10.0 " m"$ do solo:

$ h_("max")=10.0+6.71=16.7 " m" $

#erro[
Ficou em branco. Regra rápida: para altura máxima, não metes $a=0$; metes $v_y=0$.
]

= 4. Movimento circular uniforme

Dados: $R=18.0 " m"$, $T=36.0 " s"$.

== a) Velocidade escalar

$ v=frac(2 pi R,T)=frac(2 pi (18),36)=3.14 " m/s" $

== b) Aceleração centrípeta

$ a_c=frac(v^2,R)=frac(3.14^2,18)=0.548 " m/s"^2 $

== c) Direção e sentido da aceleração

A aceleração é radial e aponta sempre para o centro. No ponto mais alto, aponta para baixo.

#bom[
As contas de $v$ e $a_c$ estão certas.
]

#erro[
Faltou a interpretação da alínea c). Em movimento circular uniforme, a aceleração não aponta no sentido do movimento; aponta para o centro.
]

= 5. Elevador e balança

Dados: peso da pessoa $P=650 " N"$, massa total $M=900 " kg"$.

Massa da pessoa:

$ m=frac(P,g)=frac(650,9.8)=66.33 " kg" $

== a) Balança indica $N=520 " N"$

Equação para a pessoa, tomando cima como positivo:

$ N-P=m a $

$ 520-650=66.33a $

$ a=-1.96 " m/s"^2 $

Logo o elevador acelera para baixo.

#bom[
Esta alínea está essencialmente certa. Converteste bem o peso em massa e percebeste que $520<650$, logo a aceleração é para baixo.
]

== b) Tensão no cabo

Para o conjunto elevador + pessoa:

$ T-M g=M a $

$ T=M(g+a)=900(9.8-1.96)=7056 " N" $

#bom[
O valor que obtiveste, cerca de $7056 " N"$, está certo.
]

== c) Balança indica $0 " N"$

Se $N=0$, a pessoa está em queda livre:

$ 0-P=m a quad => quad a=-g $

Para o conjunto:

$ T=M(g+a)=M(g-g)=0 " N" $

#erro[
Aqui disseste queda livre, que está certo, mas calculaste a tensão como se a aceleração fosse para cima. Em queda livre, o cabo não exerce força útil: $T=0$.
]

= 6. Roldana ideal

Dados: $m_1=3.0 " kg"$, $m_2=5.0 " kg"$.

Como $m_2>m_1$, $m_2$ desce e $m_1$ sobe.

== a) Aceleração

$ a=frac(m_2-m_1,m_1+m_2) g $

$ a=frac(5-3,5+3)(9.8)=2.45 " m/s"^2 $

== b) Tensão

Para $m_1$, que sobe:

$ T-m_1g=m_1a $

$ T=m_1(g+a)=3(9.8+2.45)=36.8 " N" $

#erro[
Ficou em branco. Este exercício é quase sempre a mesma estrutura: escolhe o sentido do movimento, escreve uma equação para cada massa, ou usa a fórmula rápida da máquina de Atwood.
]

= 7. Plano inclinado com atrito

Dados: $m=4.0 " kg"$, $theta=30 degree$, $mu_c=0.20$.

== a) Reacção normal

$ N=m g cos theta=4(9.8)cos(30 degree)=33.9 " N" $

== b) Atrito

$ F_("at")=mu_c N=0.20(33.9)=6.79 " N" $

O atrito aponta para cima do plano, porque o bloco desliza para baixo.

== c) Aceleração

Tomando o sentido de descida como positivo:

$ m g sin theta - F_("at")=m a $

$ 4(9.8)sin(30 degree)-6.79=4 a $

$ a=3.20 " m/s"^2 $

#erro[
Ficou em branco. Para planos inclinados, começa sempre por separar o peso: $m g sin theta$ ao longo do plano e $m g cos theta$ perpendicular ao plano.
]

= 8. Atrito e trabalho-energia

Dados: $m=6.0 " kg"$, $v_0=9.0 " m/s"$, $mu_c=0.25$.

== a) Força de atrito

$ F_("at")=mu_c m g=0.25(6)(9.8)=14.7 " N" $

== b) Distância até parar

Energia cinética inicial:

$ E_c=frac(1,2)m v_0^2=frac(1,2)(6)(9^2)=243 " J" $

O trabalho do atrito remove essa energia:

$ F_("at") d=243 $

$ d=frac(243,14.7)=16.5 " m" $

#erro[
Ficou em branco. A ideia é simples: a energia cinética inicial é gasta pelo trabalho negativo do atrito.
]

= 9. Energia mecânica e mola

Dados: $m=2.5 " kg"$, $h=3.2 " m"$, $k=500 " N/m"$.

== a) Velocidade antes da mola

Sem atrito:

$ m g h=frac(1,2)m v^2 $

$ v=sqrt(2 g h)=sqrt(2(9.8)(3.2))=7.92 " m/s" $

== b) Compressão máxima

Na compressão máxima, a energia está toda na mola:

$ m g h=frac(1,2)k x^2 $

$ x=sqrt(frac(2 m g h,k))=sqrt(frac(2(2.5)(9.8)(3.2),500))=0.560 " m" $

== c) Com atrito

Com atrito, parte da energia mecânica é dissipada em calor. Chega menos energia à mola, por isso a compressão máxima seria menor.

#erro[
Ficou em branco. Este é o padrão mais rentável para molas: altura vira energia cinética, e depois energia cinética vira energia elástica.
]

= 10. Trabalho de força variável

Dados: $F(x)=12-3x$, $m=3.0 " kg"$.

== a) Trabalho entre $0$ e $2.0 " m"$

$ W=integral_0^2 (12-3x) dif x $

$ W=lr(12x-frac(3x^2,2))|_0^2 $

$ W=24-6=18 " J" $

== b) Velocidade em $x=2.0 " m"$

Pelo teorema trabalho-energia:

$ W=Delta E_c $

$ 18=frac(1,2)(3)v^2 $

$ v=sqrt(12)=3.46 " m/s" $

== c) Força nula

$ 12-3x=0 quad => quad x=4.0 " m" $

#erro[
Ficou em branco. Quando a força depende da posição, calcula-se trabalho com integral em $x$. Quando depende do tempo, usa-se $F=m a$ e integra-se em $t$.
]

= Balanço final

#table(
  columns: (1fr, 1.2fr, 3fr),
  inset: 5pt,
  align: left,
  [Exercício], [Estado], [Comentário],
  [1], [Parcial fraco], [Identificaste $v$ e $x$, mas faltou converter força em aceleração e integrar.],
  [2], [Em branco], [MRUV direto: usa $v^2=v_0^2+2a Delta x$.],
  [3], [Parcial], [Componentes certas; erro principal foi resolver a quadrática.],
  [4], [Quase certo], [Cálculos certos; faltou dizer que a aceleração aponta para o centro.],
  [5], [Bom com erro no c)], [a) e b) bem; em queda livre a tensão é zero.],
  [6], [Em branco], [Rever máquina de Atwood.],
  [7], [Em branco], [Rever decomposição do peso no plano inclinado.],
  [8], [Em branco], [Rever trabalho do atrito.],
  [9], [Em branco], [Rever energia com mola.],
  [10], [Em branco], [Rever trabalho de força variável por integral.]
)

#nota[
Estimativa aproximada: ficaria perto de 5 a 6 valores em 20, dependendo da tolerância. O que mais sobe a nota rapidamente é: terminar projéteis sem erro na equação do 2.º grau, dominar elevador/queda livre, e saber os três modelos de energia: atrito, altura e mola.
]
