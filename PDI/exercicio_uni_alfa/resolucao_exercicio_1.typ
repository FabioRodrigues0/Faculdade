#set document(title: "Exercício 1 — Resolução")
#set page(paper: "a4", margin: (x: 2.2cm, y: 2.2cm), numbering: "1 / 1")
#set text(font: ("Helvetica Neue", "Helvetica", "Arial"), size: 10.5pt, lang: "pt", region: "pt")
#set par(justify: true, leading: 0.62em)
#set heading(numbering: none)
#show heading.where(level: 1): it => block(above: 1.6em, below: 0.9em)[
  #text(size: 15pt, weight: "bold", fill: rgb("#1f3a5f"), it.body)
  #v(-0.5em)
  #line(length: 100%, stroke: 0.8pt + rgb("#1f3a5f"))
]
#show heading.where(level: 2): it => block(above: 1.2em, below: 0.6em, text(size: 12pt, weight: "bold", fill: rgb("#2f5d8a"), it.body))
#set table(stroke: 0.5pt + luma(170), inset: 5pt)
#show table: set par(justify: false)
#show table: set text(size: 9.5pt)
#show table.cell.where(y: 0): set text(weight: "bold", fill: white)
#let hdr = rgb("#2f5d8a")
#let zebra = (x, y) => if y == 0 { hdr } else if calc.even(y) { luma(245) } else { white }
#let nota(body) = block(fill: rgb("#eef3f9"), stroke: (left: 3pt + hdr), inset: 8pt, width: 100%, body)

#align(center)[
  #text(size: 18pt, weight: "bold", fill: rgb("#1f3a5f"))[Exercício 1]\
  #v(0.2em)
]

= Parte I — Análise dos requisitos

#table(
  columns: (0.3fr, 2fr, 1.1fr, 2.2fr),
  fill: zebra,
  table.header([\#], [Requisito], [Categoria], [Porque é importante]),
  [1], [As consultas mais usadas (dados do estudante, notas, estado do projeto) devem responder rapidamente.], [Velocidade], [Muitos utilizadores usam o sistema ao mesmo tempo, sobretudo perto dos prazos de entrega.],
  [2], [Capacidade para projetos individuais superiores a 40 GB.], [Capacidade], [Vídeos, imagens e código ocupam muito espaço, pensar-se já o dobro a contar com os projetos maiores.],
  [3], [O sistema deve estar sempre disponível, com discos e servidores em redundância.], [Disponibilidade], [Uma falha em época de entregas afeta avaliações e prazos.],
  [4], [Controlo de acessos baseado em funções, estudante vê o seu projeto, professores designados veem os projetos que orientam/avaliam, serviços administrativos veem a documentação administrativa.], [Segurança], [Evita consultas indevidas de notas, relatórios e dados pessoais.],
  [5], [Relatórios e avaliações guardados durante vários anos em meios não voláteis e duráveis.], [Durabilidade], [São prova académica (certificados, recursos de notas), a informação não pode estragar-se com o tempo.],
  [6], [Acesso a partir de qualquer local e pesquisa por metadados (autor, curso, ano, palavras-chave).], [Acessibilidade], [Se não for fácil encontrar, a informação existe mas não é acessível.],
  [7], [Guardar cada tipo de dado no meio adequado (rápido para o que se usa muito, barato para o que se usa pouco) e apagar os ficheiros temporários no fim do projeto.], [Custo], [Guardar tudo no meio mais rápido seria muito caro.],
  [8], [Cumprir o RGPD: guardar só os dados pessoais necessários e respeitar os direitos dos estudantes (acesso, correção, apagamento).], [Conformidade], [O sistema trata dados pessoais; o incumprimento dá coimas e prejudica a imagem da universidade.],
  [9], [Ter backups regulares e testados, que permitam recuperar dados apagados ou danificados em pouco tempo.], [Recuperação], [Permite recuperar de erros humanos, avarias ou ransomware sem perder informação.],
  [10], [Poder acrescentar discos, servidores ou espaço na cloud sem parar o sistema.], [Escalabilidade], [O número de estudantes e o tamanho dos ficheiros aumentam todos os anos.],
)

#pagebreak()

= Parte II — Escolha da tecnologia de armazenamento

#table(
  columns: (1fr, 1.1fr, 1.1fr, 1fr, 1.1fr, 2fr),
  fill: zebra,
  table.header([Tecnologia], [Velocidade], [Capacidade], [Custo], [Persistência], [Utilização proposta]),
  [RAM], [Muito alta], [Baixa], [Muito alta], [Volátil], [Dados temporários em uso pelo processador.],
  [HDD], [Baixa], [Muito alta], [Baixa], [Não volátil], [Vídeos, imagens e projetos antigos.],
  [SSD], [Alta], [Médio], [Médio], [Não volátil], [Ficheiros dos projetos em curso.],
  [NVMe], [Muito alta], [Médio], [Alta], [Não volátil], [Base de dados principal.],
  [RAID 1], [Médio], [Baixa], [Alta], [Não volátil], [Discos do sistema (cópia em espelho).],
  [RAID 5], [Médio], [Alta], [Médio], [Não volátil], [Repositório de ficheiros grandes (vídeos, documentos).],
  [RAID 10], [Muito alta], [Baixa], [Muito alta], [Não volátil], [Base de dados principal.],
  [Fita], [Muito baixa], [Muito alta], [Muito baixa], [Não volátil], [Backups de longo prazo e cópia offline.],
  [Cloud], [Médio], [Muito alta], [Médio], [Não volátil], [Cópia off-site dos backups e arquivo.],
)

