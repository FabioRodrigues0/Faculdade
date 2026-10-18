#import "@local/ispgaya-relatorio:0.1.0": relatorio, secao_sem_numero

#show: relatorio.with(
  titulo: "Firewall - IPTables",
  autores: ("Fábio Rodrigues",),
  numeros: ("2025111557",), // nº de aluno por autor
  disciplina: "Segurança da Informação",
  data: "Abril de 2026",
)

// ── Conteúdo ─────────────────────────────────────────────────────────────────

//= Introdução
#secao_sem_numero[Introdução]

O IPTables é uma ferramenta linux para configurar as regras da firewall ao nível do kernel. Neste relatório iremos apresentar como configurar uma Firewall, e como articular essas mesmas regras, usando as opções existentes combinando com os filtros para obter o desejado.
Como a ordem das regras é bastante importante primeiro explicarei as opções, os filtros e as ações para se perceber como e em que ordem devem ser aplicadas as regras, assim quer sejam executadas através de um ficheiro ou manualmente.\
Posteriormente darei também alguns exemplos úteis e de como utilizar os comandos e em que situações.


#secao_sem_numero[IPTables]

== Parâmetros do IPTables


#let command-part(content, color) = box(
  fill: color.lighten(80%),
  stroke: color,
  inset: 3pt,
  radius: 2pt,
  text(font: "Times New Roman", size: 9pt, content),
)
\
A composição básica de uma regra:
\
#align(center)[
  #command-part("iptables", gray)
  #command-part("-A", blue)
  #command-part("INPUT", yellow)
  #command-part("-p tcp", green)
  #command-part("--dport 80", orange)
  #command-part("-j ACCEPT", red)
]
\
#grid(
  columns: (auto, 1fr),
  gutter: 1em,
  [#text(gray)[*Comando:*]], [Comando de iniciar o IPTables.],
  [#text(blue)[*Opção (`-A`):*]], [Onde indica-se o que se pretende fazer com a regra.],
  [#text(yellow)[*Chain (`INPUT`):*]], [A que chain será aplicada a regra],
  [#text(green)[*Filtro (`-p tcp`):*]], [Filtra os pacotes, pelo protocol TCP],
  [#text(orange)[Filtro (`--dport 80`)]], [Define a porta de destino (neste caso, 80 para HTTP).],
  [#text(red)[*Ação (`-j`):*]], [O que fazer ao pacote.],
)
\
=== Operações sobre Chains
\
Estes parâmetros são os que vão definir *o que fazer* com as regras da chain, são sempre o primeiro argumento após `iptables`:

- *-F* (Flush): Apaga todas as regras da chain indicada. Se não indicar uma chain, comando afeta todas as chains. Deverá ser sempre o primeiro comando a estar presente num script para garantir a tabela de chains limpa e para que não existam regras com prioridade sobre as que srão aplicadas.

- *-A* (Append): Acrescenta uma nova regra no *fim* da lista da chain.

- *-I* (Insert): Insere uma regra numa posição específica da chain, que por defeito é na primeira posição.

- *-D* (Delete): Remove uma regra específica da chain, por número de posição ou por descrição exata da regra.

- *-R* (Replace): Reescreve uma regra na chain indicada, se a fonte ou destino da regra tiverem vários endereços irá falhar e dar erro.

- *-N* (New): Cria uma nova chain, sendo que todos os nomes da chains precisam de ser únicos.

- *-X* (Delete chain): Apaga uma chain criada com `-N`. Que só funciona se essa mesma chain estiver vazia.

- *-P* (Policy): Define a política padrão da chain (ACCEPT ou DROP), aplicada a pacotes que não correspondam a nenhuma regra. Apenas chains default podem ter políticas associadas.

- *-L* (List): Lista as regras ativas da chain sem alterar nada.

- *-Z* (Zero): Zera os contadores de pacotes e bytes de todas as regras.

- *-E* (Rename): Renomeia uma chain personalizada.
\
=== Chains (INPUT, OUTPUT, FORWARD)

As chains determinam *a que tráfego* a regra se aplica:

- *INPUT*: Pacotes recebidos ou seja tráfego recebido.

- *OUTPUT*: Pacotes que sejam enviados para fora do sistema ou seja tráfego enviado.

- *FORWARD*: Quando os pacotes recebidos mas são recebidos com a intenção de serem enviados para outra máquina da rede, usado quando o servidor funciona como router ou gateway NAT na rede.
\
=== Parâmetros de Filtragem

Estes parâmetros definem *á que pacotes* a regra se aplica. Combinam-se na mesma linha para criar filtros precisos:

- *-s* (source): Endereço IP ou rede de origem do pacote. Em conjunto com INPUT, permite restringir quem pode iniciar ligações ao servidor.

- *-d* (destination): Endereço IP ou domínio de destino. Usado com FORWARD para bloquear acesso a sites a partir da rede local.

- *-i* (in-interface): Interface de entrada do pacote (ex: `eth0`, `lo`). Permite aplicar regras diferentes conforme a placa de rede por onde o pacote chega.

- *-o* (out-interface): Interface de saída do pacote. Usado sobretudo em regras de OUTPUT e FORWARD.

- *-p* (protocol): Protocolo do pacote — `tcp`, `udp`, `icmp` ou `all`. É obrigatório especificar o protocolo sempre que se usam opções como `--dport` ou `--syn`, caso contrário ocorre erro.

- *--dport* (destination port): Porta de destino. Só disponível após indicar `-p tcp` ou `-p udp`. Pode ser uma porta única (`22`) ou um intervalo (`0:1023`).

- *--syn*: Filtra apenas pacotes que iniciam novas ligações TCP. Não afeta respostas a ligações já estabelecidas pelo próprio servidor.

- *--icmp-type*: Especifica o tipo de mensagem ICMP. O tipo `echo-request` corresponde ao ping.

- *-m state --state*: Usa o módulo de rastreio de estado. Permite filtrar por `ESTABLISHED` (ligação em curso), `NEW` (nova ligação), `RELATED` ou `INVALID` (pacote fora de contexto).

- *-m mac --mac-source*: Filtra pelo endereço MAC de origem. Permite restringir o acesso a uma porta a dispositivos físicos específicos.

- *-f* (fragment): Aplica a regra a fragmentos de pacotes.
\
=== Ações (-j)

O parâmetro `-j` (jump) define *o que acontece* ao pacote quando a regra corresponde:

- *ACCEPT*: O pacote é aceite e encaminhado para o destino, sem verificar as regras posteriores.

- *DROP*: O pacote é descartado silenciosamente. O emissor fica à espera até receber um timeout, sem saber que foi bloqueado.

- *REJECT*: O pacote é rejeitado e é enviada uma resposta de erro ao emissor (ex: "Connection refused"). Mais informativo que DROP, mas revela a presença do servidor.

- *LOG*: Regista o pacote no ficheiro `/var/log/messages`, sem o bloquear nem aceitar. Deve ser duplicado com ACCEPT ou DROP na regra seguinte para ter efeito completo.
\
=== Opções de Visualização e Diagnóstico

- *-v* (verbose): Mostra informação detalhada ao listar regras com `-L`, incluindo contadores e interfaces.

- *-n* (numeric): Apresenta endereços IP e portas em formato numérico, sem resolver nomes DNS.

- *-x* (exact): Mostra os contadores de pacotes e bytes com o valor exato, sem abreviar.

- *-c* (counter): Permite definir manualmente os contadores ao inserir uma regra.
\
== Comandos por Categoria


#figure(
  image("./assets/imagens/print_1.jpeg", width: 80%),
  caption: [Print do Script],
)
\
=== Limpeza de Regras

Deve ser sempre executado no *início* do script, antes de qualquer outra regra, para garantir que não existam regras com prioridade sobre as que serão aplicadas pelo script:

```Bash
iptables -F
iptables -t nat -F
```

`-F` limpa todas as regras da tabela principal. \
`-t nat -F` limpa a tabela NAT, usada na partilha de ligação e forwarding de portas.

=== Permissões de Rede Local

```Bash
iptables -A INPUT -s 192.168.1.0/255.255.255.0 -j ACCEPT
iptables -A INPUT -i eth0 -j ACCEPT
```

Adiciona uma regra nova ao fim da chain `INPUT`, onde define que aceita o tráfego feito por qualquer ip da rede local usando o `-s` ou pelo tráfego que entre pela interface física `eth0` usando o `-i`.\
As duas combinadas pode fazer a segunda ser redundante, mas pode fazer sentido em casos específicos.

=== Acesso Remoto (SSH)

```Bash
iptables -A INPUT -p tcp --dport 22 -j ACCEPT
```

Abre a porta 22, porta padrão do SSH. Neste caso permite qualquer ligação SSH de qualquer origem.

=== Bloqueio de Ping (ICMP)

```Bash
iptables -A INPUT -p icmp --icmp-type echo-request -j DROP
```

Ignora os pacotes de ping sem os responder. Útil para prevenir que os pings em massa interfiram com o funcionamento da rede.

=== Proteção contra IP Spoofing

```Bash
echo 1 > /proc/sys/net/ipv4/conf/default/rp_filter
```

O sistema verifica se o pacote recebido poderia legitimamente ter chegado por essa via, se não puder descarta-o. Útil contra pacotes com endereços de origem forjados.

=== Filtragem de Estados

```Bash
iptables -A INPUT -m state --state INVALID -j DROP
```

Descarta pacotes que não pertencam a nenhuma ligação já conhecida ou válida ou com cabeçalhos malformados.

=== Interface de Loopback

```Bash
iptables -A INPUT -i lo -j ACCEPT
```

Permite comunicação interna do sistema através da interface de loopback (`127.0.0.1`). Muitos serviços do Linux comunicam entre si por esta interface e dependem desta regra para funcionar corretamente.

=== Bloqueio de Novas Conexões

```Bash
iptables -A INPUT -p tcp --syn -j DROP
```

Barreira final do script. Bloqueia qualquer tentativa de iniciar uma nova ligação TCP que não tenha sido explicitamente permitida por uma das regras anteriores. Ligações já em curso, como respostas a pedidos feitos pelo servidor, não são afetadas.


#figure(
  image("./assets/imagens/print_2.png", width: 80%),
  caption: [Output do iptables -L -n -v],
)


#secao_sem_numero[Conclusão]

Após a análise chega-se à conclusão que a ordem das rules deveria ser revista pois existe algumas inconsistências.
Alguns exemplos dessas inconsistências, a regra do loopback (-i lo) aparece depois do SSH e do ICMP, mas deveria ser das primeiras, outra é o descarte de pacotes INVALID (-m state --state INVALID) vem depois das regras de ACCEPT da rede local, o que significa que pacotes inválidos dessa rede passam à mesma.

// ── Referências bibliográficas ───────────────────────────────────────────────
#bibliography("biblio.bib", style: "apa", title: "Referências Bibliográficas", full: true)
