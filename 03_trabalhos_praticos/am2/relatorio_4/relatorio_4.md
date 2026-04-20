---
title: "Relatório 4"
author:
  - "Fábio Rodrigues"
  - "Rodrigo Ribeiro"
  - "Vasco Almeida"
date: "20 abril 2026"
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

# Aproximação e Análise do Erro — Problema 1

## Contexto

Em sistemas computacionais, o tempo de execução de um algoritmo pode depender de vários parâmetros, como o número de dados processados e uma constante de configuração.

A função escolhida é:

$$f(x, y) = x^2 + xy$$

onde $x$ representa o número de dados processados e $y$ um parâmetro do sistema.

Pretende-se estimar $f(2{,}1;\, 1{,}05)$ em torno do ponto $(2, 1)$ utilizando o diferencial total, sem recalcular o valor exato.

---

# Derivadas Parciais

Para aplicar o diferencial total, começamos por calcular as derivadas parciais de $f$ em relação a cada variável. Estas medem a sensibilidade da função a variações em $x$ e em $y$, respetivamente.

$$
\begin{align*}
&\frac{\partial f}{\partial x} = 2x + y\\
\\
&\frac{\partial f}{\partial y} = x
\end{align*}
$$

# Diferencial Total

O diferencial total permite aproximar a variação de $f$ quando $x$ e $y$ sofrem pequenas variações $dx$ e $dy$, avaliando as derivadas parciais no ponto de referência $(2, 1)$:

$$df = \frac{\partial f}{\partial x}\bigg|_{(2,1)} dx + \frac{\partial f}{\partial y}\bigg|_{(2,1)} dy$$

$$
\begin{align*}
&dx= 2.1-2 =0.1\\
&dy= 1.05-1 =0.05\\
\\
&df = (2x+y)*0.1+ 2* 0.05 \\
&df = 0.6
\\
\end{align*}
$$

O valor aproximado de $f(2{,}1;\, 1{,}05)$ é portanto:

$$f(2{,}1;\, 1{,}05) \approx f(2, 1) + df = 6 + 0{,}6 = 6{,}6$$

# Valor Exato

Calculando diretamente:

$$
\begin{align*}
	&f(2.1,1.05) = 4.41 + 2.205\\
	&f(2.1,1.05) = 6.615
\end{align*}
$$

# Erro

O erro da aproximação é a diferença entre a variação real $\Delta f$ e a variação estimada pelo diferencial $df$:

$$
\begin{align*}
	&\delta f = f(2.1,1.05) -f(2,1)\\
	&\delta f = 6.615 - 6
	&\delta f = 0.615
	\\
	\\
	&\text{erro} = \delta f - df\\
	&\text{erro} = 0.615 - 0.6 \\
	&\text{erro} = 0.015
\end{align*}
$$

O erro de $0{,}015$ é muito pequeno face ao valor exato de $6{,}615$, representando um erro relativo de aproximadamente $0{,}23\%$.

# Reflexão

> [!question] Por que a utilização de aproximações pode ser útil em contextos computacionais?

O cálculo exato de $f(2{,}1;\, 1{,}05)$ exige recalcular toda a expressão com os novos valores. Em sistemas computacionais que precisam de atualizar continuamente o valor de uma função para pequenas variações dos parâmetros — como otimizações em tempo real, simulações ou ajuste de modelos — recalcular tudo de raiz é custoso computacionalmente.

O diferencial total fornece uma estimativa linear com custo mínimo: basta avaliar as derivadas parciais uma única vez no ponto de referência e multiplicar pelos incrementos. Neste problema, a aproximação obtida ($6{,}6$) está a apenas $0{,}015$ do valor exato ($6{,}615$), o que é aceitável em muitos contextos onde uma resposta rápida tem mais valor do que uma resposta exata.

# Conclusão

Aplicando o diferencial total de $f(x, y) = x^2 + xy$ no ponto $(2, 1)$ com incrementos $dx = 0{,}1$ e $dy = 0{,}05$, obteve-se a aproximação $f(2{,}1;\, 1{,}05) \approx 6{,}6$. O valor exato é $6{,}615$, resultando num erro absoluto de $0{,}015$.

O erro é pequeno porque os incrementos são pequenos — o diferencial total é uma linearização local da função, pelo que quanto menores as variações, mais precisa a aproximação. Esta técnica é particularmente útil em engenharia informática sempre que se pretende estimar rapidamente o efeito de pequenas perturbações nos parâmetros de um sistema, sem incorrer no custo de recalcular a função completa.
