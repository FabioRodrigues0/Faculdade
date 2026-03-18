---
date: 03-03-2026
tags:
  - tipo/conceito
  - contexto/PC
disciplina:
  - contexto/PC
  - contexto/AMP
---
# Operadores de Comparação

### Definição
Operadores que comparam dois valores e retornam um valor booleano (`true` ou `false`).

### Contexto
Também chamados de **operadores relacionais**, são fundamentais para controlo de fluxo (condições, ciclos) e tomada de decisões em programas.

### Operadores Comuns

| Operador | Significado      | Exemplo      | Resultado |
|----------|------------------|--------------|-----------|
| `<`      | Menor que        | `3 < 5`      | `true`    |
| `<=`     | Menor ou igual   | `5 <= 5`     | `true`    |
| `>`      | Maior que        | `3 > 5`      | `false`   |
| `>=`     | Maior ou igual   | `5 >= 3`     | `true`    |
| `==`     | Igual a          | `3 == 3`     | `true`    |
| `!=`     | Diferente de     | `3 != 5`     | `true`    |

### Notas por Linguagem

- **C/Java/JavaScript**: usam `==` para igualdade
- **Python**: usa `==` para igualdade, mas também permite `is` para identidade de objetos
- **JavaScript**: tem `===` (igualdade estrita, compara tipo e valor)

### Relações
- [[operadores_logicos]]
- [[estruturas_de_controlo]]
