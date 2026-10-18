#set page(margin: 1.8cm, numbering: "1")
#set text(size: 10pt, lang: "pt")
#set heading(numbering: "1.1.")

// Tornar as entradas do índice clicáveis no PDF.
#show outline.entry: it => link(it.element.location(), it)

// Dar ar aos cálculos em bloco, sobretudo com frações, índices e potências.
#show math.equation: it => if it.block {
  block(above: 0.65em, below: 0.65em, it)
} else {
  it
}

// Markers para âmbito de testes
#let t1(body) = box(
  fill: blue.lighten(75%),
  inset: (x: 4pt, y: 1pt),
  radius: 2pt,
  text(size: 8pt, weight: "bold", fill: blue.darken(30%), [Teste 1 #body]),
)
#let final-tag(body) = box(
  fill: purple.lighten(75%),
  inset: (x: 4pt, y: 1pt),
  radius: 2pt,
  text(size: 8pt, weight: "bold", fill: purple.darken(30%), [Teste Final #body]),
)
#let scope(body) = block(above: 0pt, below: 0.55em, body)

#let regra(body) = block(
  fill: blue.lighten(85%),
  inset: 8pt,
  radius: 4pt,
  width: 100%,
  [*Regra:* #body],
)
#let nota(body) = block(
  fill: yellow.lighten(70%),
  inset: 8pt,
  radius: 4pt,
  width: 100%,
  [*Nota:* #body],
)
#let teo(body) = block(
  fill: green.lighten(85%),
  inset: 8pt,
  radius: 4pt,
  width: 100%,
  [*Teorema:* #body],
)
#let ex(body) = block(
  fill: gray.lighten(80%),
  inset: 8pt,
  radius: 4pt,
  width: 100%,
  [*Exemplo:* #body],
)

#align(center)[
  #text(size: 18pt, weight: "bold")[AM2 — Materia]

  #v(0.3em)
  #text(size: 10pt, fill: gray)[Análise Matemática II — Eng. Informática — ISPGAYA]

  #v(0.5em)
  #text(size: 9pt)[Joana Becker Paulo · Compilação dos PDFs de aula]
]

#v(0.5em)

#block(
  fill: blue.lighten(90%),
  inset: 10pt,
  radius: 4pt,
  width: 100%,
  [
    *Legenda dos marcadores:*\
    #t1[Tópico] = Estava no *âmbito do Teste 1*\
    #final-tag[Tópico] = Matéria a rever para o *Teste Final*\
  ]
)

#v(1em)

#outline(title: [Índice], depth: 2)

#pagebreak()

= Parte I — Fundamentos #t1[]

== Espaço Euclidiano $RR^n$

$ RR^n = {(x_1, x_2, ..., x_n) : x_i in RR } $

- $RR^1$: reta numérica
- $RR^2$: plano (coordenadas cartesianas)
- $RR^3$: espaço 3D
- $RR^(n >= 4)$: só análise analítica, sem representação gráfica

*Base canónica em $RR^2$:* $vec(i) = (1, 0)$, $vec(j) = (0, 1)$.
*Base canónica em $RR^3$:* $vec(i), vec(j), vec(k)$.

Combinação linear: $vec(v) = a vec(i) + b vec(j) + c vec(k)$.

== Tipologia de Funções

#table(
  columns: (auto, 1fr, 1fr),
  inset: 5pt,
  align: (left, left, left),
  [*Tipo*], [*Forma*], [*Exemplo*],
  [Função escalar (campo escalar)], [$f: RR^n -> RR$], [Temperatura, pressão, lucro],
  [Função vetorial (campo vetorial)], [$f: RR^n -> RR^m$], [Campo de forças, velocidade],
  [Função vetorial 1 var.], [$f: RR -> RR^n$], [Curva parametrizada],
  [Superfície parametrizada], [$f: RR^2 -> RR^n$], [Superfícies em $RR^3$],
  [Transformação coordenadas], [$f: RR^n -> RR^n$], [Gradiente, Jacobiano],
)

#pagebreak()

= Parte II — Domínios #t1[]

== Definição e Notação

Para função escalar $f: RR^2 -> RR$:

$ D_f = {(x, y) in RR^2 : "condições" } $

#regra[
Domínio é um *conjunto de pares* em $RR^2$. Nunca usar intervalos 1D ($RR$, $[a,b]$).
]

== 3 Restrições Básicas

#regra[
+ *Denominador* $!= 0$
+ *Radicando de raiz índice par* $>= 0$ (ou *estritamente* $> 0$ se a raiz estiver no denominador)
+ *Argumento de logaritmo* $> 0$
]

== Geometria das Fronteiras

