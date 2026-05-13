---
date: 19-02-2026
tags:
  - tipo/conceito
  - contexto/AM1
  - area/matematica
  - conceito/integral
disciplina: AM1
---
# Substituição

### Definição
Utilizar quando existe uma possível função dentro de uma [[funcao|função]], como:
- $\int f(g(x)) \, dx$

### Contexto
(Em que disciplina ou área surge)

### Explicação / Intuição

Diferente da [[integracao_por_partes|Integração por partes]] aqui a ordem é importante a de fora e sempre $f(x)$ e a de dentro é a $g(x)$.

Por vezes a [[integral|integral]] imediata não é visível à primeira, podendo-se multiplicar e dividir para obter a [[derivada|derivada]] interna.
**Exemplo**:
- Se na derivada de $g(x)$ existe uma constante $k$, essa constante pode passar para fora da integral
- Ao fazer isso, deve-se dividir por $k$ para compensar — assim, se derivares o resultado, voltas ao original

### Estrutura / Funcionamento

#### Formula para Integrais:
$$\boxed{\int f(g(x)) \cdot g'(x) \, dx = F(g(x)) + C}$$

#### Formula para Derivadas:
Em derivadas é diferente, faz-se o produto da [[derivada|derivada]] de $f$ com o $g$ não ser alterado multiplicado pela [[derivada|derivada]] de $g$
$$f(g(x)) = F'(g(x)) \cdot g'(x)$$

### Propriedades / Características

Em outros casos onde se pode aplicar a Substituição e quando $\dfrac{f'(x)}{f(x)}$, que neste caso especifico o resultado é sempre:
 $$\int \frac{f'(x)}{f(x)} \, dx = \ln|f(x)| + C$$

### Exemplos / Casos de Uso
(1 ou 2 exemplos concretos)

### Relações
- [[funcao|Função]]
- [[integral|Integral]]
- [[derivada|Derivada]]
- [[integracao_por_partes|Integração por Partes]]