== 1. Tecnologia mais adequada

#table(
  columns: (1.4fr, 1.1fr, 2.2fr),
  fill: zebra,
  table.header([Situação], [Tecnologia], [Justificação]),
  [a) Dados temporários usados pelo processador], [RAM], [É a memória de trabalho do processador e a mais rápida. Como os dados são temporários, não faz mal ser volátil.],
  [b) Base de dados operacional], [NVMe em RAID 10], [É muito rápido e o RAID 10 protege contra a avaria de um disco.],
  [c) Armazenamento de vídeos], [HDD em RAID 5], [Os vídeos ocupam muito espaço e o HDD tem o melhor preço por GB.],
  [d) Cópias de segurança de longo prazo], [Fita magnética], [Muito barata, dura muitos anos e fica guardada offline, fora do alcance de ataques.],
  [e) Informação com acesso muito rápido], [NVMe], [São as mais rápidas da hierarquia de memória.],
)

== 2. Deveria usar apenas uma tecnologia?

Não. Como vimos na hierarquia de memória, existe sempre um compromisso entre custo, capacidade e velocidade: quanto mais rápido, mais caro e com menos espaço. Guardar tudo em NVMe seria caríssimo; guardar tudo em HDD tornaria o sistema lento. O ideal é combinar tecnologias: RAM e NVMe para o que se usa muito, HDD para ficheiros grandes, e fita/cloud para backups e arquivo. Além disso, a regra 3-2-1-1-0 obriga a ter pelo menos dois meios diferentes.

== 3. Porque é que RAID não substitui backup

O RAID protege contra a avaria de um disco, mas não contra apagamento acidental ou ransomware. Se alguém apaga um ficheiro, o RAID apaga-o em todos os discos ao mesmo tempo. Também não protege contra incêndios ou roubo, porque os discos estão todos no mesmo servidor. O backup é uma cópia separada, feita num momento anterior, que permite voltar atrás.

#pagebreak()

= Parte III — Escolha do modelo de dados

#table(
  columns: (1.2fr, 0.8fr, 2.6fr),
  fill: zebra,
  table.header([Situação], [Modelo], [Justificação]),
  [Dados dos estudantes], [Relacional], [Os dados têm sempre a mesma estrutura (número, nome, email, curso, notas) e ficam bem organizados em tabelas, ligadas por chaves (ex.: estudante → projeto). Garante a integridade dos dados.],
  [Sessões temporárias dos utilizadores], [Chave-valor], [Cada sessão é procurada pela sua chave e o acesso é muito rápido. É o uso típico deste modelo (caches e sessões).],
  [Documentos com estruturas muito variáveis], [Documental], [Cada documento pode ter campos diferentes, sem ser preciso um esquema fixo.],
  [Relações entre estudantes, professores e projetos], [Grafo], [As pessoas e projetos são nós e as ligações (orienta, participa, avalia) são arestas. É fácil perceber quem está ligado a quem.],
)

*Seria possível utilizar mais do que um modelo na mesma solução?* Sim. Cada parte do sistema pode usar o modelo que lhe serve melhor: relacional para os dados académicos, chave-valor para as sessões, documental para os documentos e grafo para as relações. A desvantagem é o sistema ficar mais complexo de gerir, porque há mais bases de dados para manter e fazer backup.

#pagebreak()

= Parte IV — Metadados de `relatorio_final_joao.pdf`

