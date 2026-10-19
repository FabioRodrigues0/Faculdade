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
  [14], [sim], [4], [5],
  [31], [sim], [6], [7],
  [20], [não], [Não encontrado], [8],
)

==== a) Qual das pesquisas necessitou de menos comparações?
A pesquisa do 14, com 5 comparações, porque está mais perto do início do vetor.


==== b) Qual necessitou de mais?
A pesquisa do 20, com 8 comparações: como não existe, foi preciso comparar todos os elementos do vetor.


==== c) Qual é o pior caso possível numa Pesquisa Sequencial?
Quando o valor está na última posição ou não existe no vetor. Nesses casos são feitas $n$ comparações (todos os elementos são analisados).


==== d) Explique por que razão a Pesquisa Sequencial apresenta complexidade $O(n)$.
Porque no pior caso o algoritmo percorre o vetor elemento a elemento, fazendo uma comparação por elemento. O número de comparações cresce de forma proporcional ao tamanho do vetor: se o vetor duplicar, o número de comparações também duplica.


== Parte II - Pesquisa Binária

=== Exercício 3 - Simular antes de programar

Vetor: `[3, 7, 9, 12, 14, 18, 25, 31]` (procurar o valor 25)

#table(
  columns: (1fr, 1fr, 1fr, 1fr, 1fr, 2fr),
  [Passo], [Início], [Fim], [Meio], [Valor no meio], [Decisão],
  [1], [0], [7], [3], [12], [25 > 12, procurar à direita (início = 4)],
  [2], [4], [7], [5], [18], [25 > 18, procurar à direita (início = 6)],
  [3], [6], [7], [6], [25], [Encontrado na posição 6],
  [4], [-], [-], [-], [-], [Não é necessário],
)

==== a) Depois de cada comparação, que parte do vetor pode ser eliminada da pesquisa?
A metade onde o valor não pode estar: se o valor procurado for maior que o do meio, elimina-se o meio e tudo à esquerda; se for menor, elimina-se o meio e tudo à direita.


==== b) Por que razão não é necessário verificar individualmente todos os elementos eliminados?
Porque o vetor está ordenado. Se 25 é maior que 12, todos os elementos à esquerda do 12 também são menores que 25, logo nenhum deles pode ser o valor procurado.


==== c) Que característica deste vetor permite utilizar Pesquisa Binária?
Estar ordenado por ordem crescente.


=== Exercício 4 - Implementar Pesquisa Binária

#table(
  columns: (1fr, 1fr, 1fr, 1fr),
  [Valor], [Encontrado?], [Posição], [Comparações],
  [3], [sim], [0], [3],
  [14], [sim], [4], [3],
  [31], [sim], [7], [4],
  [20], [não], [Não encontrado], [3],
)

==== a) Todas as pesquisas necessitaram do mesmo número de comparações?
Não, mas foram muito parecidas: 3 comparações para 3, 14 e 20 e 4 para 31. O número de comparações nunca passa de $floor(log_2 8) + 1 = 4$.


==== b) O que acontece ao intervalo de pesquisa depois de cada comparação?
O intervalo de pesquisa é reduzido para metade (ou menos), porque se descarta o meio e uma das metades.


==== c) Qual é a principal diferença que observa relativamente à Pesquisa Sequencial?
Na Pesquisa Sequencial o número de comparações depende da posição do valor (até 8 comparações no pior caso), enquanto na Binária quase não varia e é sempre pequeno (no máximo 4). Para o 31 a sequencial precisou de 7 comparações e a binária de 4; para o 20 (inexistente) 8 contra 3.


== Parte III - Compreender a pré-condição

=== Exercício 5 - Há qualquer coisa errada...

Vetor: `[18, 7, 25, 3, 14, 9, 31, 12]`

==== a) Podemos confiar no resultado obtido?
Não. O programa não dá erro, mas o resultado pode estar errado. Por exemplo, ao procurar 14 a pesquisa devolve -1 (não encontrado), apesar de o 14 existir na posição 4. O 31 é encontrado só por coincidência.


==== b) Qual é o problema?
O vetor não está ordenado. A Pesquisa Binária decide para que lado continuar comparando com o elemento do meio, partindo do princípio que à esquerda estão valores menores e à direita valores maiores. Como isso não é verdade, pode descartar a metade onde o valor realmente está.


==== c) Qual é a pré-condição necessária para utilizar corretamente Pesquisa Binária?
O vetor tem de estar ordenado.


==== d) A Pesquisa Sequencial apresenta a mesma pré-condição?
Não. A Pesquisa Sequencial analisa os elementos um a um, por isso funciona com o vetor ordenado ou desordenado.


