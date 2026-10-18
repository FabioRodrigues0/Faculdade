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
#let ref(body) = box("Ficha / resolução", body, fill: blue.lighten(88%))
#let pensar(body) = box("Como pensar ao ler o enunciado", body, fill: yellow.lighten(78%))

#align(center)[
  #text(size: 16pt, weight: "bold")[Correção — Test-fichas]

  #v(0.25em)
  #text(size: 10pt)[Física — Teste 13, versão exercícios das fichas]
]

#v(0.8em)

#pensar[
O problema principal já não é só saber fórmulas: é identificar o modelo certo ao ler o enunciado. Em cada exercício deixo a pista de leitura: que palavras do enunciado te dizem que fórmula usar.
]

= 1. Aceleração dada em função do tempo

#ref[
Ficha 1, exercício 8. A `Resolução_folha1.pdf` existe, mas está em formato digitalizado sem texto extraível; confirmei pela ficha.
]

Dados: $a(t)=1.5t-0.12t^2$, $v(0)=0$, $x(0)=0$.

#pensar[
Quando o enunciado dá $a(t)$ e pede $v(t)$ ou $x(t)$, a palavra-chave é *integrar*. Primeiro $a -> v$, depois $v -> x$. As condições iniciais servem para descobrir as constantes.
]

== a) Velocidade

$ v(t)=integral (1.5t-0.12t^2) dif t $

$ v(t)=0.75t^2-0.04t^3+C $

Como $v(0)=0$, $C=0$:

$ v(t)=0.75t^2-0.04t^3 $

#bom[
Está certo.
]

== b) Velocidade máxima

A velocidade é máxima quando $a(t)=0$:

$ 1.5t-0.12t^2=0 $

$ t(1.5-0.12t)=0 $

$ t=12.5 " s" $

$ v(12.5)=0.75(12.5)^2-0.04(12.5)^3=39.1 " m/s" $

#erro[
O método estava certo: igualar $a(t)$ a zero. O erro foi na resolução da equação: o instante correto é $12.5 " s"$, não $18 " s"$.
]

== c) Posição em $t=20 " s"$

$ x(t)=integral (0.75t^2-0.04t^3) dif t $

$ x(t)=0.25t^3-0.01t^4 $

$ x(20)=0.25(20)^3-0.01(20)^4=400 " m" $

#bom[
Esta alínea está certa.
]

= 2. Projétil com velocidade inicial incógnita

#ref[
Ficha 2, exercício 9. Confirmado em `resolução_ficha2.pdf`.
]

Dados: $x=12 " m"$, $theta=30 degree$, $y_0=3 " m"$, $y=1 " m"$.

#pensar[
Quando o enunciado pede a velocidade mínima para atingir um ponto, normalmente a incógnita é $v_0$. Usa a equação horizontal para isolar $t$ e substitui na vertical. Assim ficas só com $v_0$.
]

== a) Equações

$ x(t)=v_0 cos(30 degree)t $

$ y(t)=3+v_0 sin(30 degree)t-4.9t^2 $

#bom[
As equações estavam bem montadas.
]

== b) Velocidade mínima

Da horizontal:

$ t=frac(12,v_0 cos(30 degree)) $

Na vertical:

$ 1=3+12 tan(30 degree)-frac(4.9(12)^2,v_0^2 cos^2(30 degree)) $

Resolvendo:

$ v_0=10.27 " m/s" $

== c) Tempo

$ t=frac(12,10.27 cos(30 degree))=1.35 " s" $

#erro[
Tinhas a expressão praticamente no sítio certo, mas paraste antes de isolar $v_0$. A tua dúvida escrita é legítima: este exercício está mesmo na Ficha 2, e a resolução da professora usa esta substituição de $t$.
]

= 3. Força dependente do tempo

#ref[
Ficha 3, exercício 5. Confirmado em `Resolução_ficha3.pdf`.
]

Dados: $F(t)=30+10t^2$, $m=5 " kg"$.

#pensar[
Quando o enunciado dá uma força $F(t)$, o primeiro passo é sempre Newton: $a(t)=frac(F(t),m)$. Só depois integras.
]

== a) Aceleração

$ a(t)=frac(30+10t^2,5)=6+2t^2 $

