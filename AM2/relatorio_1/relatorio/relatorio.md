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
$$
\begin{align*}
	x - y &\neq 0 \\
	x - y &\neq 1 \\
	x &\neq 1 + y \\
	y &\neq x - 1
\end{align*}
$$

$Df:\{(x,y) \in \mathbb{R^2} \space | \space y \lt x \wedge y\neq x-1\}$

```tikz
\begin{document}
	\begin{tikzpicture}[scale=0.8]
		\draw[very thin,color=gray] (-5,-5) grid (5,5);
		\draw[->] (-5,0) -- (5,0) node[right] {$x$};
		\draw[->] (0,-5) -- (0,5) node[above] {$y$};
		
		\coordinate (p) at (5,3.9);
		\coordinate (n) at (-3.9,-5);
		\coordinate (e) at (5, 0);

		\coordinate (f) at (5,-5);
		\coordinate (a) at (5,5);
		\coordinate (b) at (-5,-5);
		
		\draw[->, thick, blue] (a) -- (b);
		
		\fill [color=red,opacity=0.5] (a) -- (b) -- (n)-- (p); 
		\fill [color=green,opacity=0.5] (p) -- (n) -- (f)-- (p); 
	\end{tikzpicture}
\end{document}
```
