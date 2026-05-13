---
date: 01-03-2026
tags:
  - tipo/conceito
  - contexto/PC
  - contexto/AMP
disciplina:
  - AMP
  - PC
---
# Argumento

### Definição

Um **argumento** é o valor concreto que se passa a uma função quando esta é chamada. Este valor é recebido pelo [[parametro|parâmetro]] correspondente.

### Contexto

Programação — chamada de funções e métodos em qualquer linguagem.

### Explicação

Você **passa argumentos** e recebe argumentos **em parâmetros**. Você **argumenta** com o que deseja executar uma função devidamente parametrizada.

> [!important] Distinção importante
> Argumentos são os **valores passados** na chamada. Os [[parametro|parâmetros]] são as variáveis que os **recebem**.

### Propriedades

- Podem originar de **variáveis**, **literais** ou **expressões**
- Não existe necessariamente relação 1:1 com [[parametro|parâmetros]] (parâmetros opcionais, variádicos)
- Podem ser **posicionais** ou **nomeados**

### Exemplos

```java
void func3(boolean x, boolean y) {
    int z = 0;
    func1(1, true);                // 2 argumentos (literais)
    func1(z, x && y);              // 2 argumentos (variável e expressão)
    func2(1, 2, 3);                // 3 argumentos para 1 parâmetro variádico
}
```

> [!note] Nota
> Java não suporta argumentos nomeados nem parâmetros com valores por defeito (ao contrário de C# ou Python).

### Relações

- [[parametro]] - A variável que recebe o argumento
- [[metodo]] - Onde os argumentos são passados na chamada
- [[passagem_de_parametros]] - Como os argumentos são transferidos (valor vs referência)
