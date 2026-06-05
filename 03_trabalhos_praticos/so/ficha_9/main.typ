= Ficha 9

== 1

=== a)

A fragmentação interna acontece quando a memória atribuída a um processo é maior do que a memória que ele realmente precisa.
O espaço desperdiçado fica dentro da partição, página ou bloco atribuído ao processo e não pode ser usado por outro processo.

Exemplo: se uma página tiver 4 KB e um processo precisar de 10 KB, serão necessárias 3 páginas, ou seja, 12 KB.
Neste caso, 2 KB ficam desperdiçados dentro da última página.

A fragmentação externa acontece quando existe memória livre suficiente no total, mas essa memória está espalhada por vários blocos pequenos e não contíguos.
Assim, pode não ser possível carregar um processo que precise de um bloco contínuo de memória.

Exemplo: se existirem blocos livres de 100 KB, 80 KB e 70 KB, há 250 KB livres no total.
Mesmo assim, um processo de 200 KB não pode ser atribuído se o sistema exigir memória contígua.

=== b)

A paginação é afetada sobretudo por fragmentação interna.
Como as páginas e as molduras têm tamanho fixo, a última página de um processo pode não ficar completamente preenchida.
Esse espaço que sobra dentro da moldura atribuída fica desperdiçado.

O particionamento variável é afetado por fragmentação externa.
Como os processos ocupam blocos de tamanho variável, a entrada e saída de processos vai deixando buracos livres espalhados pela memória.
Com o tempo, pode existir memória livre suficiente no total, mas sem um bloco contíguo suficientemente grande.

Uma solução técnica para mitigar a fragmentação externa é a compactação.
Neste processo, o sistema operativo desloca os processos em memória para juntar os espaços livres num único bloco maior.
Assim, passa a ser possível atribuir processos que precisam de uma zona contínua.

A compactação tem custo, porque exige copiar processos em memória e atualizar os seus endereços.
Por isso, só é viável quando existe suporte de recolocação dinâmica, normalmente através de equipamento próprio como registos base/limite ou uma MMU.

== 2

=== a)

Na paginação, a memória lógica do processo é dividida em páginas e a memória física é dividida em molduras do mesmo tamanho.
Um endereço lógico tem a forma $(p, d)$, onde:

- $p$ é o número da página;
- $d$ é o deslocamento dentro dessa página.

A MMU é o componente de equipamento responsável por traduzir endereços lógicos em endereços físicos.
Quando a CPU gera o endereço lógico $(p, d)$, a MMU usa o número da página $p$ como índice na tabela de páginas do processo.

A entrada correspondente da tabela indica em que moldura física está carregada essa página.
Se a página estiver presente em memória, a MMU combina o número da moldura com o deslocamento $d$ para obter o endereço físico.

De forma simplificada:

`endereço físico = base da moldura + d`

A tabela de páginas também pode guardar bits de controlo, como:

- bit de presença, que indica se a página está em RAM;
- bits de proteção, que indicam permissões de leitura, escrita ou execução;
- bit de referência, que indica se a página foi usada recentemente;
- bit de modificação, que indica se a página foi alterada.

=== b)

Uma falta de página ocorre quando um processo tenta aceder a uma página que pertence ao seu espaço de endereçamento, mas que não está carregada na memória física.
Isto é detetado pela MMU através do bit de presença da entrada da tabela de páginas.

Quando o bit de presença indica que a página não está em memória, a MMU gera uma interrupção para o sistema operativo.

As etapas principais são:

+ A instrução que causou a falta de página é interrompida.
+ O sistema operativo verifica se o endereço é válido e se o processo tem permissão para aceder a essa página.
+ Se o acesso for inválido, o processo é terminado ou recebe um erro de memória.
+ Se o acesso for válido, o sistema operativo localiza a página em disco.
+ O sistema operativo procura uma moldura livre na memória física.
+ Se não existir moldura livre, escolhe uma página vítima através de um algoritmo de substituição.
+ Se a página vítima tiver sido modificada, é escrita de volta no disco.
+ A página necessária é carregada do disco para a moldura escolhida.
+ A tabela de páginas é atualizada com a nova localização e com o bit de presença ativo.
+ A instrução que originou a falha é reiniciada.