#table(
  columns: (1fr, 2fr),
  fill: zebra,
  table.header([Metadado], [O que indica]),
  [Título], [Nome do relatório.],
  [Autor], [Quem escreveu o relatório.],
  [Assunto], [Tema do relatório.],
  [Palavras-chave], [Termos que ajudam a encontrá-lo numa pesquisa.],
  [Projeto a que pertence], [Projeto ao qual o relatório está ligado.],
  [Criado em], [Data de criação.],
  [Modificado em], [Data da última alteração.],
  [Formato], [Tipo de ficheiro.],
  [Versão PDF], [Versão do formato PDF usada.],
  [Tamanho], [Espaço que ocupa.],
  [Software utilizado], [Programa usado para escrever o documento.],
  [Produtor do PDF], [Programa que gerou o PDF.],
  [Número de páginas], [Quantas páginas tem.],
  [Tamanho das páginas], [Dimensão das páginas (ex.: A4).],
)

= Parte V — Plano de backup e recuperação

== 1. Qual é o problema desta afirmação?

A universidade confunde *RAID* com *backup*. O RAID só protege contra a avaria de um disco. Quando o utilizador apagou a pasta, o RAID apagou-a em todos os discos, porque para ele foi uma operação normal. Como não havia um backup separado, não havia de onde recuperar os ficheiros.

== 2 e 3. Estratégia 3-2-1-1-0

#table(
  columns: (0.5fr, 1.2fr, 3fr),
  fill: zebra,
  table.header([Regra], [Significado], [Aplicação na Universidade Alfa]),
  [*3*], [3 cópias dos dados], [Os dados originais no servidor principal, um backup num segundo servidor e uma cópia na cloud.],
  [*2*], [2 meios diferentes], [Discos (servidores) e fita magnética.],
  [*1*], [1 cópia off-site], [A cópia na cloud e as fitas guardadas fora da universidade.],
  [*1*], [1 cópia offline / imutável], [Uma fita semanal desligada da rede, que não pode ser alterada nem apagada por um ataque.],
  [*0*], [0 erros após verificação], [Testar os backups com regularidade, fazendo restauros de teste para confirmar que funcionam.],
)

*Resumo:* backup incremental todos os dias, backup completo todas as semanas (para fita e cloud) e restauros de teste todos os meses.

== 4. Tipos de backup

#table(
  columns: (0.9fr, 1.5fr, 1.2fr, 1.4fr),
  fill: zebra,
  table.header([Tipo], [O que copia], [Vantagem], [Desvantagem]),
  [Completo], [Todos os dados.], [Recuperação mais simples.], [Demora mais e ocupa mais espaço.],
  [Incremental], [Só o que mudou desde o *último backup* (de qualquer tipo).], [Muito rápido e pequeno.], [Para recuperar é preciso o completo e *todos* os incrementais seguintes.],
  [Diferencial], [Tudo o que mudou desde o *último backup completo*.], [Para recuperar basta o completo e o último diferencial.], [Fica maior a cada dia que passa.],
)

== 5. "Um backup que nunca foi testado é apenas uma hipótese de recuperação."

Só temos a certeza de que um backup funciona quando conseguimos recuperar os dados a partir dele. Um backup pode falhar sem ninguém dar conta: a cópia pode estar incompleta, o suporte pode estar danificado ou ninguém saber fazer o restauro. Por isso, como se diz na aula, o backup não testado é uma hipótese, não um plano. É isto que representa o "0" da regra 3-2-1-1-0.

= Parte V (cont.) — Incidente

== 1. Que recursos poderão ter sido comprometidos?

- *Servidor principal e RAID 5:* o RAID não protege contra ransomware, por isso os dados foram encriptados em todos os discos.
- *Segundo servidor:* se estava ligado à rede, é provável que também tenha sido encriptado ou apagado.
- *Cópia na cloud:* pode ter sido apagada se os atacantes obtiveram a palavra-passe de acesso.
- *Fita externa:* é a única que está a salvo, porque está desligada e guardada fora.

== 2. Qual das cópias é mais importante para a recuperação?

A *fita magnética guardada externamente*. Como está offline, os atacantes não lhe conseguem chegar pela rede. Pode não ter os dados mais recentes, mas é a cópia mais segura.

== 3. Que medidas deveriam existir para reduzir o risco?