#table(
  columns: (auto, 1fr, 3.1cm),
  inset: 5pt,
  align: (left, left, center),
  [*Forma*], [*Interpretação*], [*Esboço*],
  [$x + y = k$], [reta — separa semiplanos], [#image("grafico_reta.svg", width: 3cm)],
  [$x^2 + y^2 = r^2$], [circunferência, raio $r = sqrt("const")$], [#image("grafico_circunferencia.svg", width: 3cm)],
  [$x^2/a^2 + y^2/b^2 = 1$], [elipse, semieixos $a$ e $b$], [#image("grafico_elipse.svg", width: 3cm)],
  [$y = x^2$], [parábola vertical (abre para cima)], [#image("grafico_parabola_vertical.svg", width: 3cm)],
  [$x = y^2$], [parábola horizontal (abre para direita)], [#image("grafico_parabola_horizontal.svg", width: 3cm)],
  [$x y = 0$], [eixos coordenados], [#image("grafico_eixos.svg", width: 3cm)],
  [$y = m x$], [reta por origem, separa quadrantes], [#image("grafico_reta_origem.svg", width: 3cm)],
)

#regra[
*Fronteira incluída* ($<=, >=$): linha contínua.\
*Fronteira excluída* ($<, >$): linha tracejada.\
*Produto* $> 0$: ambos com mesmo sinal → 1º + 3º quadrantes.\
*Produto* $< 0$: sinais opostos → 2º + 4º quadrantes.
]

#nota[
Antes de sombrear uma região, desenha primeiro a *fronteira* com igualdade. Depois escolhe um ponto de teste, normalmente $(0,0)$ se não estiver na fronteira, para decidir de que lado fica o domínio.
]

== Domínios em $RR^3$

Para $f: RR^3 -> RR$:

$ D_f = {(x, y, z) in RR^3 : "condições" } $

*Esfera:* $x^2 + y^2 + z^2 = r^2$ → raio $r = sqrt("const")$.\
*Interior esfera:* $x^2 + y^2 + z^2 <= r^2$ (bola fechada).

== Gráfico de $f$

$ "Graf"(f) = {(x, y, z) in RR^3 : z = f(x, y)} $

Surface 3D obtida ao desenhar $z$ em cada ponto $(x, y)$ do domínio.

#pagebreak()

= Parte III — Limites e Continuidade #t1[]

== Estratégia para Calcular Limites

#regra[
+ *Substituição direta:* se denominador $!= 0$ e radicando $>= 0$ no ponto, calcular $f("ponto")$.
+ *Forma indeterminada* ($0/0$): testar caminhos.
+ Se 2 caminhos → 2 valores diferentes ⇒ *limite NÃO existe*.
+ Se todos os caminhos testados → mesmo valor ⇒ *forte evidência* de existência.
]

== Famílias de Caminhos

#regra[
*Retas:* $y = m x$ (para $(0,0)$) ou $y - y_0 = m(x - x_0)$ (geral)\
*Parábolas:* $y = m x^2$ ou $y - y_0 = m (x - x_0)^2$
]

#ex[
$display(lim_((x,y) -> (0,0))) frac(x^3 - y^3, x^3 + y^3)$

*Reta $y = m x$:*

$display(frac(x^3 - m^3 x^3, x^3 + m^3 x^3) = frac(1 - m^3, 1 + m^3))$

Depende de $m$ → limite NÃO existe.
]

== Limites Iterados (ferramenta auxiliar)

$ lim_(x -> p) (lim_(y -> q) f(x, y)) quad "e" quad lim_(y -> q) (lim_(x -> p) f(x, y)) $

#regra[
- *Processo:* substituição variável a variável.
- *Iterados diferentes* → limite duplo NÃO existe.
- *Iterados iguais* → não garante existência (testar também caminhos).
- Sempre escrever a *conclusão explícita*.
]

== Continuidade em $(a, b)$

#teo[
$f$ é contínua em $(a, b)$ se e só se as 3 condições:
+ $f(a, b)$ *definida*
+ $display(lim_((x,y) -> (a,b))) f(x, y)$ *existe*
+ $display(lim_((x,y) -> (a,b))) f(x, y) = f(a, b)$
]

*Argumentos rápidos aceitáveis:*
- Polinómios → contínuos em $RR^2$
- Soma/produto/quociente de contínuas → contínua (denominador $!= 0$)
- Composição de contínuas → contínua
- Exponencial, logaritmo, trigonométricas → contínuas nos seus domínios

== Funções por Ramos

Forma típica:
$ f(x, y) = cases(
  g(x, y) "se" (x, y) != (0, 0),
  k "se" (x, y) = (0, 0)
) $

Verificar continuidade em $(0, 0)$:
+ $f(0, 0) = k$ ✓
+ Calcular $display(lim_((x,y) -> (0,0))) g(x, y)$ — se não existe, *descontínua*
+ Se limite existe, comparar com $k$

#pagebreak()

= Parte IV — Derivadas Parciais de 1ª Ordem #t1[]

== Definição via Quociente Incremental

$ frac(partial f, partial x) (p, q) = lim_(h -> 0) frac(f(p + h, q) - f(p, q), h) $

