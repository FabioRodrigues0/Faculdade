---
tags:
  - contexto/AM2
  - area/matematica
---

# Análise Matemática II (AM2)

## Informação Geral

- **Código:** 88651
- **Sigla:** #contexto/AM2
- **Nome completo:** Análise Matemática II
- **Curso:** Engenharia Informática - Licenciatura
- **Instituição:** ISPGAYA
- **Professora:** Joana Becker Paulo (jbpaulo@ispgaya.pt)

## Conteúdo Programático

### Espaço Euclidiano Rⁿ
- Definição: $\mathbb{R}^n = \{(x_1, x_2, \ldots, x_n) \mid x_i \in \mathbb{R}\}$
- Representação geométrica: $\mathbb{R}^1$ (reta), $\mathbb{R}^2$ (plano), $\mathbb{R}^3$ (espaço 3D)
- A partir de $\mathbb{R}^4$ só há análise analítica, sem representação gráfica
- Vetores, base canónica ($\vec{i}$, $\vec{j}$), combinação linear

### Tipologia de Funções
- **Funções escalares** (campos escalares): $f : \mathbb{R}^n \to \mathbb{R}$ — recebem múltiplas variáveis, retornam um escalar (ex: temperatura, pressão, lucro)
- **Funções vetoriais** (campos vetoriais): $f : \mathbb{R}^n \to \mathbb{R}^m$ — retornam vetores (ex: campos de força, velocidade)
  - $f : \mathbb{R} \to \mathbb{R}^n$ — função vetorial de uma variável
  - $f : \mathbb{R}^2 \to \mathbb{R}^n$ — superfícies parametrizadas
  - $f : \mathbb{R}^n \to \mathbb{R}^n$ — transformações de coordenadas, gradiente

### Domínio de Funções Multivariadas
- Domínio: $Df = \{(x,y) \in \mathbb{R}^2 \mid f(x,y) \in \mathbb{R}\}$
- Restrições (as mesmas de AM1, agora em várias variáveis):
  1. Denominadores $\neq 0$
  2. Radicandos de raízes de índice par $\geq 0$
  3. Argumentos de logaritmos $> 0$
- Representação geométrica do domínio no plano $xy$: circunferências, elipses, parábolas, retas
- Funções em $\mathbb{R}^3$: domínio representado como projeção no plano $xy$ (interior/exterior de esferas)
- Gráfico de $f$: $Graf(f) = \{(x,y,z) \in \mathbb{R}^3 \mid z = f(x,y)\}$

### Limites e Continuidade de Funções de Duas Variáveis
- Em $\mathbb{R}^2$ existem infinitos caminhos de aproximação a um ponto (não só esquerda/direita)
- **Teste dos Dois Caminhos** (para provar não existência):
  - Se $f(x,y) \to L_1$ pelo caminho $C_1$ e $f(x,y) \to L_2$ pelo caminho $C_2$ com $L_1 \neq L_2$, o limite não existe
- **Famílias de curvas** usadas no curso:
  - Retas: $y = mx$
  - Parábolas: $y = mx^2$
  - (para pontos $\neq$ origem usar $y - y_0 = m(x - x_0)$ e $y - y_0 = m(x-x_0)^2$)
- **Limites Iterados** (ferramenta auxiliar, não substituto do limite duplo):
  $$\lim_{x \to p}\left[\lim_{y \to q} f(x,y)\right] \quad \text{e} \quad \lim_{y \to q}\left[\lim_{x \to p} f(x,y)\right]$$
  - Se os dois limites iterados forem diferentes → limite duplo não existe
  - Se iguais → não garante existência (usar também o teste dos caminhos)
- **Continuidade** em $(a, b)$: $f$ é contínua se $\lim_{(x,y)\to(a,b)} f(x,y) = f(a,b)$
  - 3 condições: (1) $f$ definida em $(a,b)$; (2) limite existe; (3) limite = valor da função
- Funções por ramos: verificar continuidade no ponto de transição

### Derivadas Parciais
- $\dfrac{\partial f}{\partial x}$ e $\dfrac{\partial f}{\partial y}$ — cálculo e interpretação (apenas 1.ª ordem confirmada)
- Significado: como cada variável influencia o resultado da função
- Aproximação numérica via quociente incremental
- *(derivadas de 2.ª ordem — $\partial^2 f/\partial x^2$, etc. — não confirmadas no programa)*

## Avaliação — Relatórios

### Relatório 3 — Aplicação das Derivadas Parciais
- Grupos de 2 ou 3 estudantes
- Escolher uma função $f(x,y)$ de aplicação real (EI, IA, computação gráfica, economia, física)
- Estrutura: contexto, definição da função, calcular $\partial f/\partial x$ e $\partial f/\partial y$, interpretação, gráfico no GeoGebra 3D, pseudocódigo do quociente incremental, reflexão final
- Entrega em PDF + apresentação oral em sala

## Formato dos Testes

> [!warning] Formato ainda não totalmente conhecido
> Apenas uma lista foi disponibilizada até agora. Atualizar quando houver mais informação sobre o formato do teste escrito.

### Estrutura esperada (baseada nas listas da professora)
- Numeração simples por alíneas (1, 2, 3... com subalíneas a, b, c)
- NÃO usar "Grupo I", "Grupo II"
- Mistura de exercícios de domínio, limites/continuidade e derivadas parciais

### Estilo das Perguntas

#### Estrutura típica dos enunciados
```
Introdução da função:
  "Seja a função f(x, y) = ..."
  "Dada a função f(x, y) = ..."
  "Seja f definida em R² → R por: f(x, y) = ..."
  "Considere a função definida por f(x, y) = ..."

Pedido:
  "Determine o domínio da função."
  "Descreva e esboce o domínio da função."
  "Verifique se a função é contínua em (a, b)."
  "Calcule os limites seguintes:"
  "Verifique se o limite existe."
  "Calcule os limites iterados."
```