- Seguir a regra 3-2-1-1-0, com pelo menos uma cópia offline ou imutável.
- Usar palavras-passe diferentes e autenticação de dois fatores para aceder aos backups.
- Manter os sistemas atualizados e ter antivírus.
- Formar os utilizadores para reconhecerem emails falsos (phishing).
- Testar os backups com regularidade.

== 4. Diferenças entre replicação e backup neste cenário

A *replicação* copia os dados para outro local quase de imediato, para o sistema continuar a funcionar se um servidor falhar. O problema é que também copia os dados encriptados pelo ransomware, por isso a réplica fica igualmente estragada. O *backup* guarda uma cópia de um momento anterior. Se estiver separado da rede, como a fita, permite voltar ao estado de antes do ataque.

= Parte VI — Governação dos dados

#table(
  columns: (1.4fr, 1.2fr, 2.4fr),
  fill: zebra,
  table.header([Dado], [Classificação], [Justificação]),
  [Nome do estudante], [Interno], [Dado pessoal, conhecido dentro da universidade, mas não deve ser público.],
  [Número de estudante], [Interno], [Usado nos processos internos da universidade.],
  [Classificação], [Confidencial], [Só o estudante, os professores e os serviços académicos devem ver.],
  [Relatório de projeto], [Confidencial], [Trabalho do estudante que só deve ser visto por quem o avalia (pode tornar-se público depois).],
  [Palavra-passe], [Restrito], [Nunca deve ser vista por ninguém, nem pelos administradores.],
  [Informação médica], [Restrito], [Dado de saúde, uma categoria especial do RGPD que exige proteção reforçada.],
  [Código-fonte de um projeto], [Confidencial], [Trabalho e propriedade intelectual dos estudantes.],
  [Documentação pública], [Público], [Feita para ser divulgada.],
)

== Políticas para três elementos

#table(
  columns: (0.8fr, 1.4fr, 1.4fr, 1.4fr),
  fill: zebra,
  table.header([], [Classificação (nota)], [Informação médica], [Relatório de projeto]),
  [Quem pode aceder], [O estudante, os professores da cadeira e os serviços académicos.], [Só os serviços de apoio ao estudante e o próprio.], [Os autores, o orientador e o júri.],
  [Encriptar?], [Sim.], [Sim, obrigatoriamente.], [Sim.],
  [Manter?], [Sim.], [Só enquanto for necessário.], [Sim.],
  [Durante quanto tempo], [Para sempre (faz parte do percurso académico).], [Apenas enquanto for preciso; depois apagar.], [Cerca de 10 anos.],
  [Como auditar], [Registar quem consultou e quem alterou notas.], [Registar todos os acessos e revê-los com regularidade.], [Registar quem submeteu, alterou e descarregou o relatório.],
)

== Questões sobre os _logs_

#nota[*Nota:* o enunciado não diz a que _logs_ se referem estas perguntas. Seguindo o slide "Privacidade na recuperação" da aula, assume-se que são os *logs de pesquisas* do sistema, ou seja, o registo do que cada utilizador pesquisou e consultou, e quando.]

*1. Que informação sensível pode ser inferida?*
Os logs revelam as *intenções* das pessoas. Por exemplo, um estudante que pesquisa "apoio psicológico", "estatuto de estudante com deficiência" ou "bolsa de ação social" pode revelar problemas de saúde ou dificuldades económicas. Também mostram a que horas cada pessoa trabalha e quem trabalha realmente em cada projeto.

*2. Qual é o problema de armazenar indefinidamente estes logs?*
Vai contra o RGPD, que obriga a guardar os dados só o tempo necessário. Quanto mais tempo se guardam, maior é o prejuízo em caso de fuga de dados. Também podem acabar por ser usados para outros fins, como vigiar estudantes ou professores.

*3. Que medidas poderiam ser aplicadas?*
- *Minimização:* registar apenas o necessário.
- *Controlo de acessos:* só poucas pessoas autorizadas podem ver os logs.
- *Encriptação:* os logs devem ser guardados encriptados.
- *Retenção limitada:* apagar os logs automaticamente ao fim de algum tempo (ex.: 90 dias).
- *Auditoria:* registar quem consulta os logs.

*4. A eliminação do documento original é suficiente?*
Não. A informação pode continuar noutros sítios: *backups*, *réplicas*, *índices de pesquisa*, *metadados*, *logs* e cópias que os utilizadores descarregaram. Como se diz na aula, apagar o documento-fonte e esquecer o índice é um erro clássico. Para apagar de verdade é preciso saber onde estão todas as cópias e apagá-las também, ou deixá-las expirar com a política de retenção dos backups.