$ frac(partial f, partial y) (p, q) = lim_(k -> 0) frac(f(p, q + k) - f(p, q), k) $

Notação equivalente: $h equiv Delta x$, $k equiv Delta y$.

#nota[
O $h$ aparece porque mede um *pequeno deslocamento em $x$*. Para calcular $frac(partial f, partial x)(p,q)$ mantemos $y=q$ fixo e comparamos o valor da função no ponto original $(p,q)$ com o valor no ponto deslocado $(p+h,q)$. No fim fazemos $h -> 0$ para obter a inclinação instantânea nessa direção.

De forma análoga, o $k$ mede o pequeno deslocamento em $y$: passamos de $(p,q)$ para $(p,q+k)$.
]

== Regra Fundamental

#regra[
$display(frac(partial f, partial x))$: derivar em ordem a $x$, *tratar $y$ como constante*.\
$display(frac(partial f, partial y))$: derivar em ordem a $y$, *tratar $x$ como constante*.
]

== Regras de Derivação

$ (u dot v)' = u' v + u v' quad "(produto)" $
$ (u/v)' = (u' v - u v') / v^2 quad "(quociente)" $
$ (u^n)' = n u^(n-1) dot u' quad "(potência + cadeia)" $
$ (sqrt(u))' = u' / (2 sqrt(u)) quad "(raiz)" $
$ (e^u)' = u' dot e^u $
$ (ln u)' = u' / u $

== Funções Trigonométricas

$ (sin u)' = cos u dot u' $
$ (cos u)' = -sin u dot u' $
$ (tan u)' = sec^2 u dot u' $
$ (arcsin u)' = u' / sqrt(1 - u^2), quad (arccos u)' = -u' / sqrt(1 - u^2) $
$ (arctan u)' = u' / (1 + u^2) $

#nota[
*Regra da cadeia:* $sin(x y)$ derivado em ordem a $x$ é $y cos(x y)$, NÃO $cos(x)$. Tratar $x y$ como função composta.
]

== Derivadas em Funções por Ramos no Ponto $(0, 0)$

#regra[
Usar *definição via quociente incremental*:
$ frac(partial f, partial x) (0, 0) = lim_(h -> 0) frac(f(h, 0) - f(0, 0), h) $
Em pontos fora de $(0, 0)$ usar regras normais.
]

== Interpretação Geométrica

$f_x (x_0, y_0)$ = inclinação da superfície $z = f(x, y)$ quando se corta com plano $y = y_0$.\
Equivalente: derivada da curva 1D $g(x) = f(x, y_0)$ em $x_0$.

#pagebreak()

= Parte V — Derivadas Parciais de 2ª Ordem #final-tag[]

#nota[
As derivadas de 2ª ordem apareceram pelo menos em exercício, mas devem ser revistas com mais atenção para o Teste Final.
]

== Definições

#nota[
Derivada parcial de *2ª ordem* significa derivar novamente o resultado da primeira derivada parcial. Ou seja: primeiro calculas $f_x$ ou $f_y$; depois voltas a derivar esse resultado em ordem a $x$ ou a $y$.
]

$ frac(partial^2 f, partial x^2) = frac(partial, partial x) (frac(partial f, partial x)), quad frac(partial^2 f, partial y^2) = frac(partial, partial y) (frac(partial f, partial y)) $

*Derivadas mistas:*
$ frac(partial^2 f, partial x partial y) = frac(partial, partial x) (frac(partial f, partial y)) $
$ frac(partial^2 f, partial y partial x) = frac(partial, partial y) (frac(partial f, partial x)) $

== Teorema de Clairaut (Schwarz)

#teo[
Se $display(frac(partial^2 f, partial x partial y))$ e $display(frac(partial^2 f, partial y partial x))$ são *contínuas* em $(x_0, y_0)$, então são iguais nesse ponto:

$ partial^2 f / (partial x partial y) = partial^2 f / (partial y partial x) $
]

#pagebreak()

= Parte VI — Diferencial Total #final-tag[]

== Definição

Para $z = f(x, y)$ com incrementos $Delta x, Delta y$:

$ d x = Delta x, quad d y = Delta y $

$ d f = f_x d x + f_y d y = frac(partial f, partial x) d x + frac(partial f, partial y) d y $

Para $w = f(x, y, z)$:
$ d f = frac(partial f, partial x) d x + frac(partial f, partial y) d y + frac(partial f, partial z) d z $

== Variação aproximada vs exata

$ Delta z = f(x + d x, y + d y) - f(x, y) quad "(exato)" $
$ d z approx f_x d x + f_y d y quad "(aproximado)" $

#ex[
$z = x^2 y$ de $(1, 2)$ para $(1.02, 2.01)$:

- $f_x = 2 x y = 4$, $f_y = x^2 = 1$
- $d z approx 4(0.02) + 1(0.01) = 0.09$ (aproximado)
- $Delta z = (1.02)^2 (2.01) - 1^2 (2) = 0.091204$ (exato)
- Erro $= 0.001204$
]

