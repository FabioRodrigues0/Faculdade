// Substituir "Desenvolvimento" pelo título real do capítulo
= Intensidade de Sinal Wi-Fi

Iremos abordar a intensidade do sinal de Wi-Fi numa sala quadrada de 10 por 10 metros. \
Neste modelo específico, assume-se que a fonte de sinal idealizada(ou um repetidor de sinal) esta posicionada no canto oposto à origem, fazendo com que a intensidade do Wi-Fi cresça linearmente à media que nos aproximamos do ponto mais distante o $(10, 10)$

== Função Escolhida

$
  f(x, space y) = x + y
$

== Domínio da função

$
  D = {(x, space y) in RR^2 | 0 eq.lt x eq.lt 10, 0 eq.lt y eq.lt 10}
$

O domínio representa a região plana e fisica do chao da sala. \
Qual quer ponto $(x, space y)$ dentro deste quadrado de $10m times 10m$ representa uma coordenada real onde uma pessoa se pode sentar e utilizar a internet.

== Tabela de interpretação matemática

#figure(
  table(
    columns: (auto, auto),
      [*Elemento Matemático*], [*Interpretação em relação à Intensidade de Sinal de Wi-Fi*],
      [Função Escolhida], [$f(x, space y) = x + y$.],
      [Domínio da Função], [$D = {(x, space y) in RR^2 | 0 eq.lt x eq.lt 10, 0 eq.lt y eq.lt 10}$],
      [O domínio representa], [A área total do chão da sala onde o sinal é distribuido.],
      [$f(x, space y)$ representa], [A intensidade do sinal de Wi-Fi media no ponto específico $(x space y)$.],
      [$d A$ representa], [Uma fração infinitamente pequena de área do chão da sala $(d x dot d y)$.],
      [$f(x, space y) d A$ representa], [A contribuição infinitesimal do sinal Wi-Fi em uma pequena região da sala.],
      [$integral.double_R f(x, space y) d A$ representa],[A intensidade total acumulada do sinal de Wi-Fi em toda a área de sala $R$. Geometricamente, correspondea ao volume sobe a superfíce  $f(x, space y) = x + y$.]
  ),
)

== Explicação da Integral dupla

A integral dupla $integral.double_R f(x, space y) d A$ representa o *sinal total acumulado* por toda a superfície da sala geometricamente, o volume sob o plano inclinado $f(x, space y) = x + y$ sobre a região $R$. \
Sendo que para obter a intensidade média seria necessário dividir este valor pela área total da sala, ou seja, $frac(1, 100) integral.double_R f(x, space y) d A$.
// ── Figura ────────────────────────────────────────────────────────────────────
// #import "@local/ispgaya-relatorio:0.1.0": nota_fonte
// #figure(
//   image("../assets/imagens/exemplo.png", width: 80%),
//   caption: [Título da figura],
// )
// #nota_fonte[Retirado de Autor (2024, p. 5).]

// ── Tabela ────────────────────────────────────────────────────────────────────
// #figure(
//   table(
//     columns: (auto, auto, auto),
//     [Col 1], [Col 2], [Col 3],
//     [L 1],   [Dado],  [Dado],
//   ),
//   caption: [Título da tabela],
// )
// #nota_fonte[Elaboração própria.]

// ── Equação ───────────────────────────────────────────────────────────────────
// $ f(x, y) = x^2 + x y $

// Local Variables:
// typst-preview--master-file: "/Users/fabio/Documents/into_sparta_life/02_faculdade/03_trabalhos_praticos/am2/atividade_3/main.typ"
// End:
