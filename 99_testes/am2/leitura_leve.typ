#set page(margin: 1.8cm)
#set text(size: 10pt)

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

= AM2 — Leitura Leve (Fichas 1 + 2)

Resumo essencial para revisão rápida. Cobre só Lista 1 + Lista 2 (Fichas 1+2).

#line(length: 100%)

= Ficha 1 — Domínios, Limites e Continuidade

== 1. Domínios de Funções $f: RR^2 -> RR$

=== Notação correta

$ D_f = {(x, y) in RR^2 : "condições" } $

#regra[
Domínio em $RR^2$ é um *conjunto de pares* $(x, y)$. Nunca usar intervalos 1D como $RR$ ou $[a,b]$.
]

=== 3 Restrições básicas

#regra[
+ *Denominador* $!= 0$
+ *Radicando de raiz índice par* $>= 0$ (ou *estritamente* $> 0$ se a raiz estiver no *denominador*)
+ *Argumento de logaritmo* $> 0$
]

=== Geometria das fronteiras

#table(
  columns: (auto, 1fr),
  inset: 5pt,
  align: (left, left),
  [*Forma*], [*Interpretação*],
  [$x + y = k$], [reta — semiplano abaixo/acima],
  [$x^2 + y^2 = r^2$], [circunferência (raio $r = sqrt("constante")$)],
  [$x^2/a^2 + y^2/b^2 = 1$], [elipse (semieixos $a, b$)],
  [$y = x^2$], [parábola vertical (abre p/ cima)],
  [$x = y^2$], [parábola horizontal (abre p/ direita)],
  [$x y = 0$], [eixos coordenados (excluídos se $x y > 0$)],
  [$y = m x$], [reta por origem (separa quadrantes)],
)

#regra[
*Fronteira incluída* ($<=, >=$): linha contínua.\
*Fronteira excluída* ($<, >$): linha tracejada.\
\
*Produto* $> 0$: ambos com mesmo sinal → 1º + 3º quadrantes.\
*Produto* $< 0$: sinais opostos → 2º + 4º quadrantes.
]

=== Domínios em $RR^3$

#regra[
*Esfera* $x^2 + y^2 + z^2 = r^2$: raio $r = sqrt("constante")$.\
Ex: $x^2 + y^2 + z^2 <= 4 ⇒ r = 2$, não $4$.
]

== 2. Limites de Funções de 2 Variáveis

=== Estratégia geral

#regra[
+ *Substituição direta:* se denominador $!= 0$ no ponto $(a, b)$, calcular $f(a, b)$.
+ *Forma indeterminada* $0/0$: testar caminhos.
+ Se 2 caminhos → 2 valores diferentes ⇒ *limite não existe*.
+ Se todos os caminhos testados → mesmo valor ⇒ *forte evidência* de existência (testar também iterados).
]

=== Famílias de caminhos

#regra[
*Retas:* $y = m x$ (para $(0,0)$) ou $y - y_0 = m(x - x_0)$ (ponto $!= (0,0)$)\
*Parábolas:* $y = m x^2$ ou $y - y_0 = m (x - x_0)^2$
]

#nota[
Ao substituir $y = m x$ em $f(x, y)$, o resultado fica em função de $x$ e $m$. Calcular $lim_(x -> 0)$ deve dar um valor *independente de $m$* para o limite existir.
]

=== Fatorização útil

#regra[
$x^2 + m^2 x^4 = x^2 (1 + m^2 x^2)$\
$x^3 + m^3 x^3 = x^3 (1 + m^3)$\
\
Pôr em evidência a *menor potência*, não a maior.
]

=== Limites iterados

$ lim_(x -> p) (lim_(y -> q) f(x, y)) quad "e" quad lim_(y -> q) (lim_(x -> p) f(x, y)) $

#regra[
- *Processo:* substituição variável a variável (NÃO derivar).
- Se *iguais* → não garante existência. Testar caminhos.
- Se *diferentes* → limite duplo *não existe*.
- Sempre escrever a *conclusão explícita*.
]

== 3. Continuidade em $(a, b)$

#regra[
$f$ é contínua em $(a, b)$ se e só se as *3 condições*:
+ $f(a, b)$ está *definida*
+ $display(lim_((x,y) -> (a,b))) f(x, y)$ *existe*
+ $display(lim_((x,y) -> (a,b))) f(x, y) = f(a, b)$
]

#nota[
Enumerar sempre as *3 condições* explícitas, mesmo quando uma é trivial. Vale pontos.
]

=== Funções por ramos

Tipicamente:
$ f(x, y) = cases(
  g(x, y) "se" (x, y) != (0, 0),
  k "se" (x, y) = (0, 0)
) $

Verificar continuidade em $(0, 0)$:
+ $f(0, 0) = k$ ✓
+ Calcular $lim_((x,y) -> (0,0)) g(x, y)$ — se não existe, *descontínua*
+ Se limite existe, comparar com $k$

#line(length: 100%)

= Ficha 2 — Derivadas Parciais

== 4. Derivadas Parciais de 1ª Ordem

