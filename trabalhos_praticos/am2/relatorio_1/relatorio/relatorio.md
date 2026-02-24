# Relatório 1

Função : $\frac{1}{\log{x-y}}$

Restrições: $x-y \gt 0$
$$
\begin{align*}
	x - y &\gt 0 \\
	-y &\gt -x \quad (*-1) \\
	y &\lt x
\end{align*}
$$

$Df:\{(x,y) \in \mathbb{R^2} \space | \space y \lt x\}$

```tikz
\begin{document}
	\begin{tikzpicture}[scale=0.8]
		\draw[very thin,color=gray] (-5,-5) grid (5,5);
		\draw[->] (-5,0) -- (5,0) node[right] {$x$};
		\draw[->] (0,-5) -- (0,5) node[above] {$y$};
		
		\coordinate (p) at (5,5);
		\coordinate (n) at (-5,-5);
		\coordinate (e) at (5, 0);
		\coordinate (o) at (0,0);
		
		\draw[->, thick, blue] (n) -- (p);
		
		
		\fill [color=red,opacity=0.15] (o) -- (p) -- (e) -- (o); 
	\end{tikzpicture}
\end{document}
```