#### Vocabulário específico da professora
| Usa | Notas |
|-----|-------|
| "Esboce o domínio" | Pede representação gráfica no plano xy |
| "Descreva e esboce" | Descrição algébrica + esboço gráfico |
| "Verifique se é contínua em (a, b)" | Verificar as 3 condições |
| "Estude o comportamento ao longo de diferentes caminhos" | Usar famílias de retas e parábolas |
| "Conclua sobre a existência do limite" | Sempre concluir explicitamente |
| "Calcule os limites iterados" | $\lim_{x\to p}[\lim_{y\to q} f]$ e $\lim_{y\to q}[\lim_{x\to p} f]$ |

#### Domínios — Enunciados típicos
```
"Determine o domínio da função:"
  f(x, y) = 2x + 3y
  f(x, y) = x³/(x - y)
  f(x, y) = √(2x + y) / (x² - y)
  f(x, y) = ln(xy)
  f(x, y) = √(y - x²) / (1 - x²)

"Descreva e esboce o domínio da função:"
  f(x, y) = x ln(x - y²)
  f(x, y) = √(16 - 4x² - y²)
```

#### Limites — Enunciados típicos
```
"Calcule os limites seguintes e discuta a continuidade das funções:"

a) lim (x,y)→(1,2)  (5x²y)/(x² + y²)
b) lim (x,y)→(2,1)  (x + 3y²)
c) lim (x,y)→(0,0)  (x³ - y³)/(x³ + y³)
```

#### Continuidade com função por ramos — Enunciado típico
```
"Verifique se a função abaixo é contínua em (0, 0):"

f(x, y) = { 3x²y/(x² + y²),  se (x, y) ≠ (0, 0)
           { 0,                se (x, y) = (0, 0)
```

#### Teste dos caminhos — Enunciado típico
```
"Verifique se o limite desta função existe ou não,
através dos seguintes caminhos: x = 2y e y = 2x"

lim (x,y)→(0,0)  (x + y)/(x - y)
```
ou
```
"Estude o comportamento da função ao longo de diferentes caminhos.
Com base na nota teórica, construa:
  • Uma família de retas que passem por (x₀, y₀)
  • Uma família de parábolas que passem por (x₀, y₀)"
```

#### Limites iterados — Enunciado típico
```
"Calcule os limites iterados da função f(x,y) = (x - y)/(x + y²)
quando (x, y) → (0, 0):

  a) lim_{x→0} [lim_{y→0} f(x, y)]
  b) lim_{y→0} [lim_{x→0} f(x, y)]

Compare os resultados."
```

#### Exercícios com contexto computacional
A professora usa frequentemente enunciados com contexto de engenharia/programação:
- "Motor de Física Bugado" — estudar limite de função que modela interação física
- "Estabilidade numérica" — analisar algoritmo que calcula $f(x,y) = x²y/(x⁴+y²)$
- "Renderização gráfica" — determinar domínio de uma superfície 3D
- "Modelo de scoring" — comportamento de função num sistema de recomendação

### Características das listas da professora
- Mistura exercícios puramente matemáticos com contextos de EI
- Sempre pede esboço do domínio (não só a descrição algébrica)
- Limites: testar sempre as **famílias** $y=mx$ e $y=mx^2$, não apenas dois caminhos pontuais
- Orientação metodológica do curso: usar famílias de retas + parábolas + limites iterados
- Funções por ramos: pede para "Verifique se é contínua em (a, b)"
- Pede "Compare os resultados" nos limites iterados
- "Conclua se o limite existe ou não" — sempre concluir explicitamente

> [!important] Regra do curso para limites
> Critério adoptado: testar famílias de retas $y=mx$ e parábolas $y=mx^2$.
> - Se dois caminhos → valores diferentes: **limite não existe**
> - Se todas as famílias testadas → mesmo valor: **forte evidência** de existência
> (Rigorosamente precisaria de coordenadas polares ou $\epsilon$-$\delta$, mas no curso as famílias são suficientes)

## Ficheiros de Referência

### Listas de exercícios
- `Lista1AMII2026.pdf` — Domínio e continuidade de funções multivariadas (21 exercícios, inclui contextos computacionais)
- `RespostaLista1AMII2026.pdf` — Respostas da Lista 1

### Material teórico (Joana Becker Paulo)
- `AM2-2023-FuncNDim-1-12.pdf` — Introdução, Aplicação Prática, Espaço Euclidiano
- `AM2-2023-FuncNDim-16-20.pdf` — Funções de várias variáveis, funções escalares vs vetoriais
- `AM2-2023-FuncNDim-23-37.pdf` — Definição de função de duas variáveis, domínio, restrições
- `AM2-2023-FuncNDim-38-40.pdf` — Exemplos de domínio
- `AM2-2023-FuncNDim-41-46-2.pdf` — Funções de três variáveis, domínio em R³, esfera
- `AM2-2023-FuncNDim-64-67.pdf` — Limites e continuidade, Teste dos Dois Caminhos, famílias de curvas
- `AM2-2023-FuncNDim-68-75.pdf` — Exemplos resolvidos de limites, continuidade em funções de 2 variáveis
- `AM2-2023-FuncNDim-76-78.pdf` — (a verificar)
- `AM2-2023-FuncNDim-79-86.pdf` — Limite Iterado, limite duplo vs iterado, exercícios
- `AM2-2023-FuncNDim-116-118.pdf` — Relatório 3: Aplicação das Derivadas Parciais (enunciado)
