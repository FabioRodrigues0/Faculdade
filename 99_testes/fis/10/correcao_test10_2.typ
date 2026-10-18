#set page(margin: 1.8cm, numbering: none)
#set text(size: 10pt, lang: "pt")
#set heading(numbering: none)

#align(center)[#text(size: 15pt, weight: "bold")[Correção — Teste 10-2]]

#v(0.8em)

== Exercício 1

$ x(t)=2t^3-5t^2+4t+1 $

=== a) Velocidade média em $[0,3]$

A velocidade média usa a posição, não a velocidade instantânea:

$ v_m=frac(x(3)-x(0),3-0) $

$ x(3)=2 dot 3^3-5 dot 3^2+4 dot 3+1=54-45+12+1=22 $

$ x(0)=1 $

$ v_m=frac(22-1,3)=frac(21,3)=7 " m/s" $

O teu método aqui foi o do exercício anterior mas aplicado a $v(t)$. Para velocidade média, começa sempre por $x(t)$.

=== b) Aceleração média em $[0,3]$

Primeiro deriva a posição:

$ v(t)=x'(t)=6t^2-10t+4 $

Depois:

$ a_m=frac(v(3)-v(0),3-0) $

$ v(3)=6 dot 3^2-10 dot 3+4=54-30+4=28 $

$ v(0)=4 $

$ a_m=frac(28-4,3)=frac(24,3)=8 " m/s"^2 $

A estrutura estava quase, mas o resultado correto é $8 " m/s"^2$.

=== c) Velocidade e aceleração instantâneas em $t=2$

$ v(t)=6t^2-10t+4 $

$ v(2)=6 dot 2^2-10 dot 2+4=24-20+4=8 " m/s" $

$ a(t)=v'(t)=12t-10 $

$ a(2)=12 dot 2-10=14 " m/s"^2 $

Tinhas a aceleração certa, mas faltou escrever também a velocidade instantânea.

== Exercício 2

=== a)

Correto:

$ v_(0x)=18 cos 35 degree approx 14.7 " m/s" $

$ v_(0y)=18 sin 35 degree approx 10.3 " m/s" $

=== b)

Correto:

$ 0=12+10.3t-4.9t^2 $

$ 4.9t^2-10.3t-12=0 $

A raiz positiva é:

$ t approx 2.94 " s" $

Boa melhoria: já usaste a equação vertical certa.

=== c)

$ x=x_0+v_(0x)t $

$ x=0+14.7 dot 2.94 approx 43.2 " m" $

Correto.

=== d) Altura máxima

Na altura máxima:

$ v_y=0 $

Não é a aceleração que fica zero. A aceleração continua $a_y=-g$.

$ v_y=v_(0y)-g t $

$ 0=10.3-9.8t $

$ t=frac(10.3,9.8) approx 1.05 " s" $

Agora substitui na posição vertical:

$ y=12+10.3(1.05)-4.9(1.05)^2 $

$ y approx 17.4 " m" $

Logo, a altura máxima em relação ao solo é aproximadamente:

$ 17.4 " m" $

== Exercício 3

=== a)

$ v=frac(2 pi R,T)=frac(2 pi dot 3.5,2.0) approx 11.0 " m/s" $

Correto.

=== b)

$ a_c=frac(v^2,R)=frac(11.0^2,3.5) approx 34.6 " m/s"^2 $

Correto.

=== c)

A aceleração centrípeta tem:

- direção radial;
- sentido para o centro da circunferência.

Não é “sentido contrário ao relógio”. Isso descreve o sentido do movimento, não o sentido da aceleração.

== Como começar o Exercício 5

O exercício 5 é energia + atrito + mola.

=== 5a)

Rampa sem atrito. Usa energia:

$ E_i=E_f $

No topo:

$ E_i=m g h $

Na base:

$ E_f=frac(1,2)m v^2 $

Portanto começas por:

$ m g h = frac(1,2)m v^2 $

Daqui tiras $v$.

=== 5b)

Na zona horizontal rugosa:

$ N=m g $

$ F_(at)=mu_c N $

Logo:

$ F_(at)=mu_c m g $

=== 5c)

O atrito para o bloco. Podes usar energia:

$ W_(at)=Delta E_c $

Como o bloco acaba parado:

$ F_(at) d = frac(1,2)m v^2 $

Daqui tiras $d$.

=== 5d)

Se houver mola em vez de atrito, a energia cinética na base passa para energia da mola:

$ frac(1,2)m v^2 = frac(1,2)k x^2 $

Daqui tiras a compressão $x$.

Não há exercício 6 neste teste 10. Se estavas a falar do exercício extra antigo de roldanas, o arranque é sempre:

$ a=frac(m_2-m_1,m_1+m_2)g $
