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
#let ref(body) = box("Ficha para rever", body, fill: blue.lighten(88%))
#let nota(body) = box("Nota", body, fill: yellow.lighten(78%))

#align(center)[
  #text(size: 16pt, weight: "bold")[Correção — Teste 13]

  #v(0.25em)
  #text(size: 10pt)[Física — simulação final, versão `main2`]
]

#v(0.8em)

#nota[
A tua resolução usa os valores do `main2.pdf`, por isso a correção abaixo é feita contra essa versão. No fim fica uma estimativa de nota e um plano de estudo separado.
]

= 1. Integração da aceleração

#ref[Origem: Ficha 1, exercício 8.]

Dados: $a(t)=2.0t-0.10t^2$, $v(0)=2.0 " m/s"$, $x(0)=1.0 " m"$.

== a) Velocidade

$ v(t)=integral (2.0t-0.10t^2) dif t $

$ v(t)=t^2-frac(0.10,3)t^3+C $

Como $v(0)=2.0$, fica:

$ v(t)=t^2-0.0333t^3+2.0 $

#erro[
Integraste o primeiro termo bem, mas o termo $-0.10t^2$ não dá $-0.05t^2$. Ao integrar, o expoente aumenta: $integral t^2 dif t = t^3/3$.
]

== b) Velocidade máxima

A velocidade é máxima quando $a(t)=0$:

$ 2.0t-0.10t^2=0 $

$ t(2.0-0.10t)=0 $

$ t=20 " s" $

$ v(20)=20^2-0.0333(20)^3+2.0=135.3 " m/s" $

== c) Posição em $t=10 " s"$

$ x(t)=integral (t^2-0.0333t^3+2.0) dif t $

$ x(t)=frac(t^3,3)-frac(t^4,120)+2.0t+C $

Como $x(0)=1.0$, $C=1.0$:

$ x(10)=frac(10^3,3)-frac(10^4,120)+20+1=271 " m" $

#bom[
Percebeste que era um exercício de integração e tentaste usar as condições iniciais.
]

= 2. Projétil com velocidade inicial incógnita

#ref[Origem: Ficha 2, exercício 9.]

Dados: vala de $9.0 " m"$, rampa a $25 degree$, saída a $2.5 " m"$ e aterragem a $0.5 " m"$.

== a) Equações

$ x(t)=v_0 cos(25 degree)t $

$ y(t)=2.5+v_0 sin(25 degree)t-4.9t^2 $

== b) Velocidade mínima

No ponto de aterragem: $x=9.0$ e $y=0.5$.

Da equação horizontal:

$ t=frac(9.0, v_0 cos(25 degree)) $

Substituindo em $y(t)$:

$ 0.5=2.5+9.0 tan(25 degree)-frac(4.9(9.0)^2, v_0^2 cos^2(25 degree)) $

Logo:

$ v_0=8.83 " m/s" $

== c) Tempo de voo

$ t=frac(9.0, 8.83 cos(25 degree))=1.13 " s" $

#erro[
Ficou praticamente só o desenho. O ponto-chave é trocar $t$ por $x/(v_0 cos theta)$ para ficares com uma equação só em $v_0$.
]

= 3. Força dependente do tempo

#ref[Origem: Ficha 3, exercício 5.]

Dados: $F(t)=20+6t^2$, $m=4.0 " kg"$, repouso na origem.

== a) Aceleração

$ a(t)=frac(F(t),m)=frac(20+6t^2,4)=5+1.5t^2 $

#bom[
Esta alínea está certa.
]

== b) Velocidade

$ v(t)=integral (5+1.5t^2) dif t=5t+0.5t^3+C $

Como parte do repouso, $C=0$:

$ v(t)=5t+0.5t^3 $

#bom[
A forma está praticamente certa. Faltava só fechar a constante com $v(0)=0$.
]

== c) Posição

