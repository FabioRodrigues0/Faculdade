---
date: 03-03-2026
tags:
  - tipo/conceito
  - contexto/PC
disciplina:
  - contexto/PC
  - contexto/AMP
---
# Operadores Lógicos

### Definição
Operadores que combinam ou modificam expressões booleanas, retornando um novo valor booleano.

### Contexto
Usados para criar condições compostas, permitindo avaliar múltiplas condições numa única expressão.

### Operadores Principais

| Operação  | C/Java/JS | Python | Descrição                              |
| --------- | --------- | ------ | -------------------------------------- |
| E (AND)   | `&&`      | `and`  | `true` se **ambos** forem `true`       |
| OU (OR)   | `\|\|`    | `or`   | `true` se **pelo menos um** for `true` |
| NÃO (NOT) | `!`       | `not`  | Inverte o valor booleano               |

### Tabelas de Verdade

**AND (`&&` / `and`)**

| A   | B   | A AND B |
| --- | --- | ------- |
| T   | T   | T       |
| T   | F   | F       |
| F   | T   | F       |
| F   | F   | F       |

**OR (`||` / `or`)**

| A   | B   | A OR B |
| --- | --- | ------ |
| T   | T   | T      |
| T   | F   | T      |
| F   | T   | T      |
| F   | F   | F      |

**NOT (`!` / `not`)**

| A   | NOT A |
| --- | ----- |
| T   | F     |
| F   | T     |

### Exemplos

```c
// C/Java
if (idade >= 18 && temCarteira) {
    // pode conduzir
}

if (chovendo || frio) {
    // levar casaco
}
```

```python
# Python
if idade >= 18 and tem_carteira:
    # pode conduzir

if not inscrito:
    # fazer inscrição
```

### Relações
- [[operadores_de_comparacao]]
- [[estruturas_de_controlo]]
- [[algebra_booleana]]
