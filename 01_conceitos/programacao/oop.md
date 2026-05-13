---
date: "01-03-2026"
tags:
  - tipo/conceito
  - area/programacao
  - conceito/oop
  - contexto/PC
disciplina:
  - PC
---
# OOP (Programação Orientada a Objetos)

### Definição
Paradigma de programação baseado em objetos, onde o contexto de algo é encapsulado num objeto.

### Contexto
Paradigma fundamental em linguagens como Java, C++, Python, C#.

### Explicação
OOP é importante na programação porque quando estamos a tentar dar escale a uma aplicação/projeto a OOP ajuda pensar em conceitos que iram ajudar no mesmo, como a reutilização para não teres repetições de código ao longo do projeto e também para ser mais fácil em caso de alteração não se ter que andar a procura de onde estão a utilizar conceitos parecidos ou iguais, quando e alterada alguma coisa na estrutura.

Alem disso pode-se criar seções especializadas em algo sendo que nem todo o código precisa de saber fazer as coisas se nunca ira utilizar ou não é do seu contexto.

OOP incentiva a se programar dentro de um estilo de forma a seguir estas ideias.

### Propriedades
- **Encapsulamento**: como tinha abordado antes, encapsulamento é o grupar um certo contexto num objeto ou método porque apenas o mesmo precisa de saber como abordar esse contexto. Com isso cria-se estrutura mais coesa porque a informação sobre algo irá estar muito próxima uma da outra, ajudando também a sua organização.

- **Herança**: É um objeto/class recebe uma propriedade de outra sendo que a outra neste contexto será o seu pai em que todas as propriedade do pai são passadas para o filho, quer seja no momento que filho foi criado como as futuras propriedades quando o pai for alterado. Isto ajuda para uma padronização nos teus objetos.

- **Polimorfismo**: É quando apos uma objeto/class receber herança de outro objeto pai, o filho vai ser diferente de outro filho mesmo que ambos sejam uma extensão do pai.

### Exemplos
```java
// Encapsulamento
class Carro {
    private int velocidade;
    
    public void acelerar() {
        velocidade += 10;
    }
}

// Herança
class Animal { }
class Cao extends Animal { }

// Polimorfismo
class Cao extends Animal {
    void falar() { System.out.println("Au au"); }
}
class Gato extends Animal {
    void falar() { System.out.println("Miau"); }
}
```

### Relações
- [[encapsulamento]]
- [[heranca]]
- [[polimorfismo]]
- [[metodo]]
- [[variavel]]
