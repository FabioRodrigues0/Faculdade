---
tags:
  - contexto/PC
  - area/programacao
  - linguagem/java
---

# Programação e Computadores — Conteúdo compilado

> [!info]
> Compilação dos materiais em `02_materiais/pc`, excluindo exemplos, exercícios e projetos. O foco é a matéria teórica e a sintaxe essencial para estudo.

## Unidade curricular

**Programação e Computadores (PC)** trabalha a resolução computacional de problemas através de algoritmos e da sua concretização em programas, recorrendo sobretudo a Java e Python, com programação estruturada e programação orientada a objetos.

Conteúdos centrais:

- Desenvolvimento de projetos em Java.
- Desenvolvimento de projetos em Python.
- Programação orientada a objetos em Java e Python.
- Utilização de ambientes integrados de desenvolvimento.

## Java

Java foi oficialmente anunciada em 1995 pela Sun Microsystems, numa equipa liderada por James Gosling. A Sun foi adquirida pela Oracle em 2010.

A ideia associada a Java é:

> [!note]
> **Write once, run anywhere**: escrever código uma vez e reutilizá-lo em diferentes ambientes.

### Portabilidade

Os programas Java não são compilados diretamente para código nativo da plataforma. O processo é:

1. O programador escreve código-fonte em ficheiros `.java`.
2. O compilador `javac` traduz o código-fonte para **bytecode**.
3. O bytecode fica em ficheiros `.class`.
4. A **JVM** executa o bytecode na plataforma concreta.

Conceitos importantes:

- **Código-fonte**: texto do programa escrito numa linguagem de programação.
- **Compilador**: traduz código-fonte para uma forma executável ou intermédia.
- **Interpretador**: traduz e executa instruções durante a execução.
- **Bytecode**: código intermédio gerado a partir do código-fonte Java.
- **JVM**: Java Virtual Machine; interpreta o bytecode.
- **JRE**: Java Runtime Environment; necessário para executar aplicações Java.
- **JDK**: Java Development Kit; necessário para desenvolver aplicações Java.

### Edições Java

- **JSE / Java Standard Edition**: aplicações de uso geral em computadores pessoais ou workstations.
- **JEE / Java Enterprise Edition**: aplicações cliente-servidor, redes, intranets, Internet e serviços web.
- **JME / Java Micro Edition**: aplicações para dispositivos móveis ou ambientes limitados.

### Características principais

- **Simples**: sintaxe próxima de C/C++, mas sem alguns aspetos mais problemáticos, como apontadores explícitos.
- **Orientada a objetos**: construída para suportar o paradigma OO.
- **Interpretada ao nível do bytecode**: a JVM interpreta o bytecode, aumentando a portabilidade.
- **Robusta**: ausência de apontadores explícitos, garbage collector e mecanismo de exceções.
- **Multithreaded**: permite execução simultânea de vários fluxos de execução.

## Conceitos iniciais de POO

- **Classe**: modelo abstrato para criação de objetos. Pode ser entendida como um tipo de dados abstrato.
- **Objeto**: instância de uma classe; representa uma entidade com dados e comportamento.
- **Método**: subprograma que implementa uma ação ou operação.

Um objeto possui:

- **Estado**: valores dos seus atributos.
- **Comportamento**: operações que podem examinar ou alterar o estado.
- **Identidade**: distinção relativamente a outros objetos, mesmo que tenham valores iguais.

## Tipos de dados em Java

### Tipos primitivos

| Categoria | Tipos Java |
|---|---|
| Inteiros | `byte`, `short`, `int`, `long` |
| Reais | `float`, `double` |
| Caracteres | `char` |
| Lógicos | `boolean` |

### Tipos não primitivos

- Classes, arrays, interfaces e outros tipos referenciados.
- `String` é uma classe, não um tipo primitivo, embora muitas vezes seja usada de forma parecida com tipos primitivos.

## Entrada e saída

### Escrita no ecrã

- `System.out.print(...)`: escreve sem mudar de linha.
- `System.out.println(...)`: escreve e muda de linha.
- `System.out.printf(...)`: escreve com formatação.

### Leitura do teclado

Para ler dados do teclado usa-se normalmente a classe `Scanner`.

Passos:

1. Importar `java.util.Scanner`.
2. Criar um objeto associado a `System.in`.
3. Chamar o método adequado ao tipo a ler.

Métodos frequentes:

