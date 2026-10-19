#set text(lang: "pt")
#set table(inset: 8pt, align: center + horizon)
#show table.cell.where(y: 0): strong

= Aula 7 - Algoritmos de Pesquisa

== Parte I - Pesquisa Sequencial

=== Exercício 1 - Primeira pesquisa

Vetor: `[18, 7, 25, 3, 14, 9, 31, 12]`

#table(
  columns: (1fr, 1fr, 1fr),
  [Valor procurado], [Encontrado?], [Posição],
  [14], [sim], [4],
  [31], [sim], [6],
  [20], [não], [Não encontrado],
)

==== a) O algoritmo precisa de analisar sempre todos os elementos?
Não se o elemento a em questão for encontrado não é preciso pesquisar todos


==== b) O que acontece quando o valor procurado não existe?
Retorna com -1


==== c) O vetor precisa de estar ordenado para utilizar Pesquisa Sequencial?
Não


=== Exercício 2 - Contar comparações

#table(
  columns: (1fr, 1fr, 1fr, 1fr),
  [Valor], [Encontrado?], [Posição], [Comparações],
  [14], [], [], [],
  [31], [], [], [],
  [20], [], [], [],
)

==== a) Qual das pesquisas necessitou de menos comparações?



==== b) Qual necessitou de mais?



==== c) Qual é o pior caso possível numa Pesquisa Sequencial?



==== d) Explique por que razão a Pesquisa Sequencial apresenta complexidade $O(n)$.



== Parte II - Pesquisa Binária

=== Exercício 3 - Simular antes de programar

Vetor: `[3, 7, 9, 12, 14, 18, 25, 31]` (procurar o valor 25)

#table(
  columns: (1fr, 1fr, 1fr, 1fr, 1fr, 2fr),
  [Passo], [Início], [Fim], [Meio], [Valor no meio], [Decisão],
  [1], [], [], [], [], [],
  [2], [], [], [], [], [],
  [3], [], [], [], [], [],
  [4], [], [], [], [], [],
)

==== a) Depois de cada comparação, que parte do vetor pode ser eliminada da pesquisa?



==== b) Por que razão não é necessário verificar individualmente todos os elementos eliminados?



==== c) Que característica deste vetor permite utilizar Pesquisa Binária?



=== Exercício 4 - Implementar Pesquisa Binária

#table(
  columns: (1fr, 1fr, 1fr, 1fr),
  [Valor], [Encontrado?], [Posição], [Comparações],
  [3], [], [], [],
  [14], [], [], [],
  [31], [], [], [],
  [20], [], [], [],
)

==== a) Todas as pesquisas necessitaram do mesmo número de comparações?



==== b) O que acontece ao intervalo de pesquisa depois de cada comparação?



==== c) Qual é a principal diferença que observa relativamente à Pesquisa Sequencial?



== Parte III - Compreender a pré-condição

=== Exercício 5 - Há qualquer coisa errada...

Vetor: `[18, 7, 25, 3, 14, 9, 31, 12]`

==== a) Podemos confiar no resultado obtido?



==== b) Qual é o problema?



==== c) Qual é a pré-condição necessária para utilizar corretamente Pesquisa Binária?



==== d) A Pesquisa Sequencial apresenta a mesma pré-condição?



==== e) Indique duas formas de resolver o problema apresentado.



== Parte IV - Comparar os algoritmos

=== Exercício 6 - Pesquisa Sequencial vs. Pesquisa Binária

Vetor ordenado com os inteiros de 1 a 1000.

#table(
  columns: (1fr, 2fr, 2fr),
  [Valor], [Comparações - Sequencial], [Comparações - Binária],
  [1], [], [],
  [500], [], [],
  [1000], [], [],
  [1001], [], [],
)

==== a) Para procurar o valor 1, qual dos algoritmos realizou menos trabalho?



==== b) Para procurar 1000, qual foi a diferença observada?



==== c) O que aconteceu quando procurou 1001, que não existe no vetor?



==== d) A Pesquisa Binária é necessariamente melhor em todas as pesquisas individuais? Justifique.



==== e) Qual dos dois algoritmos apresenta um crescimento mais favorável quando o tamanho do vetor aumenta?



==== f) Relacione os resultados obtidos com Pesquisa Sequencial $->$ $O(n)$ e Pesquisa Binária $->$ $O(log n)$.



== Parte V - Aplicação prática

=== Exercício 7 - Pesquisa de alunos

Números de aluno: `[1023, 1045, 1051, 1078, 1102, 1120, 1156, 1191, 1204, 1250]`

*Algoritmo escolhido:*


*Justificação:*


== Desafio

=== Exercício 8 - O que acontece quando os dados crescem?

#table(
  columns: (2fr, 1fr, 1fr),
  [Número de elementos], [Pesquisa Sequencial], [Pesquisa Binária],
  [10], [], [],
  [100], [], [],
  [1 000], [], [],
  [10 000], [], [],
  [100 000], [], [],
)

==== Questão final: quando o número de elementos é multiplicado por 10, o que acontece ao número de comparações da Pesquisa Sequencial? E ao número de comparações da Pesquisa Binária? Explique por palavras suas a diferença observada.


