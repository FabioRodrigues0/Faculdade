#set page(margin: 1.5cm)
#set text(size: 10pt)

#let user-wrong(body) = box(
  fill: red.lighten(70%),
  inset: (x: 4pt, y: 2pt),
  radius: 2pt,
  text(fill: red.darken(20%), [✗ #body]),
)
#let user-right(body) = box(
  fill: green.lighten(70%),
  inset: (x: 4pt, y: 2pt),
  radius: 2pt,
  text(fill: green.darken(30%), weight: "bold", [✓ #body]),
)
#let correct(body) = box(
  fill: green.lighten(80%),
  inset: (x: 4pt, y: 2pt),
  radius: 2pt,
  text(fill: green.darken(30%), weight: "bold", [→ #body]),
)
#let nota(body) = block(
  fill: blue.lighten(85%),
  inset: 8pt,
  radius: 4pt,
  width: 100%,
  [*Nota:* #body],
)

= Teste SO 3 — Revisão (16/06/2026)

*Resultado:* 23/40 corretas = 9.375/20 (penalização 25% × 17 erradas).
*Legenda:* #user-right[verde escolhida = certo] • #user-wrong[vermelho escolhida = errado] • #correct[verde → = correta]

#line(length: 100%)

== 1. Qual é a função do Registo de Tabela de Páginas no CPU?

- A. Indicar o limite máximo de páginas que um CPU pode alocar na memória virtual
- B. Armazenar os dados temporários de todas as tabelas de páginas do sistema.
- C. Contar o número de falhas de página que ocorreram desde o arranque do sistema.
- #user-right[D. Apontar para endereço inicial da tabela de páginas do processo em execução]

== 2. Considere um sistema de paginação pura. Se o tempo de acesso à memória RAM for de 100 nanossegundos, quanto tempo demorará um acesso a um dado na memória se não for utilizada uma TLB?

- A. 50 nanossegundos
- #user-right[B. 200 nanossegundos]
- C. 100 nanossegundos
- D. 400 nanossegundos

#nota[Sem TLB: 1 acesso à tabela de páginas em RAM + 1 acesso ao dado = $2 × 100 = 200$ ns.]

== 3. O que indica o 'bit de validade' numa entrada da tabela de páginas?

- A. Se a página pertence ao kernel do sistema operativo
- #correct[B. Se a página se encontra no espaço do processo e carregada na memória RAM]
- #user-wrong[C. Se a página associada foi modificada recentemente na memória RAM]
- D. Se o processo tem permissão de escrita ou apenas de leitura naquela página

#nota[Bit *validade* = página em RAM. Confundiste com bit *modificação* (dirty bit) que é Q17.]

== 4. Qual das seguintes estratégias de alocação de memória dinâmica escolhe o bloco livre cujo tamanho é mais próximo do tamanho requisitado?

- A. Worst-Fit
- #user-wrong[B. First-Fit]
- C. Next-Fit
- #correct[D. Best-Fit]

#nota[*Best-Fit* = melhor encaixe = bloco mais próximo do pedido. *First-Fit* = primeiro suficiente. *Worst-Fit* = maior disponível.]

== 5. Em que medida é que o algoritmo de substituição Segunda Tentativa melhora o FIFO simples?

- #correct[A. Inspeciona bit de referência pela página mais antiga e limpa-a, caso o bit seja 1]
- B. Ao ordenar as páginas pelo seu tamanho em bytes dentro da fila
- C. Ao duplicar as molduras de memória atribuídas ao processo em execução
- #user-wrong[D. Ao prever estatisticamente quais as páginas que nunca serão usadas]

#nota[Segunda Tentativa dá "2ª chance" se bit referência=1: limpa bit e move para fim da fila. Só substitui se bit=0.]

== 6. Qual a principal desvantagem da paginação hierárquica (multi-nível) quando o número de níveis aumenta?

- #user-wrong[A. Gera uma quantidade massiva de fragmentação externa na RAM]
- #correct[B. Exige mais acessos à memória RAM para traduzir um único endereço lógico]
- C. Aumenta drasticamente o tamanho das páginas físicas individuais
- D. Impede o uso de algoritmos preemptivos de escalonamento

#nota[N níveis = N+1 acessos RAM por tradução. Paginação NÃO gera frag. externa (blocos fixos).]

== 7. Caso um processo tente escrever numa página cujo bit de proteção está configurado apenas como 'Read-Only', o que acontece?

- #user-right[A. Hardware gera trap por violação de proteção e encerra o processo]
- B. O CPU suspende todos os outros processos até que a escrita termine
- C. O sistema operativo ignora silenciosamente a operação de escrita
- D. A página é duplicada automaticamente noutra zona da memória RAM

== 8. Qual das seguintes transições de estado de um processo é provocada diretamente pela intervenção do escalonador de CPU?

- #user-wrong[A. De Waiting para Running]
- #correct[B. De Ready para Running]
- C. De Running para Waiting/Blocked
- D. De Running para Terminated

#nota[Escalonador (dispatcher) move processo *Ready → Running*. Waiting → Running NÃO existe (passa primeiro por Ready).]

== 9. Que característica define processos classificados como 'I/O-bound'?

- #user-right[A. Bursts de CPU curtos com largos tempos de espera de operações de E/S]
- B. Não podem sofrer preempção em circunstância alguma
- C. Exigem grandes blocos contíguos de memória RAM para serem executados
- D. Passam a maior parte do tempo a fazer cálculos matemáticos complexos

== 10. O algoritmo de escalonamento por Prioridade Não-Interrompível escolhe o processo com maior prioridade. O que acontece se chegar um processo com prioridade ainda maior enquanto outro está a executar?

- #user-right[A. O novo processo é colocado na frente da fila Ready]
- B. O processo atual é interrompido imediatamente e guardado na fila
- C. O novo processo perde a sua prioridade e vai para o fim da fila
- D. O SO divide o CPU ao meio para executar ambos em simultâneo

== 11. Qual das seguintes métricas de escalonamento indica a quantidade de processos concluídos por unidade de tempo?

- A. Response Time
- B. Waiting Time
- C. CPU Utilization
- #user-right[D. Throughput]

== 12. Porque é que o algoritmo Shortest Job First (SJF) é considerado ideal/ótimo para minimizar o tempo médio de espera?

- A. Porque consome zero tempo de overhead no dispatcher
- #user-right[B. Porque agendar um burst mais curto reduz o tempo de espera dos processos]
- C. Porque pode ser facilmente implementado sem qualquer previsão do futuro
- D. Porque garante que os processos que chegaram primeiro são os primeiros a sair

== 13. Como é que os sistemas operativos modernos estimam a duração do próximo surto de CPU para utilizar em variantes do SJF?

- A. Perguntando diretamente ao utilizador antes de iniciar o programa
- #user-right[B. Através da média exponencial dos bursts anteriores daquele processo]
- C. Atribuindo sempre um valor aleatório para garantir imparcialidade
- D. Lendo o tamanho total do ficheiro executável no disco rígido

== 14. O conceito de Time-Sharing baseia-se em qual destes conceitos?

- A. Desativação completa da paginação sob procura
- B. Execução sequencial de cartões perfurados
- #user-wrong[C. Alocação contígua de memória]
- #correct[D. Preempção gerada por interrupções periódicas]

#nota[Time-Sharing = CPU partilhado via *timer*. Cada quantum gera interrupção que provoca preempção.]

== 15. Considere o algoritmo de substituição de páginas WSClock. Como combina ele o conceito de Working Set com a eficiência do algoritmo do Relógio?

- #user-wrong[A. Substitui página com menor número de acessos no contador de hardware]
- #correct[B. Caso o bit de referência seja 0 e a idade da página superior a um limiar, a página pode ser escolhida]
- C. Percorre a lista circular e remove a 1.ª página encontrada com bit de referência zero, independentemente do tempo decorrido
- D. Mantém todas as páginas de todos os processos na mesma fila e remove apenas as páginas pertencentes ao kernel do SO

#nota[WSClock = Working Set (idade) + Clock (bit referência). Ambas condições têm de ser verdadeiras.]

== 16. Qual é a principal motivação para a separação entre o mecanismo de escalonamento e a política de escalonamento num SO?

- A. Evitar a ocorrência de inversão de prioridades em sistemas multiprocessadores
- B. Permitir que o utilizador altere o código fonte do kernel em tempo de execução sem privilégios de root
- C. Reduzir o tamanho em bytes do PCB
- #user-right[D. Permitir que as regras de prioridade mudem facilmente sem alterar as rotinas de troca de contexto e gestão de filas]

== 17. Qual é a função do bit de modificação numa entrada da tabela de páginas durante o processo de substituição de uma página?

- #user-right[A. Sinalizar se a página foi alterada na RAM desde que foi carregada]
- B. Forçar o processo a libertar o CPU na próxima interrupção de clock
- C. Indicar que a página contém vírus ou código malicioso detetado pelo kernel
- D. Contar quantas vezes o CPU leu dados daquela frame específica

== 18. Considere o algoritmo de escalonamento por fila de múltiplos níveis sem realimentação. Qual o risco estrutural para filas de menor prioridade?

- A. Ocorrência frequente de inversão de prioridades com o kernel
- B. Transformação automática do algoritmo num modelo Shortest Job First
- #user-right[C. Inanição se as filas superiores nunca ficarem vazias]
- D. Aumento descontrolado do tamanho do quantum de tempo em todas as filas

== 19. Qual é a diferença fundamental entre a fragmentação interna e a fragmentação externa na gestão de memória?

- A. Fragmentação interna impede que SO utilize paginação sob procura
- #correct[B. Fragmentação interna ocorre quando sobra espaço dentro de bloco fixo alocado, externa ocorre quando é impossível a alocação de bloco contíguo]
- C. Fragmentação interna ocorre apenas no disco rígido, externa ocorre na memória cache L1
- #user-wrong[D. Fragmentação externa resolvida com o aumento do barramento de dados do CPU]

#nota[*Interna:* alocado > pedido (paginação, blocos fixos). *Externa:* livre suficiente mas não contíguo (alocação contígua).]

== 20. No algoritmo de substituição de páginas LRU – Least Recently Used, qual é o critério exato para escolher a página que vai ser removida da RAM?

- A. A página que ocupa o maior número de bytes na frame física
- B. A página que entrou 1.ª na memória, independentemente das vezes que foi acedida
- #user-right[C. A página que passou o maior período de tempo sem referências do CPU]
- D. A página que pertence ao processo que tem o maior número de threads ativos

== 21. A técnica de Segmentação difere da Paginação pura em qual destes aspetos fundamentais?

- A. A segmentação divide a memória em blocos de tamanho fixo
- B. A segmentação não permite a proteção de memória através de bits de leitura/escrita
- #user-right[C. A segmentação divide o espaço de endereçamento em blocos lógicos de tamanho variável que correspondem à visão do programador]
- D. A segmentação elimina completamente a necessidade de usar tabelas de tradução em RAM

== 22. No escalonamento Round Robin, qual é o destino de um processo Running que esgota o quantum de tempo sem nenhuma operação de E/S?

- #user-right[A. Recolocado na fila de Ready, permitindo que outros processos usem o CPU]
- B. Encerrado de modo forçado pelo SO devido a timeout
- C. Movido para estado de Waiting para aguardar uma nova autorização
- D. Fica em execução contínua se for processo com maior consumo de memória RAM

== 23. Um processo que se encontra no estado Waiting/Blocked porque solicitou uma leitura ao disco rígido transita para qual estado assim que a operação de E/S é concluída?

- A. Swapped, libertando as frames de RAM de forma imediata
- B. Running, assumindo imediatamente o controlo do CPU
- #user-right[C. Ready, entrando na fila para disputar o acesso ao CPU com outros processos]
- D. Terminated, sendo encerrado pelo kernel por ter terminado o seu tempo útil

== 24. Qual a principal função do Escalonador de Longo Prazo num sistema operativo clássico?

- A. Efetuar cópias de segurança automáticas dos ficheiros do utilizador para a nuvem
- B. Mudar a prioridade das interrupções físicas das placas controladoras
- #user-wrong[C. Controlar qual o processo que vai receber o próximo quantum de tempo de CPU no milissegundo seguinte]
- #correct[D. Selecionar quais os processos que devem ser retirados do armazenamento secundário e carregados para a memória RAM]

#nota[*Longo prazo:* admite processos do disco para RAM (controla grau multiprogramação). *Curto prazo (dispatcher):* escolhe próximo CPU. Confundiste os dois.]

== 25. Num sistema com escalonamento por prioridade preemptivo, qual situação melhor ilustra o problema de inanição?

- A. Todos os processos acedem ao CPU em ordem circular, independentemente da sua prioridade
- #correct[B. Processos de baixa prioridade raramente acedem ao CPU dada a existência contínua de processos de alta prioridade]
- C. Um processo é bloqueado temporariamente devido às operações de E/S, voltando a executar normalmente
- #user-wrong[D. Processos de alta prioridade são adiados indefinidamente devido aos processos de baixa prioridade]

#nota[Inanição = *baixa* prioridade nunca executa (alta sempre presente). D inverte o problema.]

== 26. Ao comparar algoritmos de substituição de páginas FIFO e LRU, qual afirmação é mais precisa em contexto de sistemas reais?

- #user-right[A. LRU com melhor utilização de páginas, mas maior custo de implementação]
- B. LRU elimina por complexo a existência de Page Faults
- C. FIFO considerado melhor que LRU dada a sua simplicidade
- D. FIFO não sofre de anomalia de Belady, ao contrário do algoritmo LRU

== 27. Considere a sequência de referências a páginas: 1, 2, 3, 4, 1, 2, 5, 1, 2, 3, 4, 5. Com 3 frames e substituição FIFO, quantos page faults ocorrem?

- A. 8
- #correct[B. 9]
- C. 10
- #user-wrong[D. 11]

#nota[
*Trace FIFO 3 frames:*\
1(F) 2(F) 3(F) 4(F,evict 1) 1(F,evict 2) 2(F,evict 3) 5(F,evict 4) 1(hit) 2(hit) 3(F,evict 1) 4(F,evict 2) 5(hit)\
Total = *9 faults*
]

== 28. Qual das seguintes afirmações sobre o algoritmo Ótimo é correta?

- A. É amplamente utilizado por SO reais
- B. Pode apresentar a Anomalia de Belady
- C. Trata-se de uma aproximação ao algoritmo FIFO
- #user-right[D. Requer conhecimento futuro das referências a páginas]

== 29. Uma TLB tem hit-rate de 95%. O acesso à TLB demora 10 ns e o acesso à memória principal 100 ns. Qual é o tempo efetivo de acesso (EAT)?

- #user-wrong[A. 110 ns]
- #correct[B. 115 ns]
- C. 120 ns
- D. 125 ns

#nota[
*Fórmula:* $"EAT" = "TLB" + "hit" × "RAM" + "miss" × 2 × "RAM"$\
$"EAT" = 10 + 0.95 × 100 + 0.05 × 200 = 10 + 95 + 10 = 115$ ns
]

== 30. Num sistema de segmentação, um endereço lógico é composto por:

- #user-wrong[A. Página + Offset]
- B. Frame + Offset
- #correct[C. Segmento + Offset]
- D. Processo + Offset

#nota[*Página + Offset* é paginação. *Frame* é endereço físico. Segmentação usa *Segmento + Offset*.]

== 31. Considere a seguinte tabela:

#table(
  columns: 2,
  align: center,
  [*Processo*], [*Burst*],
  [P1], [10],
  [P2], [5],
  [P3], [8],
)

