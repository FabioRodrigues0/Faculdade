= Ficha 8

== 1

=== a)

FCFS \
#stack(dir: ltr, rect(stroke: black, [P1]), rect(stroke: black, [P2]), rect(stroke: black, [P3]), rect(
  stroke: black,
  [P4],
))
SJF \
#stack(dir: ltr, rect(stroke: black, [P2]), rect(stroke: black, [P3]), rect(stroke: black, [P4]), rect(
  stroke: black,
  [P1],
))

=== b)

FCFS \
$(0 + 10 + 11 + 13 )/4 = 8.5$

SJF \
$(0 + 1 + 3 + 10)/4 = 3.5$

=== c)

Como eles chegam todos ao mesmo tempo assume-se que o primeiro a ser executado e  primeiro que por sua vez e o que mais tempo de execução tem que faz com que o tempo de espera de todos os outros suba emenso.

== 2

=== a)

#stack(
  dir: ltr,
  rect(stroke: black, [P1]),
  rect(stroke: black, [P2]),
  rect(stroke: black, [P3]),
  rect(stroke: black, [P1]),
  rect(stroke: black, [P1]),
  rect(stroke: black, [P1]),
  rect(stroke: black, [P1]),
  rect(stroke: black, [P1]),
)

=== b)
#table(
  columns: 2,
  [*Processo*], [*Turnaround*],
  [P1], [$0 + 3 + 3 + 20 = 26$],
  [P2], [$4 + 3 = 7$],
  [P3], [$4 + 3 + 3 = 10$],
)

$T_("medio") = (26 + 7 + 10)/3 = 14.33$

=== c)

Se tiver um quantum muito baixo pode fazer com que muitos dos processos demorem muito a terminar alguns ate mesmo dificilmente o terminam dependendo o quan baixo, mas se for alto de mais pode fazer com que processos de interatividade que dependem da velociade de resposta fiquem muito tempo a espera e com isso causar alguma latencia visual no interface.


== 3

=== a)

quantum  = $5$

#stack(
  dir: ltr,
  rect(stroke: black, [P1]),
  rect(stroke: black, [P2]),
  rect(stroke: black, [P4]),
  rect(stroke: black, [P1]),
  rect(stroke: black, [P3]),
  rect(stroke: black, [P3]),
)

$T_("medio") = (0 + 5 + 9 + 14 + 17 + 22 )/4 = 16.75$

=== b)

O envelhecimento consiste em aumentar gradualmente a prioridade de um processo quanto mais tempo ele estiver à espera na fila.
Isto evita que processos com prioridade baixa fiquem bloqueados indefinidamente, ou seja, evita starvation.

Neste contexto, o P3 tem a menor prioridade inicial, por isso poderia ficar muito tempo à espera se chegassem sempre processos com maior prioridade.
Com envelhecimento, a prioridade do P3 iria aumentando ao longo do tempo até conseguir ser escolhido pelo escalonador.

== 4

=== a)

O algoritmo de Filas com Múltiplos Níveis com Realimentação é considerado complexo porque usa várias filas com prioridades diferentes, diferentes quantums de tempo e regras para mover processos entre filas.
O sistema tem de decidir em que fila cada processo fica, quando desce de prioridade e quando pode voltar a subir.

É eficiente em sistemas de âmbito geral porque se adapta ao comportamento dos processos.
Processos interativos podem ter resposta rápida, enquanto processos longos continuam a executar, mas com menor prioridade.

=== b)

O algoritmo distingue os processos pelo seu comportamento durante a execução.
Um processo limitado por E/S costuma usar pouco CPU e bloquear rapidamente à espera de uma operação de entrada/saída, por isso tende a manter-se em filas de maior prioridade.

Um processo limitado por CPU usa o quantum quase todo ou até ao fim.
Quando isso acontece repetidamente, o escalonador interpreta que o processo precisa muito de CPU e pode movê-lo para uma fila de menor prioridade.

=== c)

Sistemas de Tempo Real são sistemas em que a correção não depende apenas do resultado produzido, mas também do instante em que esse resultado é produzido.
Ou seja, uma resposta correta pode deixar de ser útil se chegar depois do prazo definido.

No escalonamento Hard Real-Time, os prazos têm de ser sempre cumpridos.
Uma falha no cumprimento de um prazo pode causar consequências graves, como perigo para pessoas, danos materiais ou falha total do sistema.
Exemplos incluem sistemas de suporte à vida, controlo de travagem e controlo de aviação.

No escalonamento Soft Real-Time, os prazos são importantes, mas uma falha ocasional é tolerável.
O sistema perde qualidade de serviço, mas não falha de forma crítica.
Exemplos incluem reprodução de vídeo, chamadas de voz ou jogos online.

=== d)

O Round Robin não é adequado para sistemas de suporte à vida ou controlo de aviação porque não garante que um processo crítico execute antes de um prazo absoluto.
O processo tem de esperar pela sua vez na fila e essa espera depende do número de processos, do quantum e das mudanças de contexto.

Nestes sistemas, não basta haver justiça entre processos.
É necessário garantir tempos máximos de resposta previsíveis e cumprimento rigoroso de deadlines.
Como o Round Robin não dá garantias fortes de deadline, pode atrasar uma tarefa crítica e tornar o sistema inseguro.



// Local Variables:
// typst-preview--master-file: "/Users/fabio/Documents/into_sparta_life/02_faculdade/03_trabalhos_praticos/so/ficha_8.typ
// "
// End:
