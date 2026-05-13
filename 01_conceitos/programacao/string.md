---
date: 02-03-2026
tags:
  - tipo/conceito
disciplina:
  - contexto/AMP
  - contexto/PC
---
# String

### Definição

Uma **String** é uma sequência de caracteres. Dentro dos [[tipo_primitivo|tipos primitivos]] existe o `char` que representa uma única letra — a String é essencialmente uma lista de `char`.

### Contexto

Programação — manipulação de texto em qualquer linguagem.

### Explicação

No contexto fora da programação, uma String é simplesmente uma frase ou texto. Em Java, `String` é uma **classe** (tipo não primitivo), não um tipo primitivo, apesar de ter sintaxe especial que a faz parecer primitiva.

> [!info] Imutabilidade
> Em Java, Strings são **imutáveis** — uma vez criadas, não podem ser alteradas. Operações que "modificam" uma String na verdade criam uma nova.

### Propriedades

- Declarada entre **aspas duplas** `"texto"`
- É um **tipo não primitivo** (classe)
- **Imutável** — não pode ser alterada após criação
- Pode ser concatenada com o operador `+`
- Tem vários métodos úteis: `length()`, `charAt()`, `substring()`, `toUpperCase()`, etc.

### Exemplos

```java
String nome = "João";
String apelido = "Silva";
String nomeCompleto = nome + " " + apelido;  // "João Silva"

int tamanho = nome.length();                  // 4
char primeira = nome.charAt(0);               // 'J'
String maiusculas = nome.toUpperCase();       // "JOÃO"
```

**Diferença entre String e char:**
```java
char letra = 'A';         // aspas simples, um único caractere
String texto = "A";       // aspas duplas, String com um caractere
```

### Relações

- [[tipo_primitivo]]
- [[variavel]]