=== Regra fundamental

#regra[
$display(partial f / partial x)$ — derivar em ordem a $x$, *tratar $y$ como constante*.\
$display(partial f / partial y)$ — derivar em ordem a $y$, *tratar $x$ como constante*.
]

=== Regras essenciais

$ (u dot v)' = u' v + u v' quad ("produto") $
$ (u/v)' = (u' v - u v') / v^2 quad ("quociente") $
$ (u^n)' = n u^(n-1) dot u' quad ("potência + cadeia") $
$ (sqrt(u))' = u' / (2 sqrt(u)) quad ("raiz") $
$ (e^u)' = u' dot e^u $
$ (ln u)' = u' / u $

=== Funções trigonométricas

$ (sin u)' = cos u dot u' $
$ (cos u)' = -sin u dot u' $
$ (tan u)' = sec^2 u dot u' $
$ (arcsin u)' = u' / sqrt(1 - u^2) $
$ (arccos u)' = -u' / sqrt(1 - u^2) $
$ (arctan u)' = u' / (1 + u^2) $

=== Regra da cadeia (cuidado)

#regra[
Para $f(x, y) = sin(x y)$:\
$display(partial f / partial x) = cos(x y) dot underbrace(y, "deriv. de" x y "em ordem a" x) = y cos(x y)$\
$display(partial f / partial y) = cos(x y) dot underbrace(x, "deriv. de" x y "em ordem a" y) = x cos(x y)$
]

== 5. Derivadas em Funções por Ramos no Ponto $(0, 0)$

Usar *definição via quociente incremental* (não regras diretas):

$ partial f / partial x (0, 0) = lim_(h -> 0) frac(f(0 + h, 0) - f(0, 0), h) $

$ partial f / partial y (0, 0) = lim_(k -> 0) frac(f(0, 0 + k) - f(0, 0), k) $

#nota[
Em pontos *fora* de $(0, 0)$ usar regras normais. Só no ponto de transição usar definição.
]

== 6. Interpretação Geométrica

#regra[
$f_x (x_0, y_0)$ = *inclinação* da superfície $z = f(x, y)$ quando se corta com plano $y = y_0$ (paralelo ao eixo $x$).\
\
Equivalente: derivada da curva 1D $g(x) = f(x, y_0)$ avaliada em $x_0$.\
\
$f_y (x_0, y_0)$ analogamente com plano $x = x_0$.
]

== 7. Derivadas Parciais de 2ª Ordem

$ partial^2 f / partial x^2, quad partial^2 f / partial y^2 quad ("derivar 2× mesma variável") $

$ partial^2 f / (partial x partial y) = partial / partial x (partial f / partial y) $

$ partial^2 f / (partial y partial x) = partial / partial y (partial f / partial x) $

=== Teorema de Clairaut (Schwarz)

#regra[
Se $display(partial^2 f / (partial x partial y))$ e $display(partial^2 f / (partial y partial x))$ são *contínuas* em $(x_0, y_0)$, então são *iguais* nesse ponto:

$ partial^2 f / (partial x partial y) = partial^2 f / (partial y partial x) $
]

#line(length: 100%)

== 8. Vocabulário Típico (professora)

#table(
  columns: (auto, 1fr),
  inset: 5pt,
  align: (left, left),
  [*Pedido*], [*O que fazer*],
  [Determine o domínio], [Conjunto algébrico em $RR^2$],
  [Descreva e esboce o domínio], [Algébrico + gráfico no plano $x y$],
  [Verifique se é contínua em $(a, b)$], [Verificar as 3 condições],
  [Estude o comportamento ao longo de diferentes caminhos], [Usar famílias $y = m x$ e $y = m x^2$],
  [Conclua sobre a existência do limite], [Concluir *explicitamente*],
  [Calcule os limites iterados], [Variável a variável, comparar],
  [Calcule as derivadas parciais], [Regras se função regular; *definição* se ramos em $(0,0)$],
  [Explique o significado geométrico de $f_x(x_0, y_0)$], [Inclinação superfície + plano paralelo],
)

== 9. Conteúdos a fixar (checklist)

#table(
  columns: (auto, 1fr),
  inset: 5pt,
  align: (center, left),
  [✓], [Notação domínio: ${(x,y) in RR^2 : "..."}$],
  [✓], [3 restrições: denominador $!= 0$, radicando $>= 0$, log $> 0$],
  [✓], [Raiz no denominador → radicando *estrito* $> 0$],
  [✓], [Esboço sempre que pedido "descreva e esboce"],
  [✓], [Caminhos: retas $y = m x$ + parábolas $y = m x^2$],
  [✓], [Limites iterados como ferramenta auxiliar],
  [✓], [3 condições continuidade — enumerar sempre],
  [✓], [Regra cadeia em $sin(x y)$, $ln(x + y^2)$, etc.],
  [✓], [Derivadas em ramos via *quociente incremental*],
  [✓], [Interpretação geométrica $f_x$, $f_y$],
  [✓], [Teorema Clairaut para mistas],
)