#pagebreak()

= Parte VII — Regra da Cadeia para Múltiplas Variáveis #final-tag[]

== Caso Bidimensional

Para $f(x, y)$ com $x(t)$ e $y(t)$:

$ frac(d, d t) f(x(t), y(t)) = frac(partial f, partial x) dot frac(d x, d t) + frac(partial f, partial y) dot frac(d y, d t) $

== Caso Tridimensional

$ frac(d, d t) f(x(t), y(t), z(t)) = frac(partial f, partial x) dot frac(d x, d t) + frac(partial f, partial y) dot frac(d y, d t) + frac(partial f, partial z) dot frac(d z, d t) $

#ex[
$z = sin(x y)$, $x = 3 t$, $y = t^2$

$frac(partial z, partial x) = y cos(x y) = t^2 cos(3 t^3)$

$frac(partial z, partial y) = x cos(x y) = 3 t cos(3 t^3)$

$frac(d x, d t) = 3$, $frac(d y, d t) = 2 t$

$frac(d z, d t) = 3 t^2 cos(3 t^3) + 6 t^2 cos(3 t^3) = 9 t^2 cos(3 t^3)$
]

#pagebreak()

= Parte VIII — Derivação Implícita #final-tag[]

== Função Implícita vs Explícita

*Explícita:* $y = f(x)$ — variável dependente isolada (ex.: $y = x^2$).\
*Implícita:* relação não resolvida em $y$ (ex.: $x^2 + y^2 = 1$).

== Método (técnica curta)

#regra[
Para $F(x, y) = 0$:
+ Derivar ambos os lados em ordem a $x$
+ Tratar $y$ como função de $x$ (aplicar regra cadeia: $frac(d y^n, d x) = n y^(n-1) frac(d y, d x)$)
+ Resolver em ordem a $frac(d y, d x)$
]

#ex[
$x^2 + y^2 + x y = 3$

Derivar:

$2 x + 2 y frac(d y, d x) + y + x frac(d y, d x) = 0$

Isolar:

$frac(d y, d x)(2 y + x) = -2 x - y$

$display(frac(d y, d x) = frac(-2 x - y, 2 y + x))$
]

== Forma Geral (via derivadas parciais)

Para $F(x, y) = 0$:
$ frac(d y, d x) = -frac(F_x, F_y) $

#pagebreak()

= Parte IX — Derivação Logarítmica #final-tag[]

== Quando Usar

Útil quando a função é produto/quociente/potência complexa onde derivar diretamente é difícil.

== Propriedades do Logaritmo

$ ln(a b) = ln a + ln b $
$ ln(a/b) = ln a - ln b $
$ ln(a^n) = n ln a $

== Método

#regra[
+ Aplicar $ln$ em ambos os lados: $ln y = ln(f(x))$
+ Usar propriedades para "expandir" o $ln$
+ Derivar ambos os lados (lado esquerdo: $frac(1, y) frac(d y, d x)$)
+ Isolar $frac(d y, d x)$ e substituir $y$
]

#ex[
$y = (2 x^3 + 5 x)^4$

$ln y = 4 ln(2 x^3 + 5 x)$

$display(frac(1, y) dot frac(d y, d x) = 4 dot frac(6 x^2 + 5, 2 x^3 + 5 x))$

$display(frac(d y, d x) = 4 (2 x^3 + 5 x)^3 (6 x^2 + 5))$
]

#pagebreak()

= Parte X — Extremos de Funções de 2 Variáveis #final-tag[]

== Definições

*Máximo relativo* em $(x_0, y_0)$: $f(x_0, y_0) >= f(x, y)$ para todo $(x, y)$ num disco aberto centrado em $(x_0, y_0)$.

*Mínimo relativo* em $(x_0, y_0)$: $f(x_0, y_0) <= f(x, y)$ analogamente.

== Teorema 1 — Condição Necessária

#teo[
Se $f$ tem extremo em $(x_0, y_0)$, então:
$ frac(partial f, partial x) (x_0, y_0) = 0 quad "e" quad frac(partial f, partial y) (x_0, y_0) = 0 $
(ou alguma derivada não existe nesse ponto).

Os pontos que satisfazem este sistema chamam-se *pontos críticos* (ou estacionários).
]

#nota[
*Pontos críticos são candidatos a extremos.* Nem todos são extremos — podem ser pontos de sela.
]

== Pontos de Sela

Ponto crítico $(x_0, y_0)$ é *ponto de sela* se em qualquer disco aberto centrado em $(x_0, y_0)$ existem pontos $(x, y)$ com $f(x, y) > f(x_0, y_0)$ E outros com $f(x, y) < f(x_0, y_0)$.

== Teste da Segunda Derivada (Critério Hessiano)

#teo[
Seja $(x_0, y_0)$ ponto crítico. Calcular:
$ H = f_(x x) f_(y y) - (f_(x y))^2 $
(determinante da Hessiana avaliado em $(x_0, y_0)$)