$ x(t)=integral (5t+0.5t^3) dif t=frac(5t^2,2)+frac(t^4,8)+C $

Como $x(0)=0$, fica:

$ x(t)=2.5t^2+0.125t^4 $

#erro[
A dúvida que escreveste sobre o $C$ é importante: se $v(t)$ tivesse uma constante $C_v$, ao integrar apareceria $C_v t + C_x$. Mas aqui $v(0)=0$, por isso $C_v=0$ e sobra só a constante da posição, que também é zero.
]

= 4. Elevador

#ref[Origem: Ficha 4, exercício 11.]

Dados: pessoa com $P=700 " N"$ e massa total $M=920 " kg"$.

Massa da pessoa:

$ m=frac(700,9.8)=71.43 " kg" $

== a) Balança indica $620 " N"$

$ N-P=m a $

$ 620-700=71.43a $

$ a=-1.12 " m/s"^2 $

Logo a aceleração é para baixo.

#erro[
Calculaste o módulo, mas interpretaste mal o sentido. Se a balança indica menos do que o peso real, a aceleração é para baixo.
]

== b) Tensão

$ T-M g=M a $

$ T=M(g+a)=920(9.8-1.12)=7986 " N" $

#erro[
Usaste uma massa/expressão trocada. A massa total do conjunto é $920 " kg"$ e, como a aceleração é para baixo, entra $g-1.12$.
]

== c) Balança indica $800 " N"$

$ 800-700=71.43a $

$ a=1.40 " m/s"^2 $

Logo a aceleração é para cima.

#erro[
Aqui o sentido ficou invertido. Se a balança indica mais do que o peso real, a aceleração é para cima.
]

== d) Balança indica $0 " N"$

É queda livre: $a=-g$ e a tensão no cabo é $T=0$.

= 5. Atrito estático e cinético

#ref[Origem: Ficha 5, exercício 2.]

Dados: $P=60 " N"$, $mu_e=0.30$, $mu_c=0.18$.

== a) Sem força aplicada

$ F_("at")=0 " N" $

#bom[
Esta ideia está certa: sem tendência de movimento, não há atrito a compensar.
]

== b) Força aplicada de $10 " N"$

Máximo atrito estático:

$ F_("at,e,max")=mu_e N=0.30(60)=18 " N" $

Como $10<18$, o bloco não se move e o atrito vale:

$ F_("at")=10 " N" $

== c) Força mínima para começar a mover

$ F_("min")=18 " N" $

== d) Força para manter velocidade constante

Depois de em movimento:

$ F_("at,c")=mu_c N=0.18(60)=10.8 " N" $

Logo a força aplicada deve ser $10.8 " N"$.

#erro[
Não precisavas calcular massa para as alíneas b), c) e d). O peso já te dá diretamente a normal: numa superfície horizontal, $N=P$.
]

= 6. Plano inclinado e atrito

#ref[Origem: Ficha 5, exercício 8.]

Dados: $mu_e=0.42$, $mu_c=0.28$.

== a) Ângulo de início de deslizamento

No limite:

$ m g sin theta = mu_e m g cos theta $

$ tan theta = mu_e=0.42 $

$ theta=22.8 degree $

== b) Aceleração

Depois de deslizar, usa-se $mu_c$:

$ a=g(sin theta - mu_c cos theta) $

$ a=9.8(sin(22.8 degree)-0.28 cos(22.8 degree))=1.27 " m/s"^2 $

== c) Velocidade após $4.0 " m"$

$ v^2=2a Delta x $

$ v=sqrt(2(1.27)(4.0))=3.19 " m/s" $

#erro[
Ficou em branco. Este exercício é muito provável: no início usa-se atrito estático; depois de começar a deslizar usa-se atrito cinético.
]

= 7. Energia no lançamento vertical

#ref[Origem: Ficha 6, exercício 9.]

Dados: $P=30 " N"$, janela a $12 " m"$ e $v=18 " m/s"$ nesse ponto.

