---
date: 10-10-2025
tags:
  - tipo/conceito
  - contexto/AM1
  - area/matematica
  - conceito/assintota
disciplina: AM1
---
# Assíntotas

### Definição
São retas que o gráfico da [[funcao|função]] se aproxima mas nunca toca.

### Contexto
(Em que disciplina ou área surge)

### Explicação / Intuição
(Explicação em linguagem própria)

### Estrutura / Funcionamento

#### Assíntotas Verticais (AV)

**Equação:** $x = a$

**Quando:** Denominador = 0 e Numerador ≠ 0

**Método:**
1. Igualar denominador a zero
2. Verificar se numerador ≠ 0 nesses pontos
3. Confirmar com limites laterais

> [!warning] Se ambos são zero, simplificar primeiro!

---

#### Assíntotas Horizontais (AH)

**Equação:** $y = L$

**Para funções racionais — comparar graus:**

| Caso | Condição          | AH                              |
| ---- | ----------------- | ------------------------------- |
| 1    | grau(N) < grau(D) | $y = 0$                         |
| 2    | grau(N) = grau(D) | $y = \frac{\text{N}}{\text{D}}$ |
| 3    | grau(N) > grau(D) | Não há (verificar oblíqua)      |

---

#### Assíntotas Oblíquas (AO)

**Equação:** $y = mx + b$

**Quando:** Não há AH (grau num = grau den + 1)

**Método:**
$$m = \lim_{x \to \infty} \frac{f(x)}{x}$$
$$b = \lim_{x \to \infty} [f(x) - mx]$$

---

#### Algoritmo Resumido

```
1. VERTICAL:
   - Denominador = 0?
   - Numerador ≠ 0?
   → x = a

2. HORIZONTAL (graus):
   - N < D → y = 0
   - N = D → y = coef/coef
   - N > D → Não há

3. OBLÍQUA (só se N > D):
   - m = lim f(x)/x
   - b = lim [f(x) - mx]
   → y = mx + b
```

### Propriedades / Características
(Lista estruturada)

### Exemplos / Casos de Uso
(1 ou 2 exemplos concretos)

### Relações
- [[funcao|Função]]
