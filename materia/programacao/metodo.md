---
date: 01-03-2026
tags:
  - tipo/conceito
  - programacao
  - fundamentos
disciplina:
  - contexto/PC
  - contexto/AMP
---
# Método

### Definição
Bloco de código que executa uma tarefa específica, podendo receber [[parametro|parâmetros]] e retornar valores.

### Contexto
Conceito fundamental em programação, especialmente em [[oop|OOP]].

### Explicação
Podem ter ou não [[parametro|parâmetros]], estes serão [[variavel|variáveis]] internas apenas acessas dentro do método.
[[parametro|Parâmetros]] tem que ser definidos na criação do método.

Existem dois [[tipos_de_metodos|tipos de métodos]]:
- **Funções**: onde estes que tem que retornar algo, pro vezes dados processados dentro do método.
	- Esse retorno tem que ser explicito qual será o seu tipo na criação do método.
- **Procedimentos**: estes apenas executarão, processão dados mas nunca retornam valores.

### Propriedades
- Tem um nome (identificador)
- Pode ter parâmetros (0 ou mais)
- Funções retornam um valor de um tipo específico
- Procedimentos não retornam valores (void)

### Exemplos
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

### Relações
- [[variavel]]
- [[parametro]]
- [[oop]]
- [[tipos_de_metodos]] - Instance, Static e Private methods em Java
- [[passagem_de_parametros]] - Passagem por valor vs referência
