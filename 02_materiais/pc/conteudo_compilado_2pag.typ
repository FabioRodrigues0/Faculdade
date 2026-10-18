#set page(
  paper: "a4",
  flipped: false,
  margin: (x: 7mm, y: 7mm),
)
#set text(font: "DejaVu Sans", size: 8.35pt)
#set par(leading: 0.28em, spacing: 0.18em, justify: false)
#set list(spacing: 0.08em, indent: 0.7em, body-indent: 0.45em)
#set enum(spacing: 0.08em, indent: 0.7em, body-indent: 0.45em)

#let sec(title, body) = block(
  below: 0.36em,
)[
  #text(size: 9.5pt, weight: "bold", fill: rgb("#1f4e79"))[#title]
  #line(length: 100%, stroke: 0.3pt + rgb("#8aa6bf"))
  #v(0.08em)
  #body
]

#let sub(title) = text(size: 8.35pt, weight: "bold", fill: rgb("#333333"))[#title]
#let k(x) = text(font: "DejaVu Sans Mono", size: 7.35pt, x)
#let cb = box(width: 3.1pt, height: 3.1pt, stroke: 0.35pt)
#let warn(body) = block(
  fill: rgb("#fff7db"),
  inset: 2.8pt,
  radius: 1.4pt,
  stroke: 0.25pt + rgb("#d0a000"),
)[#body]

#columns(2, gutter: 10pt)[
  #sec[UC e Java][
    #sub[Portabilidade.] Código-fonte #k[.java] -> compilador #k[javac] -> bytecode #k[.class] -> JVM específica da plataforma. Ideia: "write once, run anywhere".

    #sub[Conceitos.] Código-fonte: texto do programa. Compilador: traduz código. Interpretador: executa/traduz durante a execução. Bytecode: código intermédio. JVM: interpreta bytecode. JRE: executa. JDK: desenvolve.

    #sub[Edições.] JSE: aplicações gerais. JEE: aplicações cliente-servidor/web. JME: dispositivos móveis/limitados.

    #sub[Características.] Simples; orientada a objetos; interpretada ao nível do bytecode; robusta por garbage collector, exceções e ausência de apontadores explícitos; multithreaded.
  ]

  #sec[Tipos, I/O e Convenções][
    #sub[Tipos primitivos.] Inteiros: #k[byte short int long]. Reais: #k[float double]. Caracteres: #k[char]. Lógico: #k[boolean].

    #sub[Referenciados.] Classes, arrays, interfaces e objetos. #k[String] é classe, não primitivo.

    #sub[Escrita.] #k[System.out.print] escreve sem mudar linha; #k[println] muda linha; #k[printf] permite formatação.

    #sub[Leitura.] Usar #k[java.util.Scanner], criar objeto sobre #k[System.in] e chamar #k[nextInt], #k[nextDouble], #k[nextLine] ou #k[nextLine().charAt(0)].

    #sub[Nomes.] Keywords em minúsculas. Variáveis/métodos/objetos em camelCase. Constantes em maiúsculas. Classes começam por maiúscula.

    #sub[Comentários.] Linha: #k("//"). Bloco: #k("/* ... */").

    #sub[Conversões.] Implícita quando se passa para tipo com maior capacidade. Explícita com cast. Real para inteiro elimina a parte decimal.
  ]

  #sec[Operadores e Decisão][
    #sub[Aritméticos.] #k("+ - * / % ++ --"). Atribuição: #k("= += -= *= /= %="). Relacionais: #k("== != < <= > >="). Lógicos: #k("&& || !").

    #sub[Expressões.] Avaliar por precedência, associatividade e ordem esquerda-direita quando aplicável.

    #sub[Incremento.] #k[++x] altera antes de usar; #k[x++] usa antes de alterar. Isolados dão o mesmo valor final da variável.

    #sub[if/else.] Seleção simples ou composta. Cada #k[else] associa-se ao #k[if] anterior, salvo chavetas.

    #sub[switch.] Variável de seleção: #k[byte short int char String]. #k[case] define alternativa; #k[break] impede continuação; #k[default] é opcional.
  ]

  #colbreak()

  #sec[Ciclos e Métodos][
    #sub[while.] Teste no início; pode executar zero vezes; útil para número de repetições indeterminado.

    #sub[do...while.] Teste no fim; executa pelo menos uma vez.

    #sub[for.] Útil quando o controlo de iterações é conhecido; bom para índices.

    #sub[for each.] Percorre todos os elementos de array/coleção sem manipular índices.

    #sub[Método.] Conjunto de instruções com nome; pode receber parâmetros e devolver valor. Evita repetição, organiza o programa e implementa comportamento.

    #sub[Elementos.] Acesso; #k[static] ou instância; retorno ou #k[void]; nome; parâmetros; corpo; #k[return].

    #sub[Assinatura.] Nome + número, tipos e ordem dos parâmetros. O tipo de retorno não conta.

    #sub[Chamadas.] Mesma classe: nome direto. Método de classe: #k[Classe.metodo]. Método de instância: através de objeto.

    #sub[main.] Ponto de entrada: #k("public static void main(String[] args)").

    #warn[
      Na UC: primitivos passam por valor; arrays/objetos têm alterações observáveis fora do método.
    ]
  ]

  #sec[Arrays, String e Recursividade][
    #sub[Arrays.] Agrupam valores do mesmo tipo em posições sequenciais; dimensão fixa; índices começam em 0; são tipos referenciados; usam #k[new] salvo inicialização direta; têm #k[length].

    #sub[Vetor.] #k[v.length] é a dimensão. Percurso com #k[for] ou #k[for each].

    #sub[Matriz.] #k[m.length] é número de linhas; #k("m[i].length") é número de colunas da linha #k[i]. Acesso com dois índices.

    #sub[String.] Classe de #k[java.lang]; representa cadeias; não confundir com #k[char]. Pode ter literal direto.

    #sub[Comparação.] Não comparar conteúdo de strings com #k[==]. Usar #k[equals] para igualdade de conteúdo. #k[compareTo]: menor que 0, igual a 0 ou maior que 0 conforme ordem alfabética.

    #sub[Recursividade.] Método chama-se a si próprio. Exige condição de paragem. Pode produzir código curto, mas difícil de interpretar.

    #sub[Custo.] Cada chamada consome memória; muitas chamadas podem piorar desempenho. Sem paragem correta pode não terminar.
  ]

  #sec[POO Base][
    #sub[Classe.] Modelo abstrato para criar objetos; tipo de dados abstrato.

    #sub[Objeto.] Instância de classe; junta dados e comportamento.

    #sub[Método.] Implementa operação/comportamento.

    #sub[Objeto possui.] Estado: valores dos atributos. Comportamento: operações. Identidade: distinção face a outros objetos.

    #sub[Abstração.] Representar só as propriedades relevantes do domínio, ignorando detalhes irrelevantes.

    #sub[Encapsulamento.] Agrupar dados e comportamento, escondendo detalhes internos. Normal: atributos #k[private] e métodos públicos.

    #sub[Acesso.] #k[public]: visível a código com acesso ao package. #k[private]: só na própria classe. Omissão: mesmo package.

    #sub[Instância.] Variáveis de instância pertencem a cada objeto. Métodos de instância atuam sobre objeto concreto.

    #sub[Get/Set.] #k[getX()] consulta; #k[setX(...)] altera.
  ]

  #sec[Classes e Membros][
    #sub[Construtores.] Criam objetos; nome igual à classe; sem tipo de retorno; podem coexistir se tiverem assinaturas diferentes. Construtor por defeito existe quando nenhum é definido.

    #sub[this.] Referência para o próprio objeto; distingue atributos de parâmetros; pode chamar outro construtor da mesma classe.

    #sub[static.] Membro pertence à classe e é partilhado por todos os objetos. Métodos/variáveis de classe. Acesso habitual: #k[Classe.membro].

    #sub[final.] Variável constante; método não redefinível; classe sem subclasses.

    #sub[Estrutura comum.] Constantes; variáveis de classe; variáveis de instância; construtores; métodos de acesso; outros métodos.

    #sub[Sobrecarga.] Mesmo nome, assinaturas diferentes. Aplica-se a construtores e métodos. Tem de mudar número, tipo ou ordem dos parâmetros.
  ]

  #sec[Classes Abstratas][
    Classe abstrata não pode ser instanciada e pode conter métodos abstratos.

    #sub[Regras.] Declarada com #k[abstract]. Pode ter métodos abstratos e concretos, variáveis de instância, variáveis/métodos #k[static], construtores e até #k[main].

    #sub[Obrigação.] Subclasse concreta tem de implementar todos os métodos abstratos herdados. Se não implementar, também é abstrata.

    #sub[Limites.] Construtores e métodos de classe não podem ser abstratos. Classe abstrata pode não ter métodos abstratos.
  ]

]