Assim, a execução do processo continua como se a página já estivesse em memória, embora com um atraso devido ao acesso ao disco.

== 3

=== a)

A paginação divide o espaço de endereçamento lógico em blocos de tamanho fixo chamados páginas.
A memória física é dividida em molduras com o mesmo tamanho.
Esta divisão é principalmente uma visão do equipamento e do sistema operativo, porque serve para facilitar a tradução de endereços e a gestão da memória física.

Na paginação, o programador não pensa normalmente em páginas.
O processo vê um espaço de endereçamento linear, enquanto o sistema operativo e a MMU tratam da correspondência entre páginas lógicas e molduras físicas.

A segmentação divide o espaço de endereçamento em unidades lógicas de tamanho variável, chamadas segmentos.
Cada segmento representa uma parte com significado para o programa, por exemplo:

- código;
- dados;
- pilha;
- memória dinâmica;
- tabela de símbolos;
- bibliotecas partilhadas.

Assim, a segmentação está mais próxima da visão do programador, porque separa a memória de acordo com a estrutura lógica do programa.
Um endereço lógico em segmentação costuma ter a forma $(s, d)$, onde $s$ é o número do segmento e $d$ é o deslocamento dentro desse segmento.

#table(
  columns: (1fr, 1fr, 1fr),
  [Critério], [Paginação], [Segmentação],
  [Divisão], [Blocos fixos], [Blocos lógicos de tamanho variável],
  [Unidade], [Página], [Segmento],
  [Visão principal], [Equipamento / sistema operativo], [Programador / estrutura do programa],
  [Fragmentação típica], [Interna], [Externa],
  [Proteção e partilha], [Possível, mas menos natural], [Mais natural por segmento],
)

=== b)

Um sistema híbrido de segmentação com paginação combina as vantagens das duas técnicas.
Neste modelo, o programa continua dividido em segmentos lógicos, mas cada segmento é dividido internamente em páginas.

O endereço lógico passa a ter três componentes:

`(segmento, página, deslocamento)`

Primeiro, o sistema usa o número do segmento para encontrar a tabela de páginas desse segmento.
Depois, usa o número da página para encontrar a moldura física correspondente.
Por fim, junta o deslocamento para obter o endereço físico.

Esta abordagem tem várias vantagens:

- mantém a organização lógica da segmentação;
- permite proteção e partilha por segmento;
- evita que cada segmento tenha de ocupar uma zona física contígua;
- reduz a fragmentação externa, porque a atribuição física é feita por páginas;
- limita a fragmentação interna ao espaço desperdiçado na última página de cada segmento.

Assim, a segmentação com paginação resolve uma das principais desvantagens da segmentação pura, que é a fragmentação externa, e mantém a vantagem de representar a memória de forma lógica e protegida.

== 4

=== a)

O algoritmo FIFO (First In, First Out) substitui a página que está há mais tempo na memória.
O sistema mantém uma fila de páginas carregadas e, quando precisa de libertar uma moldura, remove a página mais antiga.

Este algoritmo é simples, mas pode ter mau desempenho.
Uma página antiga pode continuar a ser muito usada e, mesmo assim, ser escolhida para substituição.

O algoritmo LRU (Menos Recentemente Usada) substitui a página que não é usada há mais tempo.
A ideia é explorar a localidade de referência: se uma página foi usada recentemente, é provável que volte a ser usada em breve.

Ao contrário do FIFO, o LRU não olha para a data de entrada da página em memória.
Olha para o último acesso feito à página.

#table(
  columns: (1fr, 1fr, 1fr),
  [Critério], [FIFO], [LRU],
  [Página escolhida], [A mais antiga em memória], [A menos recentemente usada],
  [Informação usada], [Ordem de entrada], [Histórico de acessos],
  [Implementação], [Simples], [Mais cara/complexa],
  [Risco], [Pode remover páginas muito usadas], [Aproxima melhor o uso real],
)

=== b)

A Anomalia de Belady é uma situação em que aumentar o número de molduras disponíveis provoca mais faltas de página, em vez de diminuir ou manter o número de faltas.