- $H > 0$ e $f_(x x) > 0$ → *mínimo local*
- $H > 0$ e $f_(x x) < 0$ → *máximo local*
- $H < 0$ → *ponto de sela*
- $H = 0$ → teste inconclusivo
]

== Aplicações Típicas

- *Otimização de lucro:* $L = R(x, y) - C(x, y)$
- *Função custo (ML):* $J(w_1, w_2)$ — encontrar mínimo via $nabla J = 0$
- *Temperatura num processador:* maximizar/minimizar

#pagebreak()

= Parte XI — Gradiente e Derivada Direcional #final-tag[]

== Vetor Gradiente

$ vec(nabla) f = (frac(partial f, partial x), frac(partial f, partial y), frac(partial f, partial z)) $

Em forma de vetor coluna:
$ vec(nabla) f = vec(i) frac(partial f, partial x) + vec(j) frac(partial f, partial y) + vec(k) frac(partial f, partial z) $

#regra[
*Significado geométrico:* gradiente aponta na direção de *máximo crescimento* da função.\
Módulo $||vec(nabla) f||$ = taxa máxima de variação nesse ponto.
]

== Versor (Vetor Unitário)

Para um vetor $vec(v) != vec(0)$:
$ hat(u) = vec(v) / (||vec(v)||) $

Norma: $||vec(v)|| = sqrt(v_x^2 + v_y^2 + v_z^2)$

== Derivada Direcional

$ frac(partial f, partial hat(u)) (x_0, y_0) = vec(nabla) f(x_0, y_0) dot hat(u) $

(produto escalar entre gradiente e versor)

#ex[
$f(x, y) = x^2 + x y$, ponto $(1, 2)$, direção $vec(v) = (1, 1)$

$vec(nabla) f = (2 x + y, x)$, em $(1, 2)$: $(4, 1)$

$hat(u) = (1, 1) / sqrt(2)$

$display(frac(partial f, partial hat(u)) (1, 2) = (4, 1) dot (1/sqrt(2), 1/sqrt(2)) = frac(5, sqrt(2)))$
]

== Taxa Máxima

#teo[
Para $f$ diferenciável em $(x_0, y_0)$ com $vec(nabla) f != 0$:
- Direção máxima crescimento: $hat(u) = vec(nabla) f / (||vec(nabla) f||)$
- Valor máximo derivada direcional: $||vec(nabla) f(x_0, y_0)||$
]

#pagebreak()

= Parte XII — Divergente, Rotacional e Laplaciano #final-tag[]

== Divergente

Para campo vetorial $vec(F) = (F_1, F_2, F_3)$:

$ "div" vec(F) = vec(nabla) dot vec(F) = partial F_1 / partial x + partial F_2 / partial y + partial F_3 / partial z $

*Interpretação:* fluxo do campo. Divergente positivo = *fonte*. Negativo = *sumidouro*. Zero = incompressível.

== Rotacional

$ "rot" vec(F) = vec(nabla) times vec(F) = mat(vec(i), vec(j), vec(k); partial / partial x, partial / partial y, partial / partial z; F_1, F_2, F_3) $

*Resultado:*
$ "rot" vec(F) = (partial F_3 / partial y - partial F_2 / partial z) vec(i) + (partial F_1 / partial z - partial F_3 / partial x) vec(j) + (partial F_2 / partial x - partial F_1 / partial y) vec(k) $

*Interpretação:* tendência rotacional local (vórtice). Rotacional $!= 0$ → rotação local presente.

== Laplaciano

Para campo escalar $f(x, y, z)$:

$ Delta f = nabla^2 f = partial^2 f / partial x^2 + partial^2 f / partial y^2 + partial^2 f / partial z^2 $

*Aplicações:*
- Realce de bordas em processamento de imagem
- Curvatura média em campos potenciais
- Equação de Laplace ($Delta f = 0$): potencial estacionário

== Operador Nabla $vec(nabla)$

$ vec(nabla) = (partial / partial x, partial / partial y, partial / partial z) $

- Aplicado a *escalar* → gradiente: $vec(nabla) f$
- *Produto escalar* com vetor → divergente: $vec(nabla) dot vec(F)$
- *Produto vetorial* com vetor → rotacional: $vec(nabla) times vec(F)$
- $vec(nabla) dot vec(nabla) = Delta$ → Laplaciano

#pagebreak()

= Parte XIII — Gradiente Descendente #final-tag[]

== Conceito (ML)

Para minimizar função custo $J(w)$:

$ w^((k+1)) = w^((k)) - alpha vec(nabla) J(w^((k))) $

onde $alpha$ é a *taxa de aprendizagem*.

#ex[
$J(w_1, w_2) = (w_1 - 2)^2 + (w_2 + 1)^2$, mínimo global em $(2, -1)$.

