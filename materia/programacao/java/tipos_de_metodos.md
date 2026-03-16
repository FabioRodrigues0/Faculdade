---
date: 15-03-2026
tags:
  - tipo/conceito
  - area/programacao
  - linguagem/java
  - contexto/PC
disciplina:
  - PC
---
# Tipos de Métodos em Java

### Definição
Em Java, os [[metodo|métodos]] podem ser classificados em duas grandes categorias: **métodos predefinidos** (da linguagem/bibliotecas) e **métodos definidos pelo utilizador**.

### Contexto
Os métodos definidos pelo utilizador podem ser de vários tipos, dependendo da sua visibilidade e forma de invocação.

### Tipos de Métodos Definidos pelo Utilizador

#### Instance Methods (Métodos de Instância)
- Estão interligados a um **objeto** específico
- Requerem a criação de uma instância da classe para serem invocados
- Acedem aos atributos e outros métodos da instância

```java
String texto = "Hello";
int tamanho = texto.length(); // length() é um instance method da classe String
```

#### Static Methods (Métodos Estáticos)
- Pertencem à **classe** e não a uma instância
- Invocados usando o nome da classe, não necessitam de objeto
- Não podem aceder a variáveis de instância diretamente
- Métodos criados pelo utilizador devem ser `static` quando chamados a partir do `main()`

```java
double resultado = Math.pow(2, 3); // pow() é um static method da classe Math
```

#### Private Methods (Métodos Privados)
- Visibilidade restrita ao interior da classe
- Apenas podem ser chamados por outros métodos da mesma classe
- Utilizados para encapsulamento e organização interna do código

```java
public class Calculadora {
    private int validarNumero(int n) {
        // lógica de validação interna
        return n;
    }
    
    public int calcular(int a, int b) {
        a = validarNumero(a); // chamado internamente
        return a + b;
    }
}
```

### Propriedades
| Tipo | Invocação | Acesso a Instância | Palavra-chave |
|------|-----------|-------------------|---------------|
| Instance | `objeto.metodo()` | Sim | (nenhuma) |
| Static | `Classe.metodo()` | Não | `static` |
| Private | Interno | Depende | `private` |

### Relações
- [[metodo]]
- [[passagem_de_parametros]]
- [[oop]]
- [[classe]]