Todos os processos chegam no instante 0. Qual o tempo médio de espera utilizando o algoritmo SJF?

- A. 5 segundos
- #correct[B. 6 segundos]
- #user-wrong[C. 8 segundos]
- D. 10 segundos

#nota[
*Ordem SJF (burst crescente):* P2(5) → P3(8) → P1(10)\
*Esperas:* P2=0, P3=5, P1=5+8=13\
*Média* = $(0+5+13)/3 = 18/3 = 6$ s
]

== 32. Num sistema Round Robin, se o quantum tende para infinito, o algoritmo aproxima-se de:

- A. SJF
- B. SRTF
- #user-right[C. FCFS]
- D. Priority Scheduling

== 33. Qual dos seguintes algoritmos tende a oferecer melhor tempo de resposta para sistemas interativos?

- A. FCFS
- B. SJF Não-Interrompível
- #user-right[C. Round Robin]
- D. FIFO

== 34. Considere a sequência de referências a páginas: 7, 0, 1, 2, 0, 3, 0, 4, 2, 3, 0, 3, 2. Com 4 frames e substituição LRU, quantos page faults ocorrem?

- #user-wrong[A. 5]
- #correct[B. 6]
- C. 7
- D. 8

#nota[
*Trace LRU 4 frames:*\
7(F) 0(F) 1(F) 2(F) 0(hit) 3(F,evict 7) 0(hit) 4(F,evict 1) 2(hit) 3(hit) 0(hit) 3(hit) 2(hit)\
Total = *6 faults*
]

