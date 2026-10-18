#set page(margin: 1.9cm, numbering: none)
#set text(size: 10pt, lang: "pt")
#set heading(numbering: none)

#align(center)[
  #text(size: 17pt, weight: "bold")[Prova de Física]

  #v(0.2em)
  #text(size: 10pt)[Curso: Engenharia Informática]

  #text(size: 10pt)[Simulação de Teste Final]

  #v(0.3em)
  #text(size: 9pt)[Duração: 75 minutos #h(2em) Prova Teórica #h(2em) Sem consulta]
]

#v(0.8em)

*Aceleração da gravidade:* use $g = 9.8 " m/s"^2$.\
*Arredondamento:* sempre que necessário, apresente pelo menos três algarismos significativos.\
*Nota:* esta simulação segue o estilo do teste modelo de 2023, mas inclui matéria do teste final.

#v(0.9em)

#text(weight: "bold")[1.] Uma partícula move-se em linha reta com a sua posição dada por

$ x(t)=t^3-4t^2+5t+2 $

onde $x$ é dado em metros e $t$ em segundos.

#text(weight: "bold")[a)] Determine a velocidade média no intervalo que vai de $0 " s"$ aos $4 " s"$. *(1,5 valores)*

#text(weight: "bold")[b)] Determine a aceleração média no mesmo intervalo. *(1,5 valores)*

#text(weight: "bold")[c)] Determine a velocidade e a aceleração instantâneas no instante $t=2 " s"$. *(1,0 valores)*

#v(0.8em)

#text(weight: "bold")[2.] Um objeto é lançado do topo de um edifício de $12.0 " m"$ de altura, com velocidade inicial de $18.0 " m/s"$ numa direção que faz um ângulo de $35$° acima da horizontal. Despreze a resistência do ar.

#text(weight: "bold")[a)] Determine as componentes horizontal e vertical da velocidade inicial. *(1,0 valores)*

#text(weight: "bold")[b)] Determine o tempo que o objeto demora até atingir o solo. *(2,0 valores)*

#text(weight: "bold")[c)] Determine o alcance horizontal do objeto. *(1,5 valores)*

#text(weight: "bold")[d)] Determine a altura máxima atingida pelo objeto em relação ao solo. *(1,5 valores)*

#v(0.8em)

#text(weight: "bold")[3.] Uma partícula move-se com movimento circular numa circunferência de raio $3.5 " m"$. Cada volta demora $2.0 " s"$.

#text(weight: "bold")[a)] Determine a velocidade escalar da partícula. *(1,0 valores)*

#text(weight: "bold")[b)] Determine o módulo da aceleração centrípeta. *(1,0 valores)*

#text(weight: "bold")[c)] Qual é a direção e o sentido do vetor aceleração? *(1,0 valores)*

#v(0.8em)

#text(weight: "bold")[4.] Um rapaz de peso $550 " N"$ está sobre uma balança dentro de um elevador. O conjunto elevador + rapaz tem massa total de $850 " kg"$.

#text(weight: "bold")[a)] Durante o movimento, a balança indica $450 " N"$. Determine o módulo e sentido da aceleração do elevador. *(1,5 valores)*

#text(weight: "bold")[b)] Determine a tensão no cabo do elevador nessa situação. *(1,0 valores)*

#text(weight: "bold")[c)] Se a balança indicar $670 " N"$, determine o módulo e sentido da aceleração. *(1,0 valores)*

#text(weight: "bold")[d)] Se a balança indicar $0 " N"$, o rapaz tem razões para se preocupar? Justifique e determine a tensão no cabo. *(1,0 valores)*

#v(0.8em)

#text(weight: "bold")[5.] Um bloco de massa $2.0 " kg"$ parte do repouso do topo de uma rampa sem atrito, a uma altura vertical de $3.0 " m"$ em relação à base. Depois de chegar à base, entra numa superfície horizontal rugosa, onde o coeficiente de atrito cinético é $mu_c=0.20$.

#text(weight: "bold")[a)] Determine a velocidade do bloco quando chega à base da rampa. *(1,5 valores)*

#text(weight: "bold")[b)] Determine a força de atrito que atua no bloco na superfície horizontal. *(1,0 valores)*

#text(weight: "bold")[c)] Determine a distância percorrida pelo bloco na superfície horizontal até parar. *(1,5 valores)*

#text(weight: "bold")[d)] Se, em vez da superfície rugosa, o bloco comprimisse uma mola horizontal de constante elástica $k=600 " N/m"$, determine a compressão máxima da mola. *(1,0 valores)*

#pagebreak()

#align(center)[#text(size: 13pt, weight: "bold")[Formulário]]

#v(0.8em)

== Movimento com aceleração constante

$ x = x_0 + v_0 t + frac(1,2) a t^2 $

$ v = v_0 + a t $

$ v^2 = v_0^2 + 2a Delta x $

#v(0.5em)

== Movimento de projéteis

$ v_(0x)=v_0 cos theta $

$ v_(0y)=v_0 sin theta $

$ x=x_0+v_(0x)t $

$ y=y_0+v_(0y)t-frac(1,2)g t^2 $

$ v_y=v_(0y)-g t $

#v(0.5em)

== Movimento circular

$ v = frac(2 pi R, T) $

$ a_c = frac(v^2, R) $

#v(0.5em)

== Dinâmica

$ sum vec(F)=m vec(a) $

$ P=m g $

$ N-P=m a $

$ T-M g=M a $

$ F_(at,c)=mu_c N $

#v(0.5em)

== Trabalho e energia

$ E_c=frac(1,2)m v^2 $

$ E_p=m g h $

$ E_("mola")=frac(1,2)k x^2 $

$ E_i+W_("outras")=E_f $

$ W_(at)=-F_(at)c dot d $
