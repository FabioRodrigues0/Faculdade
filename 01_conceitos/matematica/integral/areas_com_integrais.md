---
date: 25-02-2026
tags:
  - tipo/conceito
  - contexto/AM1
  - area/matematica
  - conceito/integral
disciplina: AM1
---
# Areas com Integrais

### Definição
Calculo de areas delimitadas por curvas usando [[integral|integrais]] definidos. A area e sempre um valor **positivo**.

### Contexto
Aplicacao pratica do calculo integral em AM1/AM2.

### Explicacao
O integral definido calcula a "area com sinal" entre uma curva e o eixo $x$. Para obter a area geometrica (sempre positiva), e preciso considerar o sinal da funcao em cada intervalo.

### Funcionamento

#### Tipos de problemas

| Tipo | Metodo |
|------|--------|
| Curva e eixo $x$ | Ver [[area_entre_curva_e_eixo]] |
| Duas curvas | Ver [[area_entre_duas_curvas]] |

#### Algoritmo geral

1. **Determinar limites:** zeros ($f(x) = 0$) ou intersecoes ($f(x) = g(x)$)
2. **Identificar sinal/posicao:** qual funcao esta por cima
3. **Calcular:** $\int_a^b [\text{superior} - \text{inferior}] \, dx$
4. **Verificar:** resultado deve ser $\geq 0$

### Propriedades

> [!warning] Area vs Integral
> - **Integral:** pode ser negativo (area com sinal)
> - **Area:** sempre positiva (valor absoluto)

> [!danger] Erros comuns
> | Erro | Correto |
> |------|---------|
> | Esquecer de encontrar intersecoes | Resolver $f = g$ primeiro |
> | Integrar $f - g$ quando $g > f$ | Verificar qual esta por cima |
> | Area negativa | Area e sempre $\geq 0$ |

### Exemplos
Ver exemplos detalhados em:
- [[area_entre_curva_e_eixo]]
- [[area_entre_duas_curvas]]

### Relacoes
- [[integral]]
- [[funcao]]
- [[area_entre_curva_e_eixo]]
- [[area_entre_duas_curvas]]