== 35. Um sistema possui: Tempo de acesso à memória = 120 ns | Tempo de acesso à TLB = 15 ns | Taxa de acerto da TLB = 98%. Qual é o tempo efetivo de acesso (EAT)?

- #user-wrong[A. 135 ns]
- #correct[B. 137,4 ns]
- C. 140 ns
- D. 145 ns

#nota[
$"EAT" = 15 + 0.98 × 120 + 0.02 × 240 = 15 + 117.6 + 4.8 = 137.4$ ns
]

== 36. O algoritmo de Relógio utiliza principalmente qual destes bits?

- #user-right[A. Bit de referência]
- B. Bit de prioridade
- C. Bit de paridade
- D. Bit de proteção

== 37. Considere a seguinte tabela:

#table(
  columns: 3,
  align: center,
  [*Processo*], [*Chegada*], [*Burst*],
  [P1], [0], [6],
  [P2], [2], [4],
  [P3], [4], [2],
)

Utilizando SRTF, qual é a ordem efetiva de execução dos processos?

- A. P1 → P2 → P3
- B. P1 → P2 → P1 → P3
- C. P1 → P2 → P3 → P1
- #user-right[D. P1 → P3 → P2]

#nota[
*Trace:* t=0 P1 corre. t=2 P2 chega (b=4), P1 rem=4 → empate, continua P1. t=4 P3 chega (b=2), P1 rem=2 → empate, continua P1. P1 acaba t=6. P3 corre (b=2 < P2 b=4). P2 corre.
]