#pagebreak()

#columns(2, gutter: 10pt)[

  #sec[Herança e Polimorfismo][
    #sub[Herança.] Partilha atributos/operações por hierarquia. Permite reuso e especialização. #k[extends]. Em Java, uma superclasse direta; herança simples e transitiva.

    #sub[Termos.] Superclasse: base/pai/genérica. Subclasse: derivada/filha/especializada.

    #sub[Subclasse.] Herda membros; pode ter membros próprios; pode redefinir métodos; chama construtores da superclasse; acede a membros públicos/protegidos.

    #sub[super.] Chama métodos da superclasse ou construtores da superclasse.

    #sub[Privados.] Atributos privados são herdados mas continuam privados; acesso via métodos.

    #sub[Object.] Todas as classes herdam de #k[Object]; métodos como #k[equals], #k[toString], #k[getClass], #k[hashCode], #k[clone].

    #sub[Sobreposição.] Subclasse redefine método herdado mantendo assinatura. Ligada ao polimorfismo em execução.

    #sub[Polimorfismo.] Mesma operação com formas/comportamentos diferentes. Compilação: sobrecarga. Execução: sobreposição e seleção dinâmica.

    #sub[Composição.] "parte de". Herança: "é um".
  ]

  #sec[Interfaces][
    Interface define comportamento comum para classes que podem estar em pontos diferentes da hierarquia.

    #sub[Conteúdo.] Identificador; constantes; métodos abstratos; métodos #k[default] desde Java 8; métodos #k[static].

    #sub[Regras.] Métodos abstratos não precisam de declarar #k[abstract]. Constantes são implicitamente #k[public final static]. Classe usa #k[implements].

    #sub[Multiplicidade.] Uma classe pode implementar várias interfaces. Uma interface pode herdar de várias interfaces com #k[extends].

    #sub[extends/implements.] Quando ambos existem numa classe: primeiro #k[extends], depois #k[implements].

    #sub[Abstrata se faltar.] Se uma classe não implementa todos os métodos abstratos da interface, tem de ser #k[abstract].
  ]

  #sec[Abstrata vs Interface][
    #table(
      columns: (1fr, 1fr),
      inset: 1.5pt,
      stroke: 0.2pt,
      [#strong[Classe abstrata]], [#strong[Interface]],
      [Base comum numa hierarquia.], [Contrato de comportamento comum.],
      [Usada com #k[extends].], [Usada com #k[implements].],
      [Uma superclasse direta.], [Várias interfaces.],
      [Pode ter estado e construtores.], [Constantes e contratos; #k[default]/#k[static].],
      [Não instanciável.], [Não instanciável diretamente.],
    )
  ]

  #sec[Genéricos][
    Tipo genérico é classe ou interface que usa tipos não primitivos como parâmetros. O parâmetro é substituído por tipo concreto na instanciação.

    #sub[Vantagens.] Segurança de tipos; menos casts; reutilização com diferentes tipos.

    #sub[Convenções.] #k[E]: elemento. #k[T]: tipo. #k[K]: chave. #k[N]: número. #k[V]: valor. #k[S/U/V]: genérico.

    #sub[Diamond.] Desde Java 7, #k[<>] permite inferir o tipo no construtor quando o contexto chega.

    #sub[Múltiplos parâmetros.] Classes/interfaces genéricas podem ter mais do que um tipo parâmetro.
  ]

  #sec[Wrapper Classes][
    Classes que correspondem aos tipos primitivos; permitem tratar primitivos como objetos, sobretudo em coleções.

    #table(
      columns: (0.8fr, 1fr, 0.8fr, 1fr),
      inset: 1.2pt,
      stroke: 0.2pt,
      [#k[byte]], [#k[Byte]], [#k[short]], [#k[Short]],
      [#k[int]], [#k[Integer]], [#k[long]], [#k[Long]],
      [#k[float]], [#k[Float]], [#k[double]], [#k[Double]],
      [#k[char]], [#k[Character]], [#k[boolean]], [#k[Boolean]],
    )

    #sub[Boxing.] Primitivo -> wrapper. #sub[Unboxing.] Wrapper -> primitivo. Desde Java 5 podem ser automáticos.
  ]

  #sec[Coleções JCF][
    Java Collections Framework fornece interfaces/classes para guardar e manipular grupos de objetos. Com genéricos, uma coleção fica parametrizada com o tipo dos elementos.

    #sub[Iterable<E>.] Algo percorrível. Define #k[iterator()], que devolve #k[Iterator<E>].

    #sub[Iterator.] #k[next()] devolve o próximo; #k[hasNext()] verifica se há próximo; #k[remove()] remove o último iterado.

    #sub[Collection<E>.] Interface raiz da hierarquia de coleções.

    #sub[List<E>.] Herda de #k[Collection<E>] e #k[Iterable<E>]. Elementos ordenados por posição, índice a partir de 0, inserção em posições, aceita duplicados e #k[null].
  ]

  #sec[Exceções][
    Exceção é situação anormal durante a execução. Sem tratamento, o fluxo normal é interrompido e o programa pode terminar de forma anormal.

    #sub[Objetivo.] Recuperar do erro ou terminar de forma controlada.

    #sub[Origens.] Dados inválidos; ficheiro inexistente; divisão por zero; índice fora dos limites; falha de rede; referência nula.

    #sub[Tipos.] Built-in: bibliotecas Java. User defined: criadas pelo programador.

    #sub[Categorias.] Checked: verificadas pelo compilador. Unchecked: runtime, normalmente erros de programação. Errors: fora do controlo normal.

    #sub[Palavras.] #k[try catch throw throws finally].

    #sub[Regras.] #k[try] precisa de #k[catch] ou #k[finally]. #k[catch] exige #k[try]. #k[finally] é opcional e executa sempre. #k[throw] lança. #k[throws] declara. Nada entre #k[try/catch/finally].

    #sub[Classes próprias.] Herdar de #k[Exception]; criar construtor vazio e construtor com #k[String], chamando #k[super].

    #sub[Métodos.] #k[getMessage], #k[getCause], #k[toString], #k[printStackTrace], #k[getStackTrace], #k[fillInStackTrace].
  ]

  #sec[Exceções Frequentes][
    #k[ArithmeticException]: operação aritmética inválida.

    #k[ArrayIndexOutOfBoundsException]: índice inválido em array.

    #k[ClassNotFoundException]: classe desconhecida.

    #k[FileNotFoundException]: ficheiro inacessível/inexistente.

    #k[IOException]: erro de entrada/saída.

    #k[InterruptedException]: interrupção em threads.

    #k[NoSuchFieldException]: variável inexistente.

    #k[NoSuchMethodException]: método inexistente.

    #k[NullPointerException]: referência nula.

    #k[NumberFormatException]: conversão numérica inválida.

    #k[RuntimeException]: erro em tempo de execução.

    #k[StringIndexOutOfBoundsException]: índice inválido em #k[String].
  ]

  #sec[Armadilhas de Teste][
    #sub[Referência vs objeto.] Declaração de variável de classe cria referência; objeto só com instanciação.

    #sub[Constante.] #k[final]; constante de classe comum: #k[private static final].

    #sub[Divisão inteira.] Se ambos operandos são inteiros, o resultado é inteiro antes de eventual atribuição a #k[double].

    #sub[Método de classe.] É #k[static].

    #sub[Construtores.] Podem coexistir vários, desde que assinaturas difiram.

    #sub[Sobrecarga.] Mesmo nome, assinatura diferente. Não é sobreposição.

    #sub[Herança.] Transitiva; classe Java tem uma superclasse direta.

    #sub[Interface pública.] Conjunto de métodos públicos visíveis no exterior.

    #sub[.class.] Contém bytecode.

    #sub[do...while.] Executa pelo menos uma vez.
  ]

]