$vec(nabla) J = (2(w_1 - 2), 2(w_2 + 1))$

Início $w^((0)) = (0, 0)$, $alpha = 0.1$:

- $w^((1)) = (0, 0) - 0.1 (-4, 2) = (0.4, -0.2)$
- $w^((2)) = (0.4, -0.2) - 0.1 (2(-1.6), 2(0.8)) = (0.72, -0.36)$
]

#pagebreak()

= Parte XIV — Integral Dupla #final-tag[]

== Motivação Geométrica

Integral simples soma áreas sob curvas:
$ integral_a^b f(x) d x $

Integral dupla soma volumes sob superfícies:
$ integral.double_B f(x, y) d A $

== Definição via Soma de Riemann

$ integral.double_B f(x, y) d x d y = lim_(Delta -> 0) sum_(i=1)^n sum_(j=1)^m f(x_(i j), y_(i j)) Delta x_i Delta y_j $

Elemento de área: $d A = d x d y$.

== Casos Particulares

- $f(x, y) = 1$ → $display(integral.double_B 1 d A = "Área"(B))$
- $f(x, y) > 0$ → volume sob superfície $z = f(x, y)$ sobre $B$.

== Aplicações Computacionais

- Soma de intensidades de pixels (processamento imagem)
- Mapas de calor
- Renderização 3D (iluminação)
- Probabilidade conjunta
- Funções de perda em ML

#pagebreak()

= Parte XV — Teorema de Fubini #final-tag[]

== Caso Retangular

Para $B = [a, b] times [c, d]$:

$ integral.double_B f(x, y) d A = integral_a^b integral_c^d f(x, y) d y d x = integral_c^d integral_a^b f(x, y) d x d y $

== Região do Tipo I (vertical)

$ B = {(x, y) : a <= x <= b, g_1(x) <= y <= g_2(x)} $

$ integral.double_B f d A = integral_a^b integral_(g_1(x))^(g_2(x)) f(x, y) d y d x $

== Região do Tipo II (horizontal)

$ B = {(x, y) : c <= y <= d, h_1(y) <= x <= h_2(y)} $

$ integral.double_B f d A = integral_c^d integral_(h_1(y))^(h_2(y)) f(x, y) d x d y $

== Troca de Ordem de Integração

#regra[
Para trocar a ordem:
+ Esboçar a região
+ Reescrever os limites na nova ordem
+ As $bb("constantes")$ ficam no exterior, as $bb("funções")$ no interior
]

#ex[
$display(integral_0^1 integral_(x^2)^x f(x, y) d y d x)$

Região: $0 <= x <= 1$, $x^2 <= y <= x$

Esboço: $y = x^2$ (parábola) abaixo de $y = x$ (reta) entre $x = 0$ e $x = 1$.

Troca: para cada $y in [0, 1]$, $x$ varia de $y$ (recta) a $sqrt(y)$ (parábola)

$display(integral_0^1 integral_y^sqrt(y) f(x, y) d x d y)$
]

== Coordenadas Polares

Mudança de variável:
$ x = r cos theta, quad y = r sin theta $

*Jacobiano:* $d A = r d r d theta$ (NÃO esquecer o $r$!).

Para disco $D = {(x, y) : x^2 + y^2 <= R^2}$:

$ integral.double_D f(x, y) d A = integral_0^(2 pi) integral_0^R f(r cos theta, r sin theta) dot r d r d theta $

#ex[
$display(integral.double_D (x^2 + y^2) d A)$ com $D = {x^2 + y^2 <= 9}$

$x^2 + y^2 = r^2$, raio $R = 3$

$display(= integral_0^(2 pi) integral_0^3 r^2 dot r d r d theta = integral_0^(2 pi) [r^4/4]_0^3 d theta = integral_0^(2 pi) 81/4 d theta = (81 pi)/2)$
]

#nota[
*Erro comum:* esquecer o $r$ do Jacobiano. Resultado pareceria $r^3/3 dot 2 pi = 18 pi$ mas o correto é $(81 pi) / 2$.
]

#pagebreak()

== Jacobiano em Mudanças de Variável

#nota[
Esta secção foi reforçada com base em `Caderno_AM2.pdf`, porque o caderno contém apontamentos adicionais sobre mudança de variável, coordenadas polares e o papel do Jacobiano que não aparecem com o mesmo detalhe nos PDFs de aula.
]

Quando mudamos de variáveis, a área infinitesimal muda de escala. O *Jacobiano* mede exatamente essa escala.

Para uma transformação:

$ x = x(u, v), quad y = y(u, v) $

o determinante jacobiano é:

$ J = det mat(frac(partial x, partial u), frac(partial x, partial v); frac(partial y, partial u), frac(partial y, partial v)) $

Na integral dupla:

$ d A = abs(J) d u d v $

#regra[
Na mudança de coordenadas, substituir só $x$ e $y$ não chega. Também é obrigatório substituir o elemento de área $d A$ pelo Jacobiano.
]