== 38. Num sistema com Round Robin com quantum de 4 ms, considere os seguintes processos:

#table(
  columns: 2,
  align: center,
  [*Processo*], [*Burst*],
  [P1], [10],
  [P2], [6],
  [P3], [8],
)

Todos os processos chegam no instante 0. Quem termina primeiro?

- A. P1
- #user-right[B. P2]
- C. P3
- D. Nenhum dos anteriores

#nota[
*Gantt:* P1(0-4, rem=6) → P2(4-8, rem=2) → P3(8-12, rem=4) → P1(12-16, rem=2) → P2(16-18, rem=0 → *termina*) → P3(18-22, rem=0) → P1(22-24, rem=0).\
*P2 termina em t=18.*
]

== 39. Em sistemas com múltiplos núcleos, uma vantagem do escalonamento global relativamente ao particionado é:

- #user-right[A. Melhor balanceamento de carga]
- B. Menor paralelismo
- C. Eliminação da sincronização
- D. Ausência de migração de processos

== 40. Qual das seguintes estruturas é por norma percorrida caso se verifique um TLB miss?

- #user-wrong[A. PCB]
- B. Fila de Ready
- #correct[C. Tabela de Páginas]
- D. Cache L1

#nota[TLB miss → tradução não está em cache → consultar *Tabela de Páginas* em RAM (1 acesso extra).]

#line(length: 100%)

== Resumo

#table(
  columns: 2,
  inset: 6pt,
  [*Acertos*], [23 / 40 = $23 × 0.5 = 11.5$ val],
  [*Erros*], [17 (penalização 25% × 0.5 × 17 = 2.125 val)],
  [*Nota final*], [*9.375 / 20*],
)

Próximo objetivo: ≥ 30/40 acertos → 13.75/20. Faltam *7 conceitos* + *5 cálculos* a fixar.