- `nextInt()`: lê um inteiro.
- `nextDouble()`: lê um número real.
- `nextLine()`: lê uma linha de texto.
- `nextLine().charAt(0)`: permite obter o primeiro carácter de uma linha.

## Convenções, comentários e palavras reservadas

### Convenções de nomes

| Elemento | Convenção |
|---|---|
| Palavras reservadas | minúsculas |
| Variáveis | minúsculas; camelCase quando têm várias palavras |
| Constantes | maiúsculas |
| Métodos | semelhante às variáveis |
| Classes | começam por maiúscula |
| Objetos | semelhante às variáveis |

### Comentários

- Comentário de linha: `// ...`
- Comentário de várias linhas: `/* ... */`

## Conversão de tipos

A conversão pode ser:

- **Implícita**: automática, quando se passa de um tipo com menor capacidade para outro com maior capacidade.
- **Explícita**: feita com cast, quando a conversão não é automática.

> [!important]
> Ao converter de um tipo real para um tipo inteiro, a parte decimal é eliminada.

## Operadores

### Aritméticos

Incluem operadores como:

- `+`
- `-`
- `*`
- `/`
- `%`
- `++`
- `--`

### Atribuição

Incluem:

- `=`
- `+=`
- `-=`
- `*=`
- `/=`
- `%=`

### Relacionais

Incluem:

- `==`
- `!=`
- `<`
- `<=`
- `>`
- `>=`

### Lógicos

- `&&`: conjunção lógica.
- `||`: disjunção lógica.
- `!`: negação lógica.

### Precedência e associatividade

As expressões são avaliadas tendo em conta:

- ordem de precedência dos operadores;
- associatividade entre operadores com a mesma precedência;
- avaliação habitual da esquerda para a direita quando aplicável.

### Incremento e decremento

- Prefixado: `++x` ou `--x`; altera a variável antes de a usar na expressão.
- Pós-fixado: `x++` ou `x--`; usa a variável na expressão e altera-a depois.

Quando usados isoladamente, prefixado e pós-fixado produzem o mesmo valor final na variável.

## Instruções condicionais

### Seleção simples

Usa `if` para executar uma instrução apenas se a condição for verdadeira.

### Seleção composta

Usa `if ... else` para escolher entre duas alternativas.

### Encadeamento

É possível encadear vários `if ... else`.

> [!warning]
> Cada `else` associa-se ao `if` imediatamente anterior, salvo quando as chavetas impõem outra estrutura.

### Múltipla escolha

Usa `switch` para selecionar entre vários casos.

Características:

- A variável de seleção pode ser de tipos como `byte`, `short`, `int`, `char` ou `String`.
- Cada `case` representa uma alternativa.
- `break` evita que a execução continue para os casos seguintes.
- `default` é opcional.

## Instruções cíclicas

As instruções cíclicas permitem executar repetidamente um conjunto de instruções sob controlo de uma condição.

### `while`

- Testa a condição no início.
- Pode executar zero vezes.
- Adequado quando não se sabe antecipadamente o número de repetições.

### `do ... while`

- Testa a condição no fim.
- Executa pelo menos uma vez.
- Também adequado para repetições de número indeterminado.

### `for`

- Adequado para repetições em que o número de iterações é conhecido ou facilmente controlado.
- Pode ser usado para percorrer arrays por índice.

### `for each`

Permite percorrer todos os elementos de uma coleção ou array sem manipular diretamente índices.

## Métodos

Um método é um conjunto de instruções identificado por um nome. Pode receber dados de entrada, devolver um valor ou apenas executar uma ação.

Usos principais:

- evitar repetição de instruções;
- aplicar decomposição algorítmica;
- organizar o programa;
- implementar comportamento em POO.

### Elementos de um método

- **Nível de acesso**: `public`, `private` ou outro aplicável.
- **Tipo de método**: método de classe (`static`) ou método de instância.
- **Valor de retorno**: tipo devolvido ou `void`.
- **Nome**: identificador do método.
- **Lista de parâmetros**: tipos e nomes dos parâmetros formais.
- **Corpo**: instruções delimitadas por chavetas.
- **`return`**: usado quando o método devolve um valor.

### Assinatura

A assinatura de um método é formada por:

- nome do método;
- número de parâmetros;
- tipo dos parâmetros;
- ordem dos parâmetros.

> [!important]
> O tipo de retorno não faz parte da assinatura do método.

### Chamada de métodos