#ex[
Em coordenadas polares:

$ x = r cos theta, quad y = r sin theta $

$ J = det mat(cos theta, -r sin theta; sin theta, r cos theta) $

$ J = r cos^2 theta + r sin^2 theta = r $

Logo:

$ d A = r d r d theta $
]

#pagebreak()

= Parte XVI — Equações Diferenciais Ordinárias #final-tag[]

#nota[
EDOs foram lecionadas em aulas finais. Material pode ser revisto nos apontamentos das aulas. Aqui apenas o essencial.
]

== Conceito

EDO = equação envolvendo função desconhecida $y(x)$ e suas derivadas.

*Ordem* da EDO = maior ordem da derivada presente.

== EDOs de 1ª Ordem — Variáveis Separáveis

Forma: $frac(d y, d x) = g(x) h(y)$

#regra[
+ Separar variáveis: $frac(d y, h(y)) = g(x) d x$
+ Integrar ambos os lados: $integral frac(d y, h(y)) = integral g(x) d x + C$
+ Resolver em $y$ se possível
]

#ex[
$frac(d y, d x) = x y$

$frac(d y, y) = x d x$

$ln |y| = x^2 / 2 + C$

$y = K e^(x^2/2)$
]

== EDOs Lineares de 1ª Ordem

Forma: $frac(d y, d x) + P(x) y = Q(x)$

*Fator integrante:* $mu(x) = e^(integral P(x) d x)$

Solução: $y = (1/mu) (integral mu Q d x + C)$

== EDO de Bernoulli

#nota[
Esta parte não foi identificada nos PDFs de matéria, mas aparece no `Caderno_AM2.pdf` e foi acrescentada porque também vai sair.
]

Forma:

$ frac(d y, d x) + P(x) y = Q(x) y^n, quad n != 0, quad n != 1 $

#regra[
Bernoulli resolve-se transformando numa EDO linear:
+ Dividir por $y^n$
+ Fazer a substituição $v = y^(1-n)$
+ Derivar: $frac(d v, d x) = (1-n) y^(-n) frac(d y, d x)$
+ Obter uma equação linear em $v$
]

Forma linear obtida:

$ frac(d v, d x) + (1-n) P(x) v = (1-n) Q(x) $

#ex[
$frac(d y, d x) + y = x y^2$

Aqui $P(x)=1$, $Q(x)=x$ e $n=2$.

Substituição:

$v = y^(1-2) = y^(-1) = frac(1, y)$

A equação transforma-se em:

$frac(d v, d x) - v = -x$

Agora é uma EDO linear em $v$.
]

#pagebreak()

= Resumo por Âmbito de Teste

== Para o 1º Teste (9 Abril) #t1[]

- Espaço Euclidiano $RR^n$
- Funções escalares vs vetoriais
- Domínios de funções 2-3 variáveis
- Restrições (denominador, raiz, log)
- Limites e continuidade
- Caminhos (retas + parábolas)
- Limites iterados
- Derivadas parciais 1ª ordem
- Funções por ramos via definição
- Interpretação geométrica

== Para o Teste Final (22 Junho) #final-tag[]

#nota[
Não existe nos ficheiros locais um teste datado de 30 Abril. O `Teste 2` registado em `99_testes/am2/2/teste_am2_2.md` está datado de 31 Março e tem âmbito semelhante ao Teste 1. Os tópicos abaixo ficam, portanto, marcados como matéria fora do Teste 1 / preparação para avaliação final.
]

- Derivadas parciais 2ª ordem
- Teorema de Clairaut
- Diferencial total
- Regra da cadeia (múltiplas variáveis)
- Derivação implícita
- Derivação logarítmica
- Extremos (pontos críticos, sela, Hessiano)
- Gradiente
- Derivada direcional
- Divergente, rotacional
- Laplaciano
- Gradiente descendente
- Integrais duplas
- Teorema de Fubini
- Coordenadas polares
- Jacobiano
- EDOs (separáveis, lineares e Bernoulli)

#pagebreak()

= Nota sobre os exemplos

#nota[
Os exemplos foram confirmados contra os PDFs existentes em `02_materiais/am2` e contra o `Caderno_AM2.pdf`. Alguns aparecem nos PDFs com a mesma função ou estrutura; outros vêm do caderno ou são exemplos de estudo/adaptações feitas para o compêndio e não devem ser tratados como transcrição literal.
]

