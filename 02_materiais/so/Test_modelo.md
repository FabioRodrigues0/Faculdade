# Sistemas Operativos — Avaliação Contínua Teste I
**ISPGAYA** | Ano letivo 2025/2026 | Licenciatura em Engenharia Informática  
1º Semestre | Abril de 2026 | Docente(s): Tiago Soares da Costa

---

## Componente Teórica
**Duração:** 45 minutos | **Sem Consulta**  
**Cotação:** Grupo I: 5 valores; Grupo II: 3 valores; Grupo III: 2 valores

---

## GRUPO I

Para cada uma das questões de escolha múltipla abaixo indicadas, selecione somente uma opção de resposta. A seleção de uma opção considerada incorreta não será alvo de penalização da classificação deste momento de avaliação.

**1. Nas licenças open-source, o que é obrigatório para redistribuições?** [0.5 valor]

- [ ] Compensação financeira baseada no número de utilizadores finais
- [ ] Manutenção da propriedade intelectual restrita a entidades comerciais
- [ ] Distribuição sob condições equivalentes de licenciamento aberto
- [ ] Autorização formal documentada do criador original

**2. Qual a principal limitação dos pipes em UNIX/Linux?** [0.5 valor]

- [ ] Capacidade restrita a transferências inferiores a 4KB por operação
- [ ] Restrição de uso entre processos derivados da mesma bifurcação
- [ ] Manutenção permanente dos descritores até reinicialização
- [ ] Funcionamento simultâneo de leitura/escrita em ambas direções

**3. Em GPL, que requisito é aplicável a ficheiros binários compilados?** [0.5 valor]

- [ ] Registo obrigatório num repositório público
- [ ] Distribuição acompanhada do código-fonte correspondente
- [ ] Pagamento de 5% das receitas ao autor original
- [ ] Notificação prévia por email aos contribuidores

---

**4. Na arquitetura de um SO, qual a principal função de um Scheduler?** [0.5 valor]

- [ ] Gerir a tradução de nomes de domínio para endereços IP
- [ ] Controlar o acesso físico aos setores de um disco rígido
- [ ] Determinar qual o processo que deve utilizar o CPU
- [ ] Verificar a integridade das licenças de software instaladas

**5. Num Pipe na linha de comandos, qual o fluxo da informação enviada?** [0.5 valor]

- [ ] Ambos os comandos partilham a mesma zona de memória RAM
- [ ] Saída do 1º comando utilizada como entrada do 2º comando
- [ ] 1º comando deve terminar antes da execução do 2º comando
- [ ] Apenas ficheiros de texto podem ser enviados através de pipes

**6. Qual destas tarefas NÃO é responsabilidade direta do Kernel do SO?** [0.5 valor]

- [ ] Gestão de chamadas de sistema (System calls)
- [ ] Interface Gráfica do Utilizador (GUI)
- [ ] Gestão de interrupções de hardware
- [ ] Gestão de memória RAM

**7. Qual a função do sinal SIGCHLD?** [0.5 valor]

- [ ] Notificar o processo Pai que o processo Filho terminou/parou.
- [ ] Indicar ao sistema para apagar os processos temporários.
- [ ] Forçar o encerramento sincronizado de todos os processos Filhos
- [ ] Reiniciar a execução de um processo que foi pausado

---

**8. Qual a principal diferença entre as chamadas de sistema dup() e dup2()?** [0.5 valor]

- [ ] dup2() especifica novo descritor, dup escolhe de modo automático
- [ ] dup2() utilizado para sockets de rede, dup() para Pipes
- [ ] dup2() cria cópia física do ficheiro no disco, dup() cria apenas um atalho
- [ ] dup() duplica a totalidade do processo, dup2() duplica apenas o ficheiro

**9. O que acontece se um processo Pai terminar sem realizar a chamada wait() para um processo Filho que já concluiu a execução?** [0.5 valor]

- [ ] Processo filho continua a executar indefinidamente
- [ ] Processo fica no estado "Zombie" e é adotado pelo processo init
- [ ] SO encerra de imediato por motivos de segurança
- [ ] O ficheiro executável do processo Filho é apagado do disco

**10. Na criação de Pipes em Linux, quantos descritores são devolvidos?** [0.5 valor]

- [ ] Dois: um para leitura e outro para escrita
- [ ] Quatro: dois para dados e dois para controlo de erros
- [ ] Um: utilizado para leitura e escrita
- [ ] Nenhum: pipes comunicam diretamente através dos registos

---

## GRUPO II

Indique se as seguintes afirmações são verdadeiras ou falsas e **justifique em qualquer uma destas situações.**

**a)** O licenciamento open-source de um SO permite modificações ilimitadas no código-fonte por qualquer utilizador, sem restrições de redistribuição. [0.5 valor]