== a) Velocidade inicial

Conservação de energia:

$ frac(1,2)m v_0^2 = frac(1,2)m(18)^2 + m g(12) $

Cortando $m$:

$ v_0^2=18^2+2(9.8)(12)=559.2 $

$ v_0=23.6 " m/s" $

== b) Altura máxima

$ frac(1,2)m v_0^2=m g h_("max") $

$ h_("max")=frac(v_0^2,2 g)=frac(559.2,19.6)=28.5 " m" $

== c) Massa

$ m=frac(P,g)=frac(30,9.8)=3.06 " kg" $

#erro[
Na tua massa usaste $60 " N"$, mas neste enunciado o peso é $30 " N"$. As alíneas a) e b) ficaram em branco.
]

= 8. Molas

#ref[Origem: Ficha 6, exercícios 16 e 18.]

Dados iniciais: $F=120 " N"$ e alongamento $x=4.0 " cm"=0.040 " m"$.

== a) Constante da mola

$ k=frac(F,x)=frac(120,0.040)=3000 " N/m" $

== b) Forças para alongar e comprimir

Alongar $2.0 " cm"$:

$ F=k x=3000(0.020)=60 " N" $

Comprimir $1.0 " cm"$:

$ F=3000(0.010)=30 " N" $

== c) Trabalho para alongar $2.0 " cm"$

$ W=frac(1,2)k x^2=frac(1,2)(3000)(0.020)^2=0.600 " J" $

== d) Compressão máxima

Dados: $m=4.0 " kg"$, $v=5.0 " m/s"$, $k=6000 " N/m"$.

$ frac(1,2)m v^2=frac(1,2)k x^2 $

$ x=sqrt(frac(m v^2,k))=sqrt(frac(4(25),6000))=0.129 " m" $

#erro[
Ficou em branco. Este é obrigatório no estudo porque a professora avisou que haverá molas.
]

= 9. Força a partir da energia potencial

#ref[Origem: Ficha 7, exercício 15.]

Dados: $E_p=beta x^4$, com $beta=0.80 " J/m"^4$.

== a) Força

$ F_x=-frac(dif E_p,dif x) $

$ F_x=-4 beta x^3 $

$ F_x=-3.2x^3 $

== b) Em $x=-1.0 " m"$

$ F_x=-3.2(-1)^3=+3.2 " N" $

Intensidade: $3.2 " N"$. Sentido: positivo do eixo $x$.

== c) Equilíbrio

$ F_x=0 quad => quad x=0 $

Perto de $x=0$, a força aponta para a origem: se $x>0$, $F<0$; se $x<0$, $F>0$.

#erro[
Ficou em branco. Regra: quando te dão energia potencial, a força vem por derivada com sinal menos.
]

= Estimativa de nota

#table(
  columns: (1fr, 1fr, 3fr),
  inset: 5pt,
  [Ex.], [Estimativa], [Comentário],
  [1], [0.4 / 2.0], [Método certo, mas integração do termo $t^2$ errada e sem resultados finais.],
  [2], [0.1 / 2.5], [Só há desenho; faltam equações e inversão para $v_0$.],
  [3], [1.6 / 2.0], [Melhor exercício: força para aceleração e integração quase certas.],
  [4], [0.7 / 2.0], [Módulos parcialmente certos, sentidos do elevador trocados.],
  [5], [0.5 / 2.0], [a) certa; confusão entre peso, massa, normal e atrito.],
  [6], [0.0 / 2.0], [Em branco.],
  [7], [0.2 / 2.5], [Só tentativa da massa, mas com peso errado.],
  [8], [0.0 / 3.0], [Em branco.],
  [9], [0.0 / 2.0], [Em branco.]
)

#nota[
Nota provável: cerca de *3.5 / 20*. Com correção generosa poderia aproximar-se de *4 / 20*, mas ainda há muitos valores perdidos por exercícios em branco.
]