#table(
  columns: (1fr, 1.4fr, 1.1fr),
  inset: 5pt,
  align: (left, left, left),
  [*Tema*], [*Exemplo no compêndio*], [*Origem verificada*],
  [Limites por caminhos], [$frac(x^3 - y^3, x^3 + y^3)$], [Adaptação; os PDFs usam sobretudo $frac(x^2 y, x^2 + y^2)$ e variantes em `64-67`/`68-75`],
  [Diferencial total], [$z = x^2 y$], [Presente em `131-139`],
  [Regra da cadeia], [$z = sin(x y)$, $x = 3t$, $y = t^2$], [Estrutura presente em `147-170`; parametrização adaptada],
  [Derivação implícita], [$x^2 + y^2 + x y = 3$], [Presente em `147-170`],
  [Derivação logarítmica], [$y = (2x^3 + 5x)^4$], [Exemplo de estudo; PDFs introduzem a técnica em `147-170`],
  [Gradiente/direcional], [$f(x,y)=x^2+x y$], [Função presente em exercícios de `131-139`; aplicação adaptada],
  [Gradiente descendente], [$J(w_1,w_2)=(w_1-2)^2+(w_2+1)^2$], [Adaptação; PDFs usam sobretudo $f(x,y)=x^2+y^2$ em `183-216`],
  [Fubini], [$integral_0^1 integral_(x^2)^x f(x,y) d y d x$], [Exemplo de estudo; conceito em `217-225`],
  [Coordenadas polares], [$integral.double_D (x^2+y^2)d A$, $D: x^2+y^2<=9$], [Presente em `242-245`],
  [EDOs], [$frac(d y, d x) = x y$], [Exemplo de estudo; reforçado pelo caderno],
  [Jacobiano], [$d A = abs(J) d u d v$], [Reforçado por `Caderno_AM2.pdf`],
  [Bernoulli], [$frac(d y, d x) + P(x)y = Q(x)y^n$], [Presente em `Caderno_AM2.pdf`; não identificado nos PDFs de aula],
)

#pagebreak()

= Mapa Lista de Exercícios → Conteúdo

#table(
  columns: (auto, 1fr, auto, auto),
  inset: 6pt,
  align: (center, left, center, center),
  [*Lista*], [*Conteúdo*], [*Exs.*], [*Âmbito*],
  [1], [Domínios + limites + continuidade], [21], [#t1[]],
  [2], [Derivadas parciais 1ª e 2ª ordem], [23], [#t1[] / #final-tag[]],
  [3], [Extremos + cadeia + implícita + logarítmica], [18], [#final-tag[]],
  [4], [Gradiente + divergente + rotacional + Laplaciano + ML], [12], [#final-tag[]],
  [—], [Fubini (integrais duplas)], [aulas], [#final-tag[]],
  [—], [EDOs 1ª ordem + Bernoulli], [aulas], [#final-tag[]],
)

#pagebreak()

= Referências PDFs

#table(
  columns: (auto, 1fr),
  inset: 5pt,
  align: (left, left),
  [*Ficheiro*], [*Conteúdo*],
  [~AM2-2023-FuncNDim-1-12.pdf~], [Introdução, Espaço Euclidiano],
  [~AM2-2023-FuncNDim-16-20.pdf~], [Funções escalares vs vetoriais],
  [~AM2-2023-FuncNDim-23-37.pdf~], [Domínio 2 variáveis, restrições],
  [~AM2-2023-FuncNDim-38-40.pdf~], [Exemplos de domínio],
  [~AM2-2023-FuncNDim-41-46-2.pdf~], [Funções 3 variáveis, esfera],
  [~AM2-2023-FuncNDim-64-67.pdf~], [Limites, caminhos],
  [~AM2-2023-FuncNDim-68-75.pdf~], [Exemplos limites],
  [~AM2-2023-FuncNDim-76-78.pdf~], [Atividade sobre domínio/limites],
  [~AM2-2023-FuncNDim-79-86.pdf~], [Limites iterados],
  [~AM2-2023-FuncNDim-87-115.pdf~], [Derivadas parciais],
  [~AM2-2023-FuncNDim-116-118.pdf~], [Atividade de derivadas parciais],
  [~AM2-2023-FuncNDim-119-130.pdf~], [Trigonométricas + 2ª ordem],
  [~AM2-2023-FuncNDim-131-139.pdf~], [Diferencial total],
  [~AM2-2023-FuncNDim-147-170.pdf~], [Cadeia + implícita + log + extremos],
  [~AM2-2023-FuncNDim-174-175.pdf~], [Atividade sobre modelos/extremos],
  [~AM2-2023-FuncNDim-183-216.pdf~], [Gradiente + divergente + rotacional + Laplaciano],
  [~AM2-2023-FuncNDim-217-225.pdf~], [Integrais duplas (intro Fubini)],
  [~AM2-2023-FuncNDim-242-245.pdf~], [Atividade integrais duplas],
)

#pagebreak()

= Referência Complementar — Caderno

#table(
  columns: (auto, 1fr),
  inset: 5pt,
  align: (left, left),
  [*Ficheiro*], [*Conteúdo usado no compêndio*],
  [~Caderno_AM2.pdf~], [Fotos do caderno; inclui matéria complementar não presente nos PDFs de aula, sobretudo Bernoulli, mudança de variável/Jacobiano e exercícios de integrais duplas em coordenadas polares e regiões tipo I/II],
)
