---
title: "Relatório 3"
author:
  - "Fábio Rodrigues"
  - "Rodrigo Ribeiro"
  - "Vasco Almeida"
date: "24 março 2026"
institution: "Instituto Superior Politécnico Gaya"
course: "Engenharia Informática"

documentclass: report
lang: pt
fontsize: 12pt
geometry: "margin=2.5cm"
header-includes:
  - \usepackage{graphicx}
  - \usepackage{fancyhdr}
  - \usepackage{setspace}
  - \usepackage{titling}
  - \onehalfspacing
include-before:
  - \input{capa.tex}
toc: true
numbersections: true
---

## Objetivo

O objetivo deste relatório é explorar uma aplicação prática do conceito de derivadas parciais em contextos computacionais, concretamente na área de _Machine Learning_. Pretende-se relacionar a interpretação matemática das derivadas parciais com situações reais de otimização de modelos, ilustrando como este conceito sustenta algoritmos fundamentais como o gradiente descendente.

---

## 1. Contexto da Aplicação

**Área:** Engenharia Informática / _Machine Learning_

Em _Machine Learning_, o treino de um modelo consiste essencialmente em minimizar uma **função de custo** (ou função de erro), que mede o desempenho do modelo em função dos seus parâmetros. Esta minimização é, na sua essência, um problema de otimização multivariável.

O algoritmo mais utilizado para este fim é o **gradiente descendente**, que utiliza as derivadas parciais da função de custo para guiar iterativamente os parâmetros na direção de menor erro. Sem derivadas parciais, seria impossível treinar eficientemente modelos com múltiplos parâmetros — incluindo redes neuronais com milhões de pesos.

A função estudada neste relatório pode ser interpretada como uma **função de custo simplificada com dois parâmetros**, onde $x$ e $y$ representam, por exemplo, dois pesos ajustáveis de uma rede neuronal.

---

## 2. Definição da Função

**Função escolhida:**

$$f(x, y) = x^2 + xy + y^2 + e^x$$

**Significado das variáveis:**

|Variável|Interpretação no contexto de ML|
|---|---|
|$x$|Primeiro parâmetro do modelo (peso $w_1$)|
|$y$|Segundo parâmetro do modelo (peso $w_2$)|
|$f(x, y)$|Valor do erro/custo associado ao par de parâmetros $(x, y)$|

**Domínio natural:**

$$D_f = \mathbb{R}^2$$

A função está definida para todos os pares reais $(x, y)$: os termos polinomiais $x^2$, $xy$, $y^2$ são definidos em $\mathbb{R}$, e a exponencial $e^x$ é definida para todo o $x \in \mathbb{R}$. Não existem restrições de domínio.

---

## 3. Cálculo das Derivadas Parciais

### 3.1 Derivada Parcial em relação a $x$

$$\frac{\partial f}{\partial x} = \frac{\partial}{\partial x}\left(x^2 + xy + y^2 + e^x\right) = 2x + y + e^x$$

### 3.2 Derivada Parcial em relação a $y$

$$\frac{\partial f}{\partial y} = \frac{\partial}{\partial y}\left(x^2 + xy + y^2 + e^x\right) = 2y + x$$

### 3.3 Vetor Gradiente

O gradiente de $f$ é o vetor que reúne as duas derivadas parciais:

$$\nabla f(x, y) = \left(\frac{\partial f}{\partial x},\ \frac{\partial f}{\partial y}\right) = \left(2x + y + e^x,\ x + 2y\right)$$

**Avaliação no ponto $(1, 2)$:**

$$\frac{\partial f}{\partial x}(1, 2) = 2(1) + 2 + e^1 = 4 + e \approx 6{,}7183$$

$$\frac{\partial f}{\partial y}(1, 2) = 1 + 2(2) = 5$$

$$\nabla f(1, 2) \approx (6{,}7183,\ 5)$$

---

## 4. Interpretação

### 4.1 Significado de $\dfrac{\partial f}{\partial x} = 2x + y + e^x$

Esta derivada mede a **taxa de variação do custo quando o parâmetro $x$ é alterado**, mantendo $y$ fixo. O termo $e^x$ torna esta sensibilidade crescente para valores positivos de $x$: pequenas alterações em $x$ provocam variações cada vez maiores no custo. Isto significa que o modelo é mais sensível ao parâmetro $x$ quando este assume valores elevados, o que pode dificultar a convergência do treino nessa região.

### 4.2 Significado de $\dfrac{\partial f}{\partial y} = 2y + x$

Esta derivada mede a **taxa de variação do custo em relação ao parâmetro $y$**. Ao contrário de $\frac{\partial f}{\partial x}$, é uma função linear em $x$ e $y$, conferindo um comportamento mais previsível e estável. A sensibilidade ao parâmetro $y$ cresce linearmente — o que é uma propriedade desejável em contextos de otimização.

### 4.3 Aplicação ao Gradiente Descendente

No algoritmo de gradiente descendente, os parâmetros são atualizados iterativamente segundo:

$$x_{n+1} = x_n - \alpha \cdot \frac{\partial f}{\partial x}(x_n, y_n)$$

$$y_{n+1} = y_n - \alpha \cdot \frac{\partial f}{\partial y}(x_n, y_n)$$

onde $\alpha > 0$ é a **taxa de aprendizagem** (_learning rate_). O sinal negativo garante que o algoritmo se move na direção de **descida** da função de custo. As derivadas parciais indicam exatamente quanto e em que direção cada parâmetro deve ser ajustado em cada iteração.

---

## 5. Representação Gráfica

### 5.1 Superfície $z = f(x, y)$

