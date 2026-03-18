---
date: 23-02-2026
tags:
  - tipo/conceito
  - area/matematica
  - conceito/funcao
  - contexto/AM2
disciplina:
  - AM2
---
# Função de várias variáveis
  
### Definição  
Uma [[funcao|função]] de várias variáveis é uma aplicação $f: D \subseteq \mathbb{R}^n \to \mathbb{R}^m$ que associa a cada ponto $(x_1, x_2, \ldots, x_n)$ do [[dominio|domínio]] $D$ um ponto em $\mathbb{R}^m$.

Quando $m = 1$, chama-se [[funcao_escalar|função escalar]] (ou campo escalar). Quando $m > 1$, chama-se [[funcao_vetorial|função vetorial]] (ou campo vetorial).

### Contexto  
Surge em AM2 como generalização das funções de uma variável. Fundamental para:
- Modelar fenómenos físicos (temperatura, pressão, campos)
- Otimização com várias variáveis
- Geometria diferencial (superfícies, curvas no espaço)

### Explicação  
Em vez de uma curva no plano ($y = f(x)$), temos agora superfícies ou objectos em dimensões superiores. Por exemplo, $f(x,y)$ pode representar a altura de um terreno no ponto $(x,y)$.

O domínio já não é um intervalo, mas uma região do plano ou espaço (disco, rectângulo, esfera, etc.).

### Funcionamento  
**Notação comum:**
- $f(x,y)$, $f(x,y,z)$ — variáveis explícitas
- $f(\vec{x})$ ou $f(\mathbf{x})$ — notação vetorial

**Domínio:** Conjunto de pontos onde $f$ está definida. Determina-se analisando:
- Denominadores $\neq 0$
- Radicandos $\geq 0$ (raízes pares)
- Argumentos de logaritmos $> 0$

**Imagem:** Conjunto dos valores que $f$ atinge.

### Propriedades  
- O gráfico de $f: \mathbb{R}^2 \to \mathbb{R}$ é uma superfície em $\mathbb{R}^3$
- Curvas de nível: $\{(x,y) : f(x,y) = c\}$ — pontos onde a função tem valor constante
- Superfícies de nível (para $f: \mathbb{R}^3 \to \mathbb{R}$): $\{(x,y,z) : f(x,y,z) = c\}$

### Exemplos  

### Relações  
- [[funcao]]
- [[dominio]]