== b) Velocidade

$ v(t)=integral (6+2t^2) dif t=6t+frac(2,3)t^3 $

== c) Posição

$ x(t)=integral (6t+frac(2,3)t^3) dif t $

$ x(t)=3t^2+frac(1,6)t^4 $

#bom[
As alíneas a) e b) estão certas.
]

#erro[
Na posição, o termo $frac(2,3)t^3$ ao integrar dá $frac(1,6)t^4$, não $frac(2,4)t^4$. A conta é: $frac(2,3) dot frac(t^4,4)=frac(t^4,6)$.
]

= 4. Elevador

#ref[
Ficha 4, exercício 11. Confirmado em `Resolução_ficha_4.pdf`.
]

Dados: $P=550 " N"$, $M=850 " kg"$, $m=550/9.8=56.12 " kg"$.

#pensar[
A balança mede a normal $N$. Compara sempre $N$ com o peso real $P$: se $N<P$, aceleração para baixo; se $N>P$, aceleração para cima; se $N=0$, queda livre.
]

== a) Balança indica $450 " N"$

$ P-N=m a $

$ a=frac(550-450,56.12)=1.78 " m/s"^2 $

A aceleração é para baixo.

== b) Tensão no cabo

$ T=M(g-a)=850(9.8-1.78)=6817 " N" $

== c) Balança indica $670 " N"$

$ a=frac(670-550,56.12)=2.14 " m/s"^2 $

A aceleração é para cima.

== d) Balança indica $0 " N"$

É queda livre. O cabo não está a sustentar o elevador:

$ T=0 " N" $

#bom[
O raciocínio do sentido em a), c) e d) está praticamente certo. A alínea c) está certa.
]

#erro[
Na tensão, tem cuidado com os parênteses: é $850(9.8-1.78)$, não $850(9.8)-1.78$.
]

= 5. Atrito estático e cinético

#ref[
Ficha 5, exercício 2. Confirmado em `resolucao_folha5.pdf`.
]

Dados: $P=40 " N"$, $mu_e=0.4$, $mu_c=0.2$.

#pensar[
Este exercício é sobre distinguir atrito estático de cinético. Se o bloco ainda não mexe, o atrito ajusta-se. Depois de mexer, usa-se $mu_c N$.
]

$ F_("at,e,max")=0.4(40)=16 " N" $

$ F_("at,c")=0.2(40)=8 " N" $

Respostas:
- a) Sem força aplicada: $F_("at")=0 " N"$.
- b) Com $6 " N"$: como $6<16$, o atrito é $6 " N"$.
- c) Força mínima para começar: ligeiramente superior a $16 " N"$.
- d) Para velocidade constante depois de mover: $8 " N"$.

#bom[
Este exercício está bem.
]

= 6. Plano inclinado com atrito

#ref[
Ficha 5, exercício 8. Confirmado em `resolucao_folha5.pdf`.
]

Dados: $mu_e=0.35$, $mu_c=0.25$.

#pensar[
Quando o plano é inclinado lentamente, o início do movimento usa atrito estático. Depois de começar a deslizar, usa atrito cinético.
]

== a) Ângulo inicial

$ tan theta=mu_e=0.35 $

$ theta=19.3 degree $

== b) Aceleração

$ a=g(sin theta-mu_c cos theta) $

$ a=9.8(sin(19.3 degree)-0.25cos(19.3 degree))=0.921 " m/s"^2 $

== c) Velocidade após $5 " m"$

$ v=sqrt(2 a d)=sqrt(2(0.921)(5))=3.03 " m/s" $

#erro[
Ficou em branco. É um dos exercícios indicados pela professora, por isso deve ficar no topo da revisão.
]

= 7. Energia no lançamento vertical

#ref[
Ficha 6, exercício 9. Não encontrei resolução PDF da professora para a Ficha 6 em `02_materiais/fis`; corrigi pela conservação de energia.
]

Dados: $P=20 " N"$, janela a $15 " m"$ e velocidade na janela $25 " m/s"$.

#pensar[
Quando o enunciado diz "use trabalho" ou "use energia", não comeces por MRUV. Escreve energia inicial = energia no ponto conhecido.
]

== a) Velocidade inicial

