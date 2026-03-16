---
date: 01-03-2026
tags:
  - tipo/conceito
disciplina:
  - contexto/PC
  - contexto/AMP
---
# Parâmetro

### Definição

Um **parâmetro** é a variável declarada na assinatura de uma função ou método que irá receber um valor quando a função for chamada.

### Contexto

Programação — definição de funções e métodos em qualquer linguagem.

### Explicação

Você **parametriza** a sua função com informações que virão posteriormente. Os parâmetros definem o **contrato** da função — o que ela espera receber.

> [!important] Distinção importante
> Parâmetros são **declarados** na definição da função. O que se **passa** na chamada são [[argumento|argumentos]].

### Propriedades

- Parâmetros são sempre **nomeados** (o nome da variável é o nome do parâmetro)
- Podem aceitar **listas variáveis** de dados (varargs)
- Podem ser marcados como sendo obrigatórios ou não.
- Não há relação 1:1 obrigatória com [[argumento|argumentos]]

### Exemplos

```java
void func1(int i, boolean flag) { // 'i' e 'flag' são parâmetros
    // execução
}

// 'lista' é um parâmetro que apesar de estar identificado como sendo int é uma lista de int os '...' indicam que que pode aceitar varios. 
void func2(int... lista) { 
    // execução
}
```

- `i` é um parâmetro do tipo `int`
- `flag` é um parâmetro do tipo `boolean`
- `lista` é um parâmetro que aceita um número variável de [[argumento|argumentos]]

### Relações

- [[argumento]] - O valor concreto passado ao parâmetro na chamada
- [[metodo]] - Onde os parâmetros são declarados
- [[passagem_de_parametros]] - Como os valores são transferidos (valor vs referência)
- [[variavel]] - Parâmetros são variáveis locais do método