==== e) Indique duas formas de resolver o problema apresentado.
+ Ordenar o vetor antes de aplicar a Pesquisa Binária (ou usar diretamente um vetor previamente ordenado, como em `ExercicioCinco`: `[3, 7, 9, 12, 14, 18, 25, 31]`).
+ Usar Pesquisa Sequencial, que não exige que o vetor esteja ordenado.


== Parte IV - Comparar os algoritmos

=== Exercício 6 - Pesquisa Sequencial vs. Pesquisa Binária

Vetor ordenado com os inteiros de 1 a 1000.

#table(
  columns: (1fr, 2fr, 2fr),
  [Valor], [Comparações - Sequencial], [Comparações - Binária],
  [1], [1], [9],
  [500], [500], [1],
  [1000], [1000], [10],
  [1001], [1000], [10],
)

==== a) Para procurar o valor 1, qual dos algoritmos realizou menos trabalho?
A Pesquisa Sequencial: encontrou o 1 logo na primeira comparação, porque está na primeira posição. A Binária precisou de 9 comparações, pois começa pelo meio do vetor e vai reduzindo o intervalo até chegar ao início.


==== b) Para procurar 1000, qual foi a diferença observada?
A Sequencial fez 1000 comparações (percorreu o vetor todo) e a Binária apenas 10, ou seja, 100 vezes menos.


==== c) O que aconteceu quando procurou 1001, que não existe no vetor?
Ambos devolveram -1. A Sequencial teve de comparar todos os 1000 elementos para concluir que o valor não existe; a Binária concluiu o mesmo com 10 comparações, quando o intervalo de pesquisa ficou vazio.


==== d) A Pesquisa Binária é necessariamente melhor em todas as pesquisas individuais? Justifique.
Não. Na pesquisa do 1 a Sequencial fez 1 comparação e a Binária 9. Quando o valor está no início do vetor a Sequencial pode ser melhor. A vantagem da Binária está no pior caso e no caso médio: nunca faz mais de 10 comparações neste vetor, enquanto a Sequencial pode chegar a 1000.


==== e) Qual dos dois algoritmos apresenta um crescimento mais favorável quando o tamanho do vetor aumenta?
A Pesquisa Binária. Como cada comparação corta o intervalo para metade, duplicar o tamanho do vetor só acrescenta uma comparação. Na Sequencial, duplicar o vetor duplica as comparações no pior caso.


==== f) Relacione os resultados obtidos com Pesquisa Sequencial $->$ $O(n)$ e Pesquisa Binária $->$ $O(log n)$.
Na Sequencial o pior caso (1000 e 1001) precisou de 1000 comparações, ou seja, $n$ comparações para $n = 1000$: crescimento linear, $O(n)$. Na Binária o pior caso foram 10 comparações, que corresponde a $ceil(log_2 1000) approx 10$: crescimento logarítmico, $O(log n)$. A pesquisa do 500 com 1 comparação na Binária e do 1 com 1 comparação na Sequencial são melhores casos, que não alteram a complexidade.


== Parte V - Aplicação prática

=== Exercício 7 - Pesquisa de alunos

Números de aluno: `[1023, 1045, 1051, 1078, 1102, 1120, 1156, 1191, 1204, 1250]`

*Algoritmo escolhido:* Pesquisa Binária

*Justificação:* Os números de aluno estão ordenados por ordem crescente, por isso a pré-condição da Pesquisa Binária é cumprida. Assim cada comparação elimina metade dos números restantes e, com 10 alunos, são precisas no máximo 4 comparações em vez de 10. Como a lista de alunos de uma aplicação académica tende a crescer, a Binária continua eficiente mesmo com milhares de alunos.

== Desafio

=== Exercício 8 - O que acontece quando os dados crescem?

#table(
  columns: (2fr, 1fr, 1fr),
  [Número de elementos], [Pesquisa Sequencial], [Pesquisa Binária],
  [10], [10], [4],
  [100], [100], [7],
  [1 000], [1 000], [10],
  [10 000], [10 000], [14],
  [100 000], [100 000], [17],
)

==== Questão final: quando o número de elementos é multiplicado por 10, o que acontece ao número de comparações da Pesquisa Sequencial? E ao número de comparações da Pesquisa Binária? Explique por palavras suas a diferença observada.
Na Pesquisa Sequencial o número de comparações também é multiplicado por 10 (10, 100, 1 000, ...), porque tem de olhar para todos os elementos antes de concluir que o valor não existe.

Na Pesquisa Binária o número de comparações só aumenta 3 ou 4 de cada vez (4, 7, 10, 14, 17). Isto acontece porque cada comparação divide o intervalo ao meio, e são precisas cerca de $log_2 10 approx 3.3$ divisões extra para percorrer 10 vezes mais elementos.

A diferença é que a Sequencial cresce na mesma proporção que os dados ($O(n)$), enquanto a Binária cresce muito devagar ($O(log n)$). Com 100 000 elementos a Sequencial faz 100 000 comparações e a Binária apenas 17.