$ frac(1,2)m v_0^2=frac(1,2)m(25)^2+m g(15) $

Corta-se $m$:

$ v_0^2=25^2+2(9.8)(15)=919 $

$ v_0=30.3 " m/s" $

== b) Altura máxima

$ m g h_("max")=frac(1,2)m v_0^2 $

$ h_("max")=frac(v_0^2,2 g)=frac(919,19.6)=46.9 " m" $

== c) Massa

$ m=frac(20,9.8)=2.04 " kg" $

#bom[
A massa da alínea c) está certa.
]

#erro[
Na alínea a), não deves multiplicar por massa se depois ela vai cancelar. A expressão correta é $v_0^2=v^2+2 g h$. Na alínea b), faltou usar a altura máxima desde o solo.
]

= 8. Molas

#ref[
Ficha 6, exercícios 16 e 18. Não encontrei resolução PDF da professora para a Ficha 6; corrigi pelas fórmulas de mola e energia.
]

== a) Constante elástica

$ k=frac(160,0.05)=3200 " N/m" $

== b) Forças

Alongamento $1.5 " cm"=0.015 " m"$:

$ F=3200(0.015)=48 " N" $

Compressão $2 " cm"=0.020 " m"$:

$ F=3200(0.020)=64 " N" $

== c) Trabalho para alongar $1.5 " cm"$

$ W=frac(1,2)k x^2=frac(1,2)(3200)(0.015)^2=0.36 " J" $

== d) Compressão máxima

Converter:

$ 75 " N/cm"=7500 " N/m" $

$ frac(1,2)m v^2=frac(1,2)k x^2 $

$ x=sqrt(frac(6(3)^2,7500))=0.0849 " m"=8.49 " cm" $

#bom[
As alíneas a) e b) estão certas.
]

#erro[
Na c), usaste $2 " cm"$, mas a alínea pedia $1.5 " cm"$. Na d), o método está certo; o erro foi a unidade final: $0.0849 " m"$ são $8.49 " cm"$, não $84.9 " cm"$.
]

= 9. Força a partir da energia potencial

#ref[
Ficha 7, exercício 15. Não encontrei resolução PDF da professora para a Ficha 7; corrigi por $F_x=-dif E_p / dif x$.
]

Dados: $E_p=alpha x^4$, $alpha=1.2 " J/m"^4$.

#pensar[
Quando o enunciado dá energia potencial em função de $x$, a força vem por derivada com sinal menos.
]

== a) Força

$ F_x=-frac(dif E_p,dif x)=-4alpha x^3=-4.8x^3 $

== b) Em $x=-0.8 " m"$

$ F_x=-4.8(-0.8)^3=+2.46 " N" $

Sentido positivo do eixo $x$.

== c) Equilíbrio

$ F_x=0 quad => quad x=0 $

Perto de $x=0$, a força aponta para a origem: se $x>0$, $F<0$; se $x<0$, $F>0$.

#bom[
Este exercício está bem.
]

= Estimativa de nota

#table(
  columns: (1fr, 1fr, 3fr),
  inset: 5pt,
  [Ex.], [Estimativa], [Comentário],
  [1], [1.6 / 2.0], [a) e c) certas; b) com método certo mas equação resolvida mal.],
  [2], [1.5 / 2.5], [Equações certas; faltou isolar $v_0$ e calcular o tempo.],
  [3], [1.6 / 2.0], [a) e b) certas; erro no coeficiente da integração final.],
  [4], [1.8 / 2.0], [Raciocínio quase todo certo; atenção à tensão e parênteses.],
  [5], [2.0 / 2.0], [Certo.],
  [6], [0.0 / 2.0], [Em branco.],
  [7], [0.8 / 2.5], [Massa certa; energia inicial/altura máxima erradas.],
  [8], [2.2 / 3.0], [a) e b) certas; c) com valor errado; d) método certo mas unidade errada.],
  [9], [2.0 / 2.0], [Certo.]
)

#pensar[
Nota provável: cerca de *13.5 a 14 / 20*. A maior subida face ao anterior vem de teres resolvido bem atrito simples, elevador e força por energia potencial. O que ainda está a custar é transformar o enunciado no modelo certo nos exercícios 2, 6 e 7.
]