A superfície apresenta o formato de uma **taça assimétrica**: a componente exponencial $e^x$ provoca um crescimento mais acentuado para valores positivos de $x$, tornando a superfície assimétrica em relação ao eixo dos $yy$. O mínimo global da função encontra-se na região de valores negativos de $x$.

  \includegraphics[width=0.6\textwidth]{/home/fabio/Documents/into_sparta_life/02_faculdade/03_trabalhos_praticos/am2/relatorio_3/grafico1.png}

_Fig. 1 — Vista 3D da superfície com o corte $y = 0$ (plano ciano)_

  \includegraphics[width=0.6\textwidth]{/home/fabio/Documents/into_sparta_life/02_faculdade/03_trabalhos_praticos/am2/relatorio_3/grafico2.png}

_Fig. 2 — Vista 3D da superfície com o corte $x = 0$ (plano ciano)_

### 5.2 Cortes da Superfície

Os cortes da superfície por planos paralelos aos eixos coordenados permitem visualizar o comportamento da função em cada direção isoladamente.

---

**Corte $y = 0$** — substituindo $y = 0$ em $f(x,y)$:

$$f(x, 0) = x^2 + e^x$$

  \includegraphics[width=0.6\textwidth]{/home/fabio/Documents/into_sparta_life/02_faculdade/03_trabalhos_praticos/am2/relatorio_3/grafico4.png}

_Fig. 3 — Curva $f(x, 0) = x^2 + e^x$_

Esta curva é assimétrica: o crescimento é mais lento para $x$ negativos (onde $e^x \to 0$) e mais rápido para $x$ positivos (onde $e^x$ domina). O mínimo ocorre onde $\frac{d}{dx}(x^2 + e^x) = 2x + e^x = 0$, isto é, para $x \approx -0{,}35$.

---

**Corte $x = 0$** — substituindo $x = 0$ em $f(x,y)$:

$$f(0, y) = y^2 + 1$$

  \includegraphics[width=0.3\textwidth]{/home/fabio/Documents/into_sparta_life/02_faculdade/03_trabalhos_praticos/am2/relatorio_3/grafico4.png}
_Fig. 4 — Curva $f(0, y) = y^2 + 1$_

Esta curva é uma **parábola simétrica** com vértice em $(0, 1)$. Confirma o comportamento linear de $\frac{\partial f}{\partial y} = x + 2y$: quando $x = 0$, a derivada é simplesmente $2y$, levando ao mínimo em $y = 0$.
teste

---

## 6. Pseudocódigo

O seguinte código implementa uma **aproximação numérica** da derivada parcial em relação a $x$, utilizando o quociente incremental (diferenças finitas progressivas):

$$\frac{\partial f}{\partial x}(x, y) \approx \frac{f(x+h,\ y) - f(x,\ y)}{h}, \quad h \ll 1$$

```python
import numpy as np

def f(x, y):
    """A função original."""
    return x**2 + x*y + y**2 + np.exp(x)

def derivada_parcial_x_numerica(x, y, h=1e-7):
    """Calcula a derivada parcial em relação a x
    usando o quociente incremental (diferenças finitas)."""
    f_atual = f(x, y)
    f_proximo = f(x + h, y)
    return (f_proximo - f_atual) / h

def derivada_parcial_x_analitica(x, y):
    """A derivada exata: 2x + y + e^x."""
    return 2*x + y + np.exp(x)

# --- Teste no ponto (1, 2) ---
ponto_x = 1
ponto_y = 2

aprox = derivada_parcial_x_numerica(ponto_x, ponto_y)
exata  = derivada_parcial_x_analitica(ponto_x, ponto_y)

print(f"Ponto avaliado: (x={ponto_x}, y={ponto_y})")
print(f"Resultado Numérico  (h=1e-7): {aprox:.10f}")
print(f"Resultado Analítico (Exato) : {exata:.10f}")
print(f"Erro de Aproximação         : {abs(exata - aprox):.10e}")
```

**Resultado da execução:**

```
Ponto avaliado: (x=1, y=2)
Resultado Numérico  (h=1e-7): 6.7182819...
Resultado Analítico (Exato) : 6.7182818...
Erro de Aproximação         : ~1.0e-07
```

O valor exato é $2(1) + 2 + e^1 = 4 + e \approx 6{,}7183$. O erro numérico é da ordem de $O(h) \approx 10^{-7}$, consistente com o método de diferenças finitas de 1.ª ordem. Este nível de precisão é adequado para aplicações de _Machine Learning_.

---

## 7. Reflexão Final

As derivadas parciais são fundamentais para compreender sistemas que dependem de múltiplas variáveis porque permitem **isolar e quantificar o efeito de cada variável individualmente**, mantendo as restantes constantes. Em _Machine Learning_, esta capacidade é essencial: o gradiente — composto pelas derivadas parciais em relação a cada parâmetro — guia o processo de otimização, indicando em que direção e com que magnitude cada parâmetro deve ser ajustado para reduzir o erro do modelo.

No caso da função estudada, a assimetria introduzida por $e^x$ ilustra um problema real em otimização: sensibilidades diferentes em diferentes direções podem tornar a convergência do gradiente descendente mais lenta ou instável, exigindo ajustes na taxa de aprendizagem ou o uso de otimizadores adaptativos (como Adam ou RMSProp). A ligação entre a interpretação geométrica (inclinação da superfície numa direção) e a implementação computacional (quociente incremental) demonstra como a matemática abstrata se traduz diretamente em algoritmos práticos e eficientes.

---

## Referências

- Stewart, J. (2016). _Cálculo_, Vol. 2 (8.ª ed.). Cengage Learning.
- Goodfellow, I., Bengio, Y., & Courville, A. (2016). _Deep Learning_. MIT Press. Disponível em: https://www.deeplearningbook.org
- GeoGebra (2024). _GeoGebra 3D Calculator_. https://www.geogebra.org/3d