Há três casos típicos:

- Método chamado dentro da mesma classe: usa-se diretamente o nome do método.
- Método de classe noutra classe: usa-se `NomeDaClasse.nomeDoMetodo(...)`.
- Método de instância noutra classe: chama-se através de um objeto.

### Método `main`

O método `main` é o ponto de entrada habitual de uma aplicação Java.

Características:

- é `public`;
- é `static`;
- não devolve valor (`void`);
- recebe um array de `String` como parâmetro.

### Passagem de parâmetros

Nos materiais da UC, a distinção aparece assim:

- **Tipos primitivos**: passados por valor; alterações aos parâmetros formais não afetam os parâmetros reais.
- **Tipos referenciados**: comportam-se como passagem por referência; alterações ao objeto ou array podem ser observadas fora do método.

> [!note]
> Para efeitos de teste da UC, é importante reter que tipos primitivos não são alterados no chamador por alterações feitas ao parâmetro formal, enquanto arrays e objetos podem sofrer alterações observáveis.

## Arrays

Arrays são variáveis indexadas que agrupam valores do mesmo tipo em posições sequenciais de memória.

Características:

- têm dimensão fixa;
- os índices começam em `0`;
- podem ser vetores, matrizes ou estruturas com mais dimensões;
- são tipos referenciados;
- são criados com `new`, salvo inicializações diretas;
- têm a variável `length`.

### Vetores

Num vetor:

- `v.length` representa a dimensão do vetor;
- cada posição é acedida por índice;
- pode ser percorrido com `for` ou `for each`.

### Matrizes

Numa matriz:

- `m.length` representa o número de linhas;
- `m[i].length` representa o número de colunas da linha `i`;
- cada posição é acedida por dois índices;
- pode ser percorrida com ciclos encadeados.

## Classe `String`

`String` está definida no package `java.lang`, que é importado automaticamente.

Características:

- não é tipo primitivo;
- representa cadeias de caracteres;
- possui métodos próprios;
- pode ser declarada com `new`, mas também por atribuição direta de um literal;
- não deve ser confundida com `char`, que armazena um único carácter.

### Comparação de strings

Não se devem comparar conteúdos de strings com operadores relacionais como `==`, `<` ou `>`.

Métodos relevantes:

- `equals(...)`: devolve `true` se os conteúdos forem iguais.
- `compareTo(...)`: devolve:
  - valor menor que `0` se a primeira string for alfabeticamente menor;
  - `0` se forem iguais;
  - valor maior que `0` se a primeira string for alfabeticamente maior.

## Recursividade

Um algoritmo recursivo é definido à custa de si próprio. Em Java, a recursividade aparece através de métodos que chamam a si próprios.

Características:

- normalmente resulta em poucas linhas de código;
- pode ser elegante, mas nem sempre é fácil de interpretar;
- usa chamadas recursivas em vez de ciclos explícitos;
- exige uma condição de paragem;
- pode ser usada em funções ou procedimentos.

### Condição de paragem

A condição de paragem determina quando o método deixa de se chamar a si próprio.

> [!warning]
> Sem condição de paragem correta, a recursividade pode nunca terminar ou consumir demasiada memória.

### Desempenho

Cada chamada de método consome recursos para guardar o estado da execução. Muitas chamadas recursivas podem provocar:

- maior consumo de memória;
- pior desempenho do que uma solução iterativa;
- maior risco de erro se a condição de paragem estiver mal definida.

## Programação Orientada a Objetos

Conceitos fundamentais:

- objeto;
- classe;
- abstração;
- encapsulamento;
- herança;
- polimorfismo.

Uma linguagem orientada a objetos deve suportar estes conceitos.

## Abstração

Abstração consiste em representar apenas as propriedades relevantes de uma entidade no domínio do problema, ignorando detalhes que não interessam.

Uma classe é uma abstração porque descreve uma família de objetos com a mesma estrutura de dados e comportamento.

## Encapsulamento

Encapsulamento consiste em agrupar dados e comportamento dentro de um objeto, escondendo detalhes internos e expondo apenas operações controladas.

Em Java, é habitual:

- declarar atributos como `private`;
- disponibilizar métodos públicos para consultar ou alterar valores;
- controlar o acesso através de níveis de visibilidade.

### Níveis de acesso

- `public`: acessível a partir de código com acesso ao package onde a classe está definida.
- `private`: acessível apenas dentro da própria classe.
- Por omissão: acessível dentro do mesmo package.

### Atributos e métodos de instância

- **Variáveis de instância**: atributos próprios de cada objeto.
- **Métodos de instância**: operações executadas sobre um objeto concreto.

### Getters e setters

- **Getter**: método interrogador; devolve o valor de um atributo.
- **Setter**: método modificador; altera o valor de um atributo.

Regra comum:

- para um atributo `x`, usar `getX()` e `setX(...)`.

## Construtores

Construtores são métodos especiais usados para criar objetos.

Características:

- têm o mesmo nome da classe;
- não têm tipo de retorno, nem mesmo `void`;
- são chamados durante a instanciação;
- podem existir vários construtores na mesma classe, desde que tenham assinaturas diferentes;
- uma classe possui um construtor por defeito quando nenhum é definido explicitamente.

## `this`

`this` é uma referência para o próprio objeto.

Usos:

- distinguir atributos de parâmetros com o mesmo nome;
- chamar outro construtor da mesma classe.

## Membros `static`

Um membro `static` pertence à classe e é partilhado por todos os objetos dessa classe.

Inclui:

- variáveis de classe;
- métodos de classe.

O acesso habitual é feito através do nome da classe.

> [!important]
> Um método de classe não depende de uma instância concreta. Um método de instância é chamado através de um objeto.

## Membros `final`

`final` indica que o valor ou comportamento não pode ser alterado em certos contextos.

Usos principais:

- variáveis `final`: constantes;
- métodos `final`: não podem ser redefinidos;
- classes `final`: não podem ter subclasses.

## Estrutura típica de uma classe

Uma classe pode conter:

- constantes;
- variáveis de classe (`static`);
- variáveis de instância;
- construtores;
- métodos de acesso a variáveis de classe;
- métodos de acesso a variáveis de instância;
- outros métodos de instância.

## Sobrecarga

Sobrecarga (*overloading*) é a possibilidade de existirem, na mesma classe, vários métodos com o mesmo nome mas assinaturas diferentes.

Aplica-se a:

- construtores;
- métodos comuns.

> [!important]
> Para haver sobrecarga, tem de mudar a assinatura: número, tipo ou ordem dos parâmetros.

## Herança

Herança é a partilha de atributos e operações entre classes através de uma hierarquia.

Objetivos:

- reutilizar código;
- especializar classes genéricas;
- organizar relações entre tipos.

Termos:

- **Superclasse**: classe base, classe pai ou classe genérica.
- **Subclasse**: classe derivada, classe filha ou classe especializada.

Em Java:

- usa-se `extends`;
- uma classe só pode ter uma superclasse direta;
- a herança de classes é simples;
- a herança é transitiva.

### Efeitos da herança

Uma subclasse:

- herda atributos e métodos da superclasse;
- pode ter atributos e métodos próprios;
- pode redefinir métodos herdados;
- pode chamar construtores da superclasse;
- pode aceder a membros públicos ou protegidos herdados.

### `super`

`super` pode ser usado:

- como referência para chamar métodos da superclasse;
- como chamada de construtor da superclasse dentro de um construtor da subclasse.

### Membros privados herdados

As variáveis de instância privadas são herdadas, mas continuam privadas. Para lhes aceder a partir da subclasse, usa-se normalmente métodos de acesso.

### Classe `Object`

Todas as classes Java herdam, direta ou indiretamente, da classe `Object`.

Métodos relevantes herdados de `Object` incluem:

- `equals()`;
- `clone()`;
- `toString()`;
- `getClass()`;
- `hashCode()`.

## Sobreposição

Sobreposição (*overriding*) ocorre quando uma subclasse redefine um método herdado, mantendo a assinatura.

Características:

- acontece numa relação de herança;
- permite comportamento diferente em subclasses;
- está ligada ao polimorfismo em tempo de execução.

## Polimorfismo

Polimorfismo é a capacidade de uma operação, objeto, variável ou método assumir várias formas.

Em POO, significa que a mesma operação pode ter comportamentos diferentes em classes diferentes.

### Polimorfismo em tempo de compilação

Associado à sobrecarga de métodos.

O compilador decide qual método chamar com base na assinatura.

### Polimorfismo em tempo de execução

Associado à sobreposição de métodos.

A escolha do método depende do tipo real do objeto em execução.

Isto permite que uma referência de uma superclasse aponte para objetos das suas subclasses.

## Composição e herança

