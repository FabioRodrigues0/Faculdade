%%cb:1 c:1%%
# Aula — 23/02/2026
%%/cb%%

%%cb:1.1 c:2%%
## Java — Introdução
- A linguagem Java foi anunciada em 1995 na Sun World Conference.
- Objetivo inicial: programar dispositivos eletrônicos (torradeiras, agendas, etc.) — daí correr dentro da JVM.
- Diferença entre JSE, JEE, JME

%%/cb%%

%%cb:1.2 c:2%%
## Conceitos Base
- **Class** — modelo abstrato para criação de objetos.
- **Objeto** — representa a unidade única, tem identidade.
- **Método** — subprograma (função ou procedimento).

%%/cb%%

%%cb:1.3 c:2%%
## Avaliação
| Tipo | Projeto Prático | Trabalho Prático (Final) | Prova Escrita | Assiduidade |
| ---- | --------------- | ------------------------ | ------------- | ----------- |
| Frequência | 30% | 30% | 30% | 10% |
| Exame | — | 30% | 70% | — |

- Prova Escrita: 25 de junho de 2026
- Recurso: 21 de julho de 2026

%%/cb%%

%%cb:2 c:1%%
# Aula — 24/02/2026
%%/cb%%

%%cb:2.1 c:2%%
## Operadores e Tipos
- Operador ternário
- `switch/case`
- Diferentes tipos numéricos e as suas capacidades de armazenamento
- Várias formas de escrever no ecrã e ler do mesmo

%%/cb%%

%%cb:2.2 c:2%%
## Ficha de Trabalho
Ficha para habituação com Java: ifs, operações matemáticas, `package Math`, `import`. Foram também utilizados novos métodos e estruturas do Java 25.

%%/cb%%

%%cb:3 c:1%%
# Aula — 02/03/2026
%%/cb%%

%%cb:3.1 c:2%%
## Switch/Case
Java tem uma versão antiga e uma versão nova de `switch/case`. Os IDEs tendem a dar warnings sobre a versão antiga e sugerem a nova.

%%/cb%%

%%cb:3.2 c:2%%
## Operações Lógicas
Abordadas as operações lógicas e as suas prioridades. Realizados vários exercícios.

%%/cb%%

%%cb:4 c:1%%
# Aula — 03/03/2026
%%/cb%%

%%cb:4.1 c:2%%
## Projeto 1
Enunciado do [[projeto_1]]:
- Máquina calculadora com as operações: somar, subtrair, multiplicar, dividir e potências.
- Decisão com Tiago: a conta é escrita toda seguida (como se fosse escrita normalmente), e o programa extrai os números e operações.

%%/cb%%

%%cb:5 c:1%%
# Aula — 09/03/2026
%%/cb%%

%%cb:5.1 c:2%%
## Tipos de Métodos
Existem dois tipos de métodos:
- **Predefinidos**
- **Definidos pelo utilizador:**
  - *Instance methods* — ligados a um objeto, ex: `"".length()`
  - *Static* — chamados com o nome da classe, ex: `Math.pow()`
  - *Private* — apenas utilizados internamente por outros métodos

> Métodos criados devem ser `static`.

%%/cb%%

%%cb:5.2 c:2%%
## Passagem de Parâmetros
- **Por valor** — é copiado; existem dois valores em memória.
- **Por referência** — estão ligados (como ponteiros em C); alterar um altera o outro.
  - Arrays e objetos são passados por referência por omissão.

%%/cb%%

%%cb:5.3 c:2%%
## Ciclos
Abordados os vários tipos de ciclos e a sua estrutura.

%%/cb%%

%%cb:6 c:1%%
# Aula — 10/03/2026
%%/cb%%

%%cb:6.1 c:2%%
## JavaFX
Introdução ao JavaFX para interfaces gráficas.

Projeto 1 terminado. Iniciado o [[projeto_2]]: sistema para receber e listar dados de alunos.

%%/cb%%

%%cb:7 c:1%%
# Aula — 16/03/2026
%%/cb%%

%%cb:7.1 c:2%%
## Arrays
- Arrays são sempre criados com `new`, ex: `new int[i]`
- Classes devem ser iniciadas com `new`; se não forem, não podem ser utilizadas depois
- `String` é um caso especial — não requer `new` obrigatório
- **Construtor** — é quem cria o objeto

%%/cb%%

%%cb:7.2 c:2%%
## String
Abordados os métodos mais utilizados da classe `String` e as suas possíveis utilizações.

%%/cb%%

%%cb:8 c:1%%
# Aula — 17/03/2026
%%/cb%%

%%cb:8.1 c:2%%
Apresentado o [[projeto_2]] e iniciado o [[projeto_3]].
%%/cb%%

%%cb:9 c:1%%
# Aula — 23/03/2026
%%/cb%%

%%cb:9.1 c:2%%
## Recursividade
Introdução à recursividade em Java.

%%/cb%%

%%cb:10 c:1%%
# Aula — 24/03/2026
%%/cb%%

%%cb:11 c:1%%
# Aula - 07/04/2026
%%/cb%%

%%cb:12 c:1%%
# Aula - 13/04/2026
%%/cb%%

%%cb:13 c:1%%
# Aula - 14/04/2026
%%/cb%%

%%cb:14 c:1%%
# Aula - 20/04/2026
%%/cb%%

%%cb:15 c:1%%
# Aula - 21/04/2026
%%/cb%%

%%cb:16 c:1%%
# Aula - 27/04/2026
%%/cb%%

%%cb:16.1 c:2%%
## Herança
%%/cb%%

%%cb:16.1.1 c:3%%
### noutras linguagens a dita como sendo classe base
%%/cb%%

%%cb:16.1.2 c:3%%
### existe varios tipos de heranças
%%/cb%%

%%cb:16.1.2.1 c:4%%
#### tipo
-singles
  -multilevel
  -single

%%/cb%%

%%cb:16.1.3 c:3%%
### exemplo
de herança hibrida, pode ser um veiculos

%%/cb%%

%%cb:16.1.3.1 c:4%%
#### em java multi heranças não é possivel então, no caso de heranças hibridas não é possivel
%%/cb%%

%%cb:16.1.4 c:3%%
### final
classes:
 - com a notação `final` não podem ter subclasses

metodo:
 - não podem ser override

%%/cb%%

%%cb:16.3 c:2%%
## Polimorfismo
%%/cb%%

%%cb:16.3.1 c:3%%
### Em tempo de compilação
corrido na compilação, onde o metódo e chamado em compile porque já se sabe dos valores que nele precisa

%%/cb%%

%%cb:16.3.2 c:3%%
### Em tempo de execução
corrido me tempo de execução, normalmente porque depende do utiliador dar valores

%%/cb%%

%%cb:16.4 c:2%%
## Composição
%%/cb%%

%%cb:16.4.1 c:3%%
Diferente de Herança
%%/cb%%

%%cb:16.4.2 c:3%%
### Exemplo
onde a classe pertence mas não herança
Pessoa
- Mao
- Cabeca
- Pernas


Turma
- Aluno

%%/cb%%

%%cb:16.2 c:2%%
## Trabalho final
deverá ter todos os conceitos dados ate agora

%%/cb%%