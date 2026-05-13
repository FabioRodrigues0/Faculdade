---
date: 01-03-2026
tags:
  - tipo/conceito
  - area/programacao
  - conceito/metodo
  - contexto/PC
  - contexto/AMP
disciplina:
  - PC
  - AMP
---
# Método
São bloco de código que executão uma tarefa específica, podem receber [[parametro|parâmetros]] e retornar valores.

Como uma das principais funcionalidades da utilização do método ser para isolar ou separar um pedaço de código que essa mesma funcionalidade possa vir a ser utilizada em vários sítios ou ate em vários ficheiros, então e muito como sendo algo crucial o [[oop|OOP]]

Um método pode ter ou não [[parametro|parâmetros]], quando tem são como variáveis normais, mas deste caso tem que ser definidos na criação do método, estes serão [[variavel|variáveis]] internas apenas acessas dentro do método.

Existem dois [[tipos_de_metodos|tipos de métodos]]:
- **Funções**: onde estes que tem que retornar algo, pro vezes dados processados dentro do método.
	- Esse retorno tem que ser explicito qual será o seu tipo na criação do método.
- **Procedimentos**: estes apenas executarão, processão dados mas nunca retornam valores.

### Propriedades
- Tem que ter um nome
- Pode ter parâmetros
- Funções retornam um valor de um tipo específico
- Procedimentos não retornam valores (void)
- Exemplo:
```java
	// Função - retorna um valor
	int soma(int a, int b) {
	    return a + b;
	}
	
	// Procedimento - não retorna valor
	void mostrarMensagem(String msg) {
	    System.out.println(msg);
	}
```
- Duas funções podem ter mesmo nome porque o que defini a sua identidade é o nome mais os parâmetros, isso quer dizer os tipos e ordem deles.
- Exemplo:
```java
	String nome_metodo(String teste){
	};
	
	String nome_metodo(String teste, int num){
	}
```

### Relações
- [[variavel]]
- [[parametro]]
- [[oop]]
- [[tipos_de_metodos]]
- [[passagem_de_parametros]]