**b)** Licenças de volume (volume licensing) para SO empresariais exigem ativação individual por máquina, similar às licenças retail. [0.5 valor]

**c)** Daemons são processos do sistema que executam tarefas em segundo plano, como o systemd no Linux, e não fazem parte do núcleo do SO. [0.5 valor]

**d)** Em C, a função pipe() cria um pipe que só pode ser utilizado entre processos pai-filho relacionados por fork(). [0.5 valor]

**e)** O sinal SIGKILL pode ser ignorado ou capturado por um processo através de um handler personalizado. [0.5 valor]

**f)** Um processo em estado zombie consome recursos de CPU e memória até ser terminado pelo seu processo pai via wait(). [0.5 valor]

---

## GRUPO III

**1)** Discute quais as diferenças e implicações legais e técnicas da utilização de um SO proprietário (p.ex: Windows) comparativamente a um SO open-source (p.ex: Linux) numa organização com 500 colaboradores. Forneça exemplos de custos, diferenciação no suporte e potenciais riscos de auditoria de licenças. [1 valor]

**2)** Explique como o gestor de processos de um SO interage com os componentes de memória e E/S para efetuar a gestão dos estados de processos. Inclua exemplos de transições de estado e discuta o impacto na escalabilidade do sistema. [1 valor]

---

## Componente Prática
**Duração:** 1h15 hora | **Com Consulta**  
**Cotação:** Grupo IV: 10 valores

---

## GRUPO IV

**1)** Implemente um programa em C que seja responsável pela criação de dois processos. O Processo Filho será o "trabalhador" que irá executar uma tarefa infinitamente. O Processo Pai será o "monitor", que verificará se o Processo Filho ainda se encontra ativo. Pretende-se que sejam utilizados Sinais para verificação do estado e fim de execução do programa. [3 valores]

### Requisitos:

**Manipulação de Sinais:**

- Filho deve capturar o sinal SIGUSR1. Quando receber este sinal, deve imprimir: "Filho: Recebi um 'ping' do meu pai! Estou vivo."
- Filho deve ignorar o sinal SIGINT (Ctrl+C), imprimindo: "Filho: Tentaste matar-me com Ctrl+C? Não funcionou!"
- Filho só deverá terminar caso receba um sinal SIGTERM.

**Processo Pai:**

- A cada 3 segundos, Pai deve enviar um sinal SIGUSR1 ao Filho para verificar se este responde (utilizando a função kill()).
- Após enviar 3 "pings", o Pai deverá enviar um SIGTERM para terminar o Filho.
- Pai deverá esperar que Filho termine (wait()) para encerrar o programa.

---

**2)** Implemente em C um programa que simule o comportamento do seguinte comando do terminal: [3 valores]
$$
	\text{cat ficheiro.txt | wc-w}
$$
A execução deste comando no terminal irá efetuar as seguintes operações: 1) ler um ficheiro de texto; 2) enviar o conteúdo através de um pipe para um Processo Filho; 3) contar quantas palavras o texto contém.

O programa que irá implementar em C deverá replicar programaticamente esta cadeia de procedimentos, utilizando para isso os mecanismos existentes em UNIX.

### Requisitos:

**Processo Pai:**

- Deve abrir um ficheiro de texto (ex: dados.txt).
- Deve criar um Pipe Unidirecional.
- Deve criar um Processo Filho usando fork().
- O Pai lê o conteúdo do ficheiro e escreve-o no pipe.
- Deve imprimir o resultado no terminal.
- **Importante:** O Pai deve fechar as extremidades do pipe que não utiliza.

**Processo Filho:**

- Deve ler os dados vindos do pipe.
- Deve implementar lógica de contagem de palavras (separadas por espaços, tabs ou \n).
- **Importante:** O Filho deve fechar as extremidades do pipe que não utiliza.

---

**3)** Deve desenvolver um programa em linguagem C que crie 1 Processo-Pai e 3 Processos-Filhos. Os 3 Processos Filho estarão interligados por 2 Pipes, devendo o último processo escrever diretamente num ficheiro físico, manipulando para isso os descritores de sistema. [4 valores]

### Estrutura dos Pipes:

- Pipe A: Liga o Filho 1 (Leitor) ao Filho 2 (Filtro).
- Pipe B: Liga o Filho 2 (Filtro) ao Filho 3 (Ordenador).

### Função dos Filhos:

- **Filho 1 (cat):** Abre o ficheiro entrada.txt e escreve o seu conteúdo no Pipe A.
- **Filho 2 (grep):** Lê do Pipe A, filtra apenas as linhas que contêm uma palavra específica e escreve no Pipe B.
- **Filho 3 (sort):** Lê do Pipe B, ordena as linhas alfabeticamente e redireciona a sua saída para um novo ficheiro chamado saida.txt.