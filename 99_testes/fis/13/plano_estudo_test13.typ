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

#let foco(body) = box("Foco", body, fill: yellow.lighten(78%))
#let regra(body) = box("Regra rápida", body, fill: blue.lighten(88%))
#let perigo(body) = box("Erro a evitar", body, fill: red.lighten(88%))

#align(center)[
  #text(size: 16pt, weight: "bold")[Plano de Estudo — Depois do Test-fichas]

  #v(0.25em)
  #text(size: 10pt)[Física — preparação final]
]

#v(0.8em)

#foco[
Depois do `Test-fichas`, a prioridade já não é rever tudo. Estás melhor em atrito simples, elevador e força a partir de energia potencial. Agora o estudo deve atacar: interpretar o enunciado, projétil com incógnita, plano inclinado com atrito, energia/trabalho e molas com unidades.
]

= 1. Ler o enunciado e escolher o modelo

Antes de calcular, escreve uma linha com o tipo de exercício:

#table(
  columns: (2fr, 3fr),
  inset: 5pt,
  [Se o enunciado diz...], [Então começo por...],
  [$a(t)$], [Integrar: $a -> v -> x$.],
  [$F(t)$], [Newton primeiro: $a(t)=frac(F(t),m)$, depois integrar.],
  [$E_p(x)$], [Derivar com sinal menos: $F_x=-frac(dif E_p,dif x)$.],
  [velocidade mínima num salto], [Projétil com $v_0$ incógnito: isolar $t$ pela equação horizontal.],
  [plano inclinado lentamente], [Atrito estático até começar; cinético depois.],
  [mola / compressão máxima], [Energia da mola: $frac(1,2)k x^2$.],
  [balança no elevador], [A balança mede $N$, comparar com $P$.],
)

#regra[
Treina isto antes de cada exercício: "Que tipo de problema é este?" Só depois escolhes fórmula.
]

= 2. Projétil com velocidade inicial incógnita

Rever:
- Ficha 2, exercício 9.
- Teste 13 `main`, exercício 2.
- Teste 13 `main2`, exercício 2.

#regra[
Quando a incógnita é $v_0$:

$ x=v_0 cos theta t $

$ t=frac(x, v_0 cos theta) $

Substitui este $t$ em:

$ y=y_0+v_0 sin theta t-4.9t^2 $

Assim ficas com uma equação só em $v_0$.
]

#perigo[
Não pares na expressão. O objetivo é isolar $v_0$. Se não der logo, transforma por passos: mete $t=frac(x,v_0 cos theta)$ e junta os termos até ficar algo do tipo $v_0^2 = ...$.
]

Treino:
- Refazer `main` ex. 2 até chegar a $v_0=10.27 " m/s"$.
- Fazer `main2` ex. 2 sem ver a correção.

= 3. Plano inclinado com atrito

Rever:
- Ficha 5, exercício 8.

#regra[
Plano inclinado lentamente:

Início do movimento:

$ tan theta = mu_e $

Depois de começar a deslizar:

$ a=g(sin theta-mu_c cos theta) $

Depois, se pedir velocidade:

$ v=sqrt(2 a d) $
]

#perigo[
Não uses $mu_c$ para descobrir o ângulo em que começa a deslizar. O início usa atrito estático: $mu_e$.
]

Treino:
- Fazer Ficha 5 ex. 8 uma vez com a correção.
- Repetir sem olhar.

= 4. Energia sem confundir o fator 2

Rever:
- Ficha 6, exercício 9.
- Teste 13 `main`, exercício 7.

#regra[
Energia no lançamento vertical:

$ frac(1,2)m v_0^2 = frac(1,2)m v^2 + m g h $

Multiplicando por 2 e cortando $m$:

$ v_0^2 = v^2 + 2 g h $

O $2$ vem do $frac(1,2)$ da energia cinética. Não é a massa.
]

#perigo[
Não metas a massa se ela vai cancelar. A massa só é necessária quando pedem explicitamente massa ou trabalho/energia em joules.
]

Treino:
- Refazer Teste 13 ex. 7.
- Explicar em voz alta de onde vem o $2$ em $2 g h$.

= 5. Molas e unidades

Rever:
- Ficha 6, exercícios 16 e 18.
- Teste 13 `main`, exercício 8.

#regra[
Força da mola:

$ F=k x $

Energia da mola:

$ E_("mola")=frac(1,2)k x^2 $

Compressão máxima:

$ frac(1,2)m v^2=frac(1,2)k x^2 $
]

#perigo[
Converter sempre:

$ 5 " cm"=0.05 " m" $

$ 75 " N/cm"=7500 " N/m" $

$ 0.0849 " m"=8.49 " cm" $
]

Treino:
- Refazer Teste 13 ex. 8 completo.
- Fazer uma linha só de conversões antes de calcular.

= 6. Derivar e integrar

Rever:
- Ficha 1, exercício 8.
- Ficha 3, exercício 5.
- Ficha 7, exercício 15.

#regra[
Integração:

$ integral t^2 dif t = frac(t^3,3) $

$ integral t^3 dif t = frac(t^4,4) $

Derivada da energia potencial:

$ F_x=-frac(dif E_p,dif x) $
]

#perigo[
No Test-fichas, o erro foi pequeno mas importante: $frac(2,3)t^3$ integrado dá $frac(1,6)t^4$, não $frac(1,2)t^4$.
]

Treino:
- Refazer Teste 13 ex. 1.
- Refazer Teste 13 ex. 3.
- Refazer Teste 13 ex. 9.

= 7. Elevador — manutenção

Rever:
- Ficha 4, exercício 11.

#regra[
A balança mede $N$.

Se $N<P$: aceleração para baixo.

Se $N>P$: aceleração para cima.

Se $N=0$: queda livre e $T=0$.

Para tensão no cabo:

$ T=M(g+a) $ se acelera para cima.

$ T=M(g-a) $ se acelera para baixo.
]

#perigo[
Na conta da tensão, os parênteses importam: $850(9.8-1.78)$, não $850(9.8)-1.78$.
]

Treino:
- Só rever, não gastar muito tempo. Já estás bastante melhor aqui.

= Sequência de estudo recomendada

#table(
  columns: (1.2fr, 2fr, 3fr),
  inset: 5pt,
  [Tempo], [Tema], [Tarefa],
  [25 min], [Projétil incógnito], [Ficha 2 ex. 9 + Teste 13 ex. 2.],
  [25 min], [Plano inclinado], [Ficha 5 ex. 8 completo.],
  [20 min], [Energia], [Teste 13 ex. 7 e origem do $2 g h$.],
  [25 min], [Molas], [Ficha 6 ex. 16/18 + Teste 13 ex. 8.],
  [20 min], [Integrar/derivar], [Teste 13 ex. 1, 3 e 9.],
  [10 min], [Elevador], [Só rever a regra $N$ vs $P$.],
)

= Antes do Teste 14

Só avança para o Teste 14 depois de conseguires fazer sem olhar:
- Teste 13 `main` ex. 2.
- Teste 13 `main` ex. 6.
- Teste 13 `main` ex. 7.
- Teste 13 `main` ex. 8.

Se estes quatro saírem, o Teste 14 já serve para simular tempo e resistência. Se ainda não saírem, o Teste 14 vai medir o mesmo erro outra vez.