- **Herança** representa uma relação “é um”.
- **Composição** representa uma relação “parte de”.

> [!warning]
> Não se deve confundir composição com herança. Uma classe deve herdar de outra quando a relação conceptual for de especialização.

## Classes abstratas

Uma classe abstrata é uma classe que não pode ser instanciada e que pode conter métodos abstratos.

Características:

- é declarada com `abstract`;
- pode ter métodos abstratos e métodos concretos;
- pode ter variáveis de instância;
- pode ter variáveis e métodos de classe;
- pode ter construtores;
- pode conter `main`;
- não pode ser instanciada;
- construtores e métodos de classe não podem ser abstratos.

Uma subclasse concreta tem de implementar todos os métodos abstratos herdados. Se não o fizer, também tem de ser abstrata.

> [!note]
> Uma classe abstrata pode não ter métodos abstratos, mas continua a não poder ser instanciada se for declarada `abstract`.

## Interfaces

Uma interface permite definir um comportamento comum para classes que podem estar em pontos diferentes da hierarquia.

Uma interface pode conter:

- identificador;
- constantes;
- declarações de métodos abstratos;
- métodos concretos `default` a partir de Java 8;
- métodos `static`.

Características:

- as interfaces são normalmente públicas;
- os métodos abstratos não precisam de declarar explicitamente `abstract`;
- constantes em interfaces são implicitamente `public`, `final` e `static`;
- uma classe implementa interfaces com `implements`;
- uma classe pode implementar várias interfaces;
- interfaces podem herdar de várias interfaces com `extends`;
- se uma classe não implementar todos os métodos abstratos herdados de uma interface, tem de ser declarada abstrata.

### Ordem de declaração

Quando uma classe herda de uma superclasse e implementa interfaces, a ordem é:

1. `extends`
2. `implements`

## Interfaces vs classes abstratas

| Aspeto | Classe abstrata | Interface |
|---|---|---|
| Instanciação | Não pode ser instanciada | Não pode ser instanciada diretamente |
| Métodos concretos | Pode ter | Pode ter `default` e `static` |
| Herança | Uma classe só pode herdar de uma superclasse | Uma interface pode herdar de várias interfaces |
| Implementação por classes | Via `extends` | Via `implements` |
| Uso típico | Base comum numa hierarquia | Contrato de comportamento comum |

## Tipos genéricos

Um tipo genérico é uma classe ou interface que usa tipos de dados não primitivos como parâmetros.

Os parâmetros de tipo são substituídos por tipos concretos quando o tipo genérico é instanciado.

Vantagens:

- aumentam segurança de tipos;
- reduzem necessidade de casts explícitos;
- permitem reutilizar classes e interfaces com diferentes tipos.

### Convenções de nomes

| Letra | Significado |
|---|---|
| `E` | Elemento, comum em coleções |
| `T` | Tipo |
| `K` | Chave |
| `N` | Número |
| `V` | Valor |
| `S`, `U`, `V` | Uso genérico |

### Diamond operator

A partir de Java 7, é possível usar `<>` no construtor quando o compilador consegue inferir o tipo.

O par `<>` é conhecido como **diamond operator**.

## Wrapper classes

Wrapper classes são classes que correspondem aos tipos primitivos.

Servem para usar valores primitivos como objetos, o que é especialmente útil em coleções.

| Tipo primitivo | Wrapper class |
|---|---|
| `byte` | `Byte` |
| `short` | `Short` |
| `int` | `Integer` |
| `long` | `Long` |
| `float` | `Float` |
| `double` | `Double` |
| `char` | `Character` |
| `boolean` | `Boolean` |

### Boxing e unboxing

- **Boxing**: converter um tipo primitivo para a respetiva wrapper class.
- **Unboxing**: converter uma wrapper class para o respetivo tipo primitivo.
- Desde Java 5, boxing e unboxing podem ser automáticos.

## Java Collections Framework

O Java Collections Framework fornece interfaces e classes para guardar e manipular grupos de objetos.

Antes dos tipos genéricos, as coleções guardavam elementos como `Object`, o que permitia misturar tipos mas obrigava a casts e reduzia segurança.

Com genéricos, uma coleção pode ser parametrizada com o tipo dos seus elementos.

### `Iterable<E>`

Representa algo que pode ser percorrido com um iterador.

Define `iterator()`, que devolve um `Iterator<E>`.

Métodos típicos de `Iterator<E>`:

