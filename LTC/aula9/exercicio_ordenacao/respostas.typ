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
  [1], [], [],
  [2], [], [],
  [3], [], [],
  [4], [], [],
)

==== a) Como fica o vetor no final da primeira passagem?



==== b) Que valor ficou definitivamente na posição correta?



==== c) Por que razão esse valor já não precisa de ser considerado na passagem seguinte?



=== Exercício 2 - Implementar Bubble Sort

#table(
  columns: (2fr, 1fr, 1fr),
  [Vetor], [Comparações], [Trocas],
  [`[5, 2, 8, 1, 4]`], [], [],
  [`[1, 2, 3, 4, 5]`], [], [],
  [`[5, 4, 3, 2, 1]`], [], [],
)

==== Questão: em qual dos três vetores a otimização teve maior efeito? Justifique.



== Parte II - Selection Sort

=== Exercício 3 - Encontrar e colocar o mínimo

Vetor: `[29, 10, 14, 37, 13]`

#table(
  columns: (1fr, 2fr, 1fr, 2fr),
  [Passagem], [Zona por ordenar], [Mínimo encontrado], [Vetor após a troca],
  [1], [], [], [],
  [2], [], [], [],
)

==== a) Quantas posições ficam definitivamente resolvidas após duas passagens?



==== b) O Selection Sort deixa de procurar o mínimo se o vetor já estiver ordenado? Explique.



=== Exercício 4 - Implementar Selection Sort

#table(
  columns: (2fr, 1fr, 1fr),
  [Vetor], [Comparações], [Trocas],
  [`[5, 2, 8, 1, 4]`], [], [],
  [`[1, 2, 3, 4, 5]`], [], [],
  [`[5, 4, 3, 2, 1]`], [], [],
)

==== Questão: o número de comparações varia muito entre os três casos? O resultado confirma o comportamento estudado na aula?



== Parte III - Insertion Sort

=== Exercício 5 - Inserir na posição correta

Vetor: `[2, 5, 7, 4, 9]` (inserção do valor 4)

==== a) Que valores são deslocados para a direita?



==== b) Em que posição fica o valor 4?



==== c) Como fica o vetor depois da inserção?



=== Exercício 6 - Implementar Insertion Sort

#table(
  columns: (2fr, 1fr, 1fr),
  [Vetor], [Comparações], [Deslocamentos],
  [`[5, 2, 8, 1, 4]`], [], [],
  [`[1, 2, 3, 4, 5]`], [], [],
  [`[1, 2, 3, 5, 4]`], [], [],
  [`[5, 4, 3, 2, 1]`], [], [],
)

==== Questão: que diferença observa entre o vetor já ordenado e o vetor em ordem inversa?



== Parte IV - Comparar os algoritmos

=== Exercício 7 - Mesmos dados, estratégias diferentes

Vetor: `[9, 3, 7, 1, 5, 2, 8, 4, 6]`

#table(
  columns: (2fr, 1fr, 1fr, 1fr),
  [Algoritmo], [Comparações], [Trocas / deslocamentos], [Resultado final correto?],
  [Bubble Sort], [], [], [],
  [Selection Sort], [], [], [],
  [Insertion Sort], [], [], [],
)

==== a) Os três algoritmos produzem o mesmo vetor ordenado?



==== b) Terem o mesmo pior caso $O(n^2)$ significa que realizam exatamente o mesmo trabalho? Justifique com os resultados.



==== c) Qual dos três algoritmos realiza conceptualmente menos trocas?



==== d) Que algoritmo tenderia a escolher para um vetor pequeno e quase ordenado? Justifique.



=== Exercício 8 - Pequena aplicação

Classificações: `[14, 8, 17, 11, 15, 9, 13, 18, 10, 16]`

*Vetor antes:*

*Vetor depois:*

*Algoritmo escolhido:*

*Justificação:*



=== Exercício 9 - O estado inicial dos dados importa?

- A - já ordenado por ordem crescente;
- B - ordenado por ordem decrescente;
- C - ordem não ordenada definida por mim.

#table(
  columns: (2fr, 1fr, 1fr, 1fr),
  [Algoritmo], [Vetor A], [Vetor B], [Vetor C],
  [Bubble Sort], [], [], [],
  [Selection Sort], [], [], [],
  [Insertion Sort], [], [], [],
)

==== Questão final: quais dos algoritmos são mais sensíveis ao estado inicial dos dados? Explique utilizando os resultados obtidos.


