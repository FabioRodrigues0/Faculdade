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
# Operações Lógicas em Java

### Definição
Operações lógicas permitem combinar ou inverter condições booleanas, retornando `true` ou `false`.

### Contexto
Utilizadas em estruturas de controlo como `if`, `while`, `for` e `switch` para definir condições compostas.

### Operadores Lógicos

| Operador | Nome | Descrição |
|----------|------|-----------|
| `&&` | AND (E) | Verdadeiro se ambas condições forem verdadeiras |
| `\|\|` | OR (OU) | Verdadeiro se pelo menos uma condição for verdadeira |
| `!` | NOT (NÃO) | Inverte o valor lógico |

### Tabela de Verdade

![[LinguagemJava (2).pdf#page=10&rect=137,75,736,494|LinguagemJava (2), p.10]]

### Exemplos

```java
int idade = 20;
boolean temCartao = true;

// AND - ambas condições devem ser verdadeiras
if (idade >= 18 && temCartao) {
    System.out.println("Pode entrar");
}

// OR - pelo menos uma condição deve ser verdadeira
if (idade < 18 || !temCartao) {
    System.out.println("Acesso restrito");
}

// NOT - inverte a condição
if (!temCartao) {
    System.out.println("Precisa de cartão");
}
```

### Avaliação de Curto-Circuito (Short-Circuit)
- `&&`: Se a primeira condição for `false`, a segunda não é avaliada
- `||`: Se a primeira condição for `true`, a segunda não é avaliada

```java
// Evita NullPointerException usando curto-circuito
if (texto != null && texto.length() > 0) {
    // seguro: texto.length() só é chamado se texto != null
}
```

### Precedência
1. `!` (maior precedência)
2. `&&`
3. `||` (menor precedência)

> [!tip] Dica
> Usa parênteses para tornar a ordem de avaliação explícita e melhorar a legibilidade.

### Relações
- [[condicional]]
- [[ciclos]]
- [[switch_case]]
