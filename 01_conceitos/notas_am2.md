%%cb:1 c:1%%
# Funções de várias variáveis
%%/cb%%

%%cb:1.1 c:2%%
### Definição
Uma função de várias variáveis é uma aplicação:
$$f: D \subseteq \mathbb{R}^n \to \mathbb{R}^m$$
que associa a cada ponto $(x_1, x_2, \ldots, x_n)$ um valor.

- Se $m = 1$ → função escalar  
- Se $m > 1$ → função vetorial

%%/cb%%

%%cb:1.2 c:2%%
### Interpretação
- $f(x,y)$ → superfície no espaço
- Cada ponto $(x,y)$ tem um valor associado (ex: altura)

%%/cb%%

%%cb:1.3 c:2%%
### Domínio
Conjunto de pontos onde a função está definida.

Regras:
- Denominadores ≠ 0  
- Raízes pares → conteúdo ≥ 0  
- Logaritmos → argumento > 0

%%/cb%%

%%cb:2 c:1%%
# Limites
%%/cb%%

%%cb:2.1 c:2%%
### Definição
O limite de $f(x)$ quando $x \to a$ é o valor ao qual $f(x)$ se aproxima.

$$\lim_{x \to a} f(x) = L$$

%%/cb%%

%%cb:2.2 c:2%%
### Limites Laterais
- Direita: $x \to a^+$
- Esquerda: $x \to a^-$

O limite existe se:
$$\lim_{x \to a^-} f(x) = \lim_{x \to a^+} f(x)$$

%%/cb%%

%%cb:2.3 c:2%%
## Limites em várias variáveis
%%/cb%%

%%cb:2.3.1 c:3%%
### Ideia principal
O limite existe apenas se for igual para **todos os caminhos**.

%%/cb%%

%%cb:2.3.2 c:3%%
### Teste por caminhos (CRÍTICO)
Substituir por:
- retas: $y = mx$
- parábolas: $y = x^2$

Se resultados diferentes →  
❌ **limite não existe**

%%/cb%%

%%cb:2.3.3 c:3%%
### Limites iterados
$$\lim_{x \to a} \lim_{y \to b} f(x,y)$$

- Podem dar valores diferentes  
- Mesmo iguais → **não garante existência do limite**

%%/cb%%

%%cb:2.4 c:2%%
## Indeterminações (essenciais)
- $\frac{0}{0}$
- $\frac{\infty}{\infty}$

%%/cb%%

%%cb:2.5 c:2%%
## Técnicas de resolução
%%/cb%%

%%cb:2.5.1 c:3%%
### Fatorização
$$\frac{x^2 - 9}{x - 3} = \frac{(x-3)(x+3)}{x-3}$$

%%/cb%%

%%cb:2.5.2 c:3%%
### Conjugado
Usado com raízes:
$$\sqrt{a} - \sqrt{b}$$

%%/cb%%

%%cb:2.5.3 c:3%%
### Dividir pelo maior grau
Para limites no infinito

- grau(N) < grau(D) → 0  
- grau(N) = grau(D) → coeficientes líderes  
- grau(N) > grau(D) → infinito

%%/cb%%

%%cb:3 c:1%%
# Derivadas Parciais
%%/cb%%

%%cb:3.1 c:2%%
### Definição
Mede a variação da função em relação a uma variável, mantendo as outras constantes.

%%/cb%%

%%cb:3.2 c:2%%
### Notação
- $\frac{\partial f}{\partial x}$
- $\frac{\partial f}{\partial y}$

%%/cb%%

%%cb:3.3 c:2%%
### Como calcular
Derivar normalmente:
- manter as outras variáveis constantes

%%/cb%%

%%cb:3.4 c:2%%
### Exemplo
$$f(x,y) = x^2y + y^2$$

$$\frac{\partial f}{\partial x} = 2xy$$  
$$\frac{\partial f}{\partial y} = x^2 + 2y$$

%%/cb%%

%%cb:3.5 c:2%%
## Regras importantes
%%/cb%%

%%cb:3.5.1 c:3%%
### Potência
$$x^n \rightarrow nx^{n-1}$$

%%/cb%%

%%cb:3.5.2 c:3%%
### Exponencial
$$e^x \rightarrow e^x$$

%%/cb%%

%%cb:3.5.3 c:3%%
### Logaritmo
$$\ln(x) \rightarrow \frac{1}{x}$$

%%/cb%%

%%cb:3.5.4 c:3%%
### Trigonométricas
- $\sin(x) \rightarrow \cos(x)$  
- $\cos(x) \rightarrow -\sin(x)$

%%/cb%%

%%cb:3.5.5 c:3%%
### Regra da Cadeia (IMPORTANTE)
$$f(g(x))' = f'(g(x)) \cdot g'(x)$$

Exemplo:
$$e^{xy} \rightarrow e^{xy} \cdot y$$

%%/cb%%

%%cb:4 c:1%%
# Resumo para o teste
%%/cb%%

%%cb:4.1 c:2%%
### Vai sair:
- Limites em várias variáveis
  - teste por caminhos
  - limites iterados
- Derivadas parciais

%%/cb%%

%%cb:4.3 c:2%%
### Estratégia
- Testar caminhos diferentes
- Ver rapidamente se diverge
- Calcular derivadas parciais sem hesitação

%%/cb%%