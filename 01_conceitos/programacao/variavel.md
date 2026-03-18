---
date: 01-03-2026
tags:
  - tipo/conceito
  - area/programacao
  - conceito/variavel
  - contexto/PC
  - contexto/AMP
disciplina:
  - PC
  - AMP
---
# Variável

### Definição
Espaço de memória onde são guardados valores durante a execução de um programa.

### Contexto
Conceito fundamental em todas as linguagens de programação.

### Explicação
Pode-se dizer que são caixotes onde serão guardados valores.
- Certas linguagens obrigam a definir o tipo de quais tipo de valores irá aceitar na sua criação outras linguagens não obrigam a ser definido isso na criação

Uma variável pode ser do [[tipo_primitivo|tipo primitiva]] e não primitiva.
- Tipo não primitiva são classes que foram criadas quer seja pelo user ou pelos devs da linguagem.
- Tipo de uma não primitiva bastante conhecida: [[String]]

### Propriedades
- Tem um nome (identificador)
	- Não pode conter espaços, pro vezes em nomes grandes usa-se o estilo snake case que e separar por " _ " ou em camel case que  é separado com uma letra maiúscula.
	- Não pode começar por um numero.
	- Existe varias palavras reservadas em cada linguagem essas também não podem ser utilizadas como variáveis.
- Tem um tipo (primitivo ou não primitivo)
- Varias deixam meteres algo como "var" como sendo o tipo isso significa que o tipo de dados irá ser o tipo de dados que for tentado ser inserido.
- Guarda um valor

### Exemplos

**Nomes válidos:**
```java
int idade = 25;           // variável primitiva
String nome = "João";     // variável não primitiva
int _contador = 0;        // pode começar com underscore
int minhaIdade = 30;      // camelCase
int minha_idade = 30;     // snake_case
```

**Nomes inválidos:**
```java
int 1numero = 10;         // não pode começar por número
int meu nome = 5;         // não pode conter espaços
int class = 1;            // 'class' é palavra reservada
int int = 2;              // 'int' é palavra reservada
int minha-var = 3;        // não pode conter hífen
```

### Relações
- [[tipo_primitivo]]
- [[metodo]]
- [[parametro]]