Isto é contraintuitivo, porque seria esperado que mais memória física melhorasse sempre o desempenho.
No entanto, alguns algoritmos de substituição podem ter pior comportamento quando têm mais molduras.

O algoritmo FIFO pode sofrer da Anomalia de Belady.
Isto acontece porque a sua escolha depende apenas da ordem de entrada das páginas, sem considerar se elas continuam a ser usadas.

O algoritmo LRU não sofre da Anomalia de Belady, porque é um algoritmo de pilha: com mais molduras, o conjunto de páginas mantidas inclui sempre as páginas que seriam mantidas com menos molduras.

== 5

Blocos livres iniciais, por ordem:

`100 KB, 500 KB, 200 KB, 300 KB, 600 KB`

Processos, por ordem de chegada:

`212 KB, 417 KB, 112 KB, 426 KB`

=== a)

First Fit escolhe o primeiro bloco livre, pela ordem da lista, que seja suficientemente grande para o processo.

#table(
  columns: (auto, auto, 1fr),
  [Processo], [Bloco escolhido], [Estado dos blocos livres depois da atribuição],
  [212 KB], [500 KB], [100 KB, 288 KB, 200 KB, 300 KB, 600 KB],
  [417 KB], [600 KB], [100 KB, 288 KB, 200 KB, 300 KB, 183 KB],
  [112 KB], [288 KB], [100 KB, 176 KB, 200 KB, 300 KB, 183 KB],
  [426 KB], [não atribuído], [Não é atribuído: nenhum bloco livre tem tamanho suficiente],
)

Resultado:

- 212 KB fica no bloco de 500 KB, sobrando 288 KB;
- 417 KB fica no bloco de 600 KB, sobrando 183 KB;
- 112 KB fica no bloco de 288 KB, sobrando 176 KB;
- 426 KB não consegue ser atribuído.

=== b)

Best Fit escolhe o menor bloco livre que seja suficientemente grande para o processo.
A intenção é deixar o menor desperdício possível em cada atribuição.

#table(
  columns: (auto, auto, 1fr),
  [Processo], [Bloco escolhido], [Estado dos blocos livres depois da atribuição],
  [212 KB], [300 KB], [100 KB, 500 KB, 200 KB, 88 KB, 600 KB],
  [417 KB], [500 KB], [100 KB, 83 KB, 200 KB, 88 KB, 600 KB],
  [112 KB], [200 KB], [100 KB, 83 KB, 88 KB, 88 KB, 600 KB],
  [426 KB], [600 KB], [100 KB, 83 KB, 88 KB, 88 KB, 174 KB],
)

Resultado:

- 212 KB fica no bloco de 300 KB, sobrando 88 KB;
- 417 KB fica no bloco de 500 KB, sobrando 83 KB;
- 112 KB fica no bloco de 200 KB, sobrando 88 KB;
- 426 KB fica no bloco de 600 KB, sobrando 174 KB.

Neste caso, todos os processos conseguem ser atribuídos.

=== c)

Worst Fit escolhe o maior bloco livre disponível.
A ideia é deixar blocos restantes relativamente grandes, em vez de criar sobras muito pequenas.

#table(
  columns: (auto, auto, 1fr),
  [Processo], [Bloco escolhido], [Estado dos blocos livres depois da atribuição],
  [212 KB], [600 KB], [100 KB, 500 KB, 200 KB, 300 KB, 388 KB],
  [417 KB], [500 KB], [100 KB, 83 KB, 200 KB, 300 KB, 388 KB],
  [112 KB], [388 KB], [100 KB, 83 KB, 200 KB, 300 KB, 276 KB],
  [426 KB], [não atribuído], [Não é atribuído: nenhum bloco livre tem tamanho suficiente],
)

Resultado:

- 212 KB fica no bloco de 600 KB, sobrando 388 KB;
- 417 KB fica no bloco de 500 KB, sobrando 83 KB;
- 112 KB fica no bloco de 388 KB, sobrando 276 KB;
- 426 KB não consegue ser atribuído.

Comparando os três métodos, para estes valores concretos, o Best Fit é o único que consegue atribuir todos os processos.
