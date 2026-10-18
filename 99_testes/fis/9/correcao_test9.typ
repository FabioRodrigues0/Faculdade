#set page(margin: 1.8cm, numbering: none)
#set text(size: 10pt, lang: "pt")
#set heading(numbering: none)

#align(center)[#text(size: 15pt, weight: "bold")[Correção — Teste 9]]

#v(0.8em)

== Exercício 1

$ x(t)=t^3-4t^2+5t+2 $

=== a) Velocidade média em $[0,4]$

$ x(4)=4^3-4 dot 4^2+5 dot 4+2=64-64+20+2=22 $

$ x(0)=2 $

$ v_m=frac(x(4)-x(0),4-0)=frac(22-2,4)=frac(20,4)=5 " m/s" $

O teu resultado deu $6 " m/s"$ porque somaste mais $2$ no numerador depois de já teres calculado $x(0)=2$. O correto é subtrair $x(0)$:

$ x(4)-x(0)=22-2=20 $

=== b) Aceleração média em $[0,4]$

Primeiro derivar:

$ v(t)=x'(t)=3t^2-8t+5 $

Depois:

$ v(4)=3 dot 4^2-8 dot 4+5=48-32+5=21 " m/s" $

$ v(0)=5 " m/s" $

$ a_m=frac(v(4)-v(0),4-0)=frac(21-5,4)=frac(16,4)=4 " m/s"^2 $

Aqui tinhas a estrutura certa, mas fizeste $+5$ em vez de subtrair $v(0)=5$.

=== c) Velocidade e aceleração instantâneas em $t=2$

$ v(t)=3t^2-8t+5 $

$ v(2)=3 dot 2^2-8 dot 2+5=12-16+5=1 " m/s" $

Aceleração:

$ a(t)=v'(t)=6t-8 $

$ a(2)=6 dot 2-8=4 " m/s"^2 $

Isto está certo.

== Avaliação rápida

#table(
  columns: (1fr, 2fr, 2fr),
  inset: 5pt,
  [Alínea], [Estado], [Nota],
  [1a], [Ideia certa, resultado errado], [era $5 " m/s"$, não $6 " m/s"$],
  [1b], [Método certo, conta errada], [era $4 " m/s"^2$, não $6.5 " m/s"^2$],
  [1c], [Certo], [$v(2)=1 " m/s"$ e $a(2)=4 " m/s"^2$],
)

== Regra para não falhar isto

Velocidade média:

$ v_m=frac(x(t_2)-x(t_1),t_2-t_1) $

Aceleração média:

$ a_m=frac(v(t_2)-v(t_1),t_2-t_1) $

Instantânea:

$ v(t)=x'(t) $

$ a(t)=v'(t) $
