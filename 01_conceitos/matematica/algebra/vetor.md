---
date: 22-02-2026
tags:
  - tipo/conceito
  - area/matematica/algebra
  - conceito/vetor
  - contexto/ALG
disciplina: ALG
---
# Vetor

### Definição
Seja ( $V$ ) um [[espaco_vetorial|Espaço Vetorial]].  
Um vetor é um elemento de ($V$).

Em particular, em ($\mathbb{R}^n$ ), um vetor é uma n-upla ordenada:
- $\vec{v} = (v_1, v_2, \dots, v_n)$ com ( $v_i \in \mathbb{R}$).

### Contexto
(Em que disciplina ou área surge)

### Explicação / Intuição

#### Representação em ($\mathbb{R}^2$) e ($\mathbb{R}^3$)

Em ($\mathbb{R}^2$):
- $\vec{v} = (v_1, v_2)$
Em ($\mathbb{R}^3$):
- $\vec{v} = (v_1, v_2, v_3)$

### Funcionamento

#### Interpretação Geométrica em ($\mathbb{R}^2$)

Geometricamente, um vetor pode ser interpretado como um segmento orientado que liga a origem ao ponto \( (v_1, v_2) \).

```tikz
\begin{document}
	\begin{tikzpicture}[scale=0.8]
		\draw[->] (-1,0) -- (5,0) node[right] {$x$};
		\draw[->] (0,-1) -- (0,6) node[above] {$y$};
		
		\coordinate (O) at (0,0);
		\coordinate (P) at (2,5);
		
		\draw[->, thick, blue] (O) -- (P);
		
		\draw[dashed, green] (2,0) -- (P);
		\draw[dashed, green] (0,0) -- (2,0);
		
		\fill (O) circle (2pt) node[below left] {$O$};
		\fill (P) circle (2pt) node[above right] {$P(2,5)$};
		\fill (2,0) circle (2pt);
	\end{tikzpicture}
\end{document}
```

### Propriedades
(Lista estruturada)

### Exemplos
(1 ou 2 exemplos concretos)

### Relações
- [[espaco_vetorial|Espaço Vetorial]]