- `next()`: devolve o elemento seguinte.
- `hasNext()`: indica se ainda existem elementos.
- `remove()`: remove o último elemento iterado.

### `Collection<E>`

Interface raiz da hierarquia de coleções.

Define comportamento comum a coleções de objetos.

### `List<E>`

Herda de `Collection<E>` e `Iterable<E>`.

Características:

- elementos têm ordem;
- cada elemento tem índice iniciado em `0`;
- permite inserir elementos em posições concretas;
- pode conter duplicados;
- pode conter `null`.

## Exceções

Uma exceção é uma situação anormal que ocorre durante a execução de um programa.

Quando uma exceção não é tratada:

- o fluxo normal é interrompido;
- o programa pode terminar de forma anormal.

O tratamento de exceções permite tentar recuperar ou terminar de forma controlada.

### Origens comuns

- dados inválidos introduzidos pelo utilizador;
- ficheiro inexistente;
- divisão por zero;
- índice fora dos limites de um array;
- falha de rede;
- referência nula.

### Tipos de exceções

- **Built-in exceptions**: exceções pré-definidas nas bibliotecas Java.
- **User defined exceptions**: exceções criadas pelo programador.

### Exceções pré-definidas frequentes

- `ArithmeticException`
- `ArrayIndexOutOfBoundsException`
- `ClassNotFoundException`
- `FileNotFoundException`
- `IOException`
- `InterruptedException`
- `NoSuchFieldException`
- `NoSuchMethodException`
- `NullPointerException`
- `NumberFormatException`
- `RuntimeException`
- `StringIndexOutOfBoundsException`

### Categorias

- **Checked exceptions**: verificadas pelo compilador; têm de ser tratadas ou declaradas.
- **Unchecked exceptions**: ocorrem em tempo de execução; normalmente ligadas a erros de programação.
- **Errors**: problemas fora do controlo normal do programador ou utilizador.

### Tratamento

Palavras reservadas:

- `try`
- `catch`
- `throw`
- `throws`
- `finally`

Regras:

- um bloco `try` pode ter um ou mais `catch`;
- um `try` precisa de pelo menos um `catch` ou um `finally`;
- `catch` não existe sem `try`;
- `finally` é opcional;
- `finally` executa quer ocorra exceção quer não;
- `throw` lança uma exceção;
- `throws` declara exceções que um método pode lançar e não trata localmente;
- não pode haver outro código entre `try`, `catch` e `finally`.

### Exceções criadas pelo programador

Uma exceção criada pelo programador deve herdar de `Exception`.

Normalmente define:

- construtor sem parâmetros;
- construtor com uma `String` para a mensagem;
- chamada aos construtores da superclasse.

### Métodos relevantes de `Exception`

- `getMessage()`: devolve a mensagem detalhada.
- `getCause()`: devolve a causa da exceção.
- `toString()`: devolve representação textual da exceção.
- `printStackTrace()`: imprime a pilha de chamadas.
- `getStackTrace()`: devolve a pilha de chamadas.
- `fillInStackTrace()`: preenche a pilha de chamadas atual.

## Checklist de estudo

- [ ] Distinguir código-fonte, bytecode, JVM, JRE e JDK.
- [ ] Saber os tipos primitivos e reconhecer `String` como classe.
- [ ] Aplicar convenções de nomes.
- [ ] Interpretar casts, operadores e precedência.
- [ ] Distinguir `++x` de `x++`.
- [ ] Reconhecer `if`, `switch`, `while`, `do...while`, `for` e `for each`.
- [ ] Saber a estrutura e assinatura de um método.
- [ ] Distinguir método de classe de método de instância.
- [ ] Saber como funciona a passagem de parâmetros no contexto da UC.
- [ ] Manipular arrays, matrizes e `length`.
- [ ] Comparar strings com `equals()` e `compareTo()`.
- [ ] Identificar condição de paragem em recursividade.
- [ ] Distinguir classe, objeto, atributo, método e construtor.
- [ ] Explicar encapsulamento, getters e setters.
- [ ] Distinguir `static`, `final`, `this` e `super`.
- [ ] Distinguir sobrecarga de sobreposição.
- [ ] Explicar herança, polimorfismo e composição.
- [ ] Saber quando usar classe abstrata ou interface.
- [ ] Reconhecer genéricos, wrapper classes e coleções.
- [ ] Identificar tipos e tratamento básico de exceções.
