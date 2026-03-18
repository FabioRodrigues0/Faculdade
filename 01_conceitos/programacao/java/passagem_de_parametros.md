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
# Passagem de Parâmetros em Java

### Definição
A passagem de [[parametro|parâmetros]] determina como os dados são transferidos para um [[metodo]] quando este é invocado.

### Contexto
Em Java, todos os parâmetros são tecnicamente passados **por valor**, mas o comportamento difere entre tipos primitivos e tipos de referência (objetos/arrays).

### Passagem por Valor (Tipos Primitivos)
- O valor é **copiado** para o parâmetro do método
- Passam a existir **duas cópias** em memória: a original e a do método
- Alterações no parâmetro dentro do método **não afetam** a variável original

```java
public static void duplicar(int x) {
    x = x * 2;  // altera apenas a cópia local
}

public static void main(String[] args) {
    int numero = 5;
    duplicar(numero);
    System.out.println(numero);  // continua a ser 5
}
```

### Passagem por Referência (Objetos e Arrays)
- O que é passado é a **referência** (endereço de memória) do objeto
- Funciona de forma semelhante aos pointers em C
- Alterações no objeto dentro do método **afetam** o objeto original

```java
public static void modificarArray(int[] lista) {
    lista[0] = 999;  // altera o array original
}

public static void main(String[] args) {
    int[] numeros = {1, 2, 3};
    modificarArray(numeros);
    System.out.println(numeros[0]);  // imprime 999
}
```

> [!warning] Atenção
> Se tentares imprimir um array diretamente com `System.out.println(lista)`, obterás o endereço de memória em vez do conteúdo, porque estás a imprimir a referência.

### Comparação

| Tipo | Passagem | Efeito de Alterações |
|------|----------|---------------------|
| Primitivos (`int`, `double`, `char`, etc.) | Por valor (cópia) | Não afeta original |
| Objetos e Arrays | Por referência | Afeta original |

### Propriedades
- Em Java, **sempre** se passa por valor, mas para objetos o valor é a referência
- Arrays são objetos em Java, logo são passados por referência
- Strings são imutáveis, mesmo sendo objetos

### Relações
- [[metodo]]
- [[parametro]]
- [[variavel]]
- [[tipos_de_metodos]]
