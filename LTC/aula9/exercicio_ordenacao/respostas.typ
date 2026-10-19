#set text(lang: "pt")
#set table(inset: 8pt, align: center + horizon)
#show table.cell.where(y: 0): strong

= Aula 9 - Algoritmos de Ordenação

== Parte I - Bubble Sort

=== Exercício 1 - Simular uma passagem

Vetor: `[5, 2, 8, 1, 4]`

#table(
  columns: (1fr, 2fr, 1fr),
  [Comparação], [Vetor após a comparação], [Houve troca?],
  [1], [2, 5, 1, 4, 8], [sim],
  [2], [2, 1, 4, 5, 8], [sim],
  [3], [1, 2, 4, 5, 8], [sim],
  [4], [1, 2, 4, 5, 8], [não],
)

==== a) Como fica o vetor no final da primeira passagem?
2, 5, 1, 4, 8


==== b) Que valor ficou definitivamente na posição correta?
8 fica correto sendo na ultima posição


==== c) Por que razão esse valor já não precisa de ser considerado na passagem seguinte?
porque já esta na posição certa


=== Exercício 2 - Implementar Bubble Sort

#table(
  columns: (2fr, 1fr, 1fr),
  [Vetor], [Comparações], [Trocas],
  [`[5, 2, 8, 1, 4]`], [10], [6],
  [`[1, 2, 3, 4, 5]`], [4], [0],
  [`[5, 4, 3, 2, 1]`], [10], [10],
)

==== Questão: em qual dos três vetores a otimização teve maior efeito? Justifique.
na primeira lista


== Parte II - Selection Sort

=== Exercício 3 - Encontrar e colocar o mínimo

Vetor: `[29, 10, 14, 37, 13]`

#table(
  columns: (1fr, 2fr, 1fr, 2fr),
  [Passagem], [Zona por ordenar], [Mínimo encontrado], [Vetor após a troca],
  [1], [29, 14, 37, 13], [10], [10, 29, 14, 37, 13],
  [2], [29, 14, 37], [13], [10, 13, 14, 37, 29],
  [3], [], [], [10, 13, 14, 29, 37]
)

==== a) Quantas posições ficam definitivamente resolvidas após duas passagens?
3 o 10, 13 e o 14


==== b) O Selection Sort deixa de procurar o mínimo se o vetor já estiver ordenado? Explique.
em cada ronda ele marca posiçao como sendo já fixo quando todos tiverem fixos quer dizer que estao ordenados então termina ai


=== Exercício 4 - Implementar Selection Sort

#table(
  columns: (2fr, 1fr, 1fr),
  [Vetor], [Comparações], [Trocas],
  [`[5, 2, 8, 1, 4]`], [10], [2],
  [`[1, 2, 3, 4, 5]`], [10], [0],
  [`[5, 4, 3, 2, 1]`], [10], [2],
)

==== Questão: o número de comparações varia muito entre os três casos? O resultado confirma o comportamento estudado na aula?
não varia muito, porque comparaçoes no selection e sempre igual, e neste caso tambem não era preciso haver muitas trocas


== Parte III - Insertion Sort

=== Exercício 5 - Inserir na posição correta

Vetor: `[2, 5, 7, 4, 9]` (inserção do valor 4)

==== a) Que valores são deslocados para a direita?
O 5 e o 7


==== b) Em que posição fica o valor 4?
na segunda posição


==== c) Como fica o vetor depois da inserção?
2, 4, 5, 7, 9


=== Exercício 6 - Implementar Insertion Sort

#table(
  columns: (2fr, 1fr, 1fr),
  [Vetor], [Comparações], [Deslocamentos],
  [`[5, 2, 8, 1, 4]`], [8], [6],
  [`[1, 2, 3, 4, 5]`], [4], [0],
  [`[1, 2, 3, 5, 4]`], [5], [1],
  [`[5, 4, 3, 2, 1]`], [10], [10],
)

==== Questão: que diferença observa entre o vetor já ordenado e o vetor em ordem inversa?
No ja ordenado não tem deslocamentos e baixo numero de comparações, enquanto o inverso tem alto numero de comparações e alto numero de deslocamnetos


== Parte IV - Comparar os algoritmos

=== Exercício 7 - Mesmos dados, estratégias diferentes

Vetor: `[9, 3, 7, 1, 5, 2, 8, 4, 6]`

#table(
  columns: (2fr, 1fr, 1fr, 1fr),
  [Algoritmo], [Comparações], [Trocas / deslocamentos], [Resultado final correto?],
  [Bubble Sort], [30], [19], [1, 2, 3, 4, 5, 6, 7, 8, 9],
  [Selection Sort], [36], [7], [1, 2, 3, 4, 5, 6, 7, 8, 9],
  [Insertion Sort], [25], [19], [1, 2, 3, 4, 5, 6, 7, 8, 9],
)

==== a) Os três algoritmos produzem o mesmo vetor ordenado?
Sim


==== b) Terem o mesmo pior caso $O(n^2)$ significa que realizam exatamente o mesmo trabalho? Justifique com os resultados.
Não, Apenar do Bubble Sort parece ser o pior em termos de resultados mas como tem apenas 1 for tem menos trabalho mas piores resultados do que os outros


==== c) Qual dos três algoritmos realiza conceptualmente menos trocas?
Insertion Sort


==== d) Que algoritmo tenderia a escolher para um vetor pequeno e quase ordenado? Justifique.
Selection Sort


=== Exercício 8 - Pequena aplicação

Classificações: `[14, 8, 17, 11, 15, 9, 13, 18, 10, 16]`

*Vetor antes:*
14, 8, 17, 11, 15, 9, 13, 18, 10, 16

*Vetor depois:*
8, 9, 10, 11, 13, 14, 15, 16, 17, 18

*Algoritmo escolhido:*
Insertion Sort

*Justificação:*
Seria entre o Insertion Sort e o Selection Sort, mas acho que o Insertion Sort iria ter menos trocas e geral


=== Exercício 9 - O estado inicial dos dados importa?

- A - já ordenado por ordem crescente;
- B - ordenado por ordem decrescente;
- C - ordem não ordenada definida por mim.

#table(
  columns: (2fr, 1fr, 1fr, 1fr),
  [Algoritmo], [Vetor A], [Vetor B], [Vetor C],
  [Bubble Sort], [Comparações: 99; Trocas: 0], [Comparações: 4950; Trocas: 4950], [Comparações: 4922; Trocas: 2403],
  [Selection Sort], [Comparações: 4950; Trocas: 0], [Comparações: 4950; Trocas: 50], [Comparações: 4950; Trocas: 97],
  [Insertion Sort], [Comparações: 99; Trocas: 0], [Comparações: 4950; Trocas: 4950], [Comparações: 2500; Trocas: 2403],
)

==== Questão final: quais dos algoritmos são mais sensíveis ao estado inicial dos dados? Explique utilizando os resultados obtidos.
Selection Sort, porque vai de 8 a 80
