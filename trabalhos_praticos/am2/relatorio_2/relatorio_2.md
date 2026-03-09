# Domínio
$\mathbb{R}^2$ excepto quando $x^{50} + y^{25} = 0$, y tem que ser diferente do negativo do x ao quadrado

# Restrições
denominador diferente de zero, uma vez que $x^{100}$ e sempre maior que zero, então não vai haver restrição no $ln$

```tikz
\begin{tikzpicture}[domain=0:4]
  \draw[very thin,color=gray] (-0.1,-1.1) grid (3.9,3.9);

  \draw[->] (-0.2,0) -- (4.2,0) node[right] {$x$};
  \draw[->] (0,-1.2) -- (0,4.2) node[above] {$f(x)$};

  \draw[color=red]    plot[id=x]   function{x}           node[right] {$f(x) =x$};
  \mathrm e^x$};
\end{tikzpicture}
```