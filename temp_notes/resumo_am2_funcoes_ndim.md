# Resumo - Funcoes no Espaco n-dimensional (AM2)

> [!info] Fonte
> Baseado nos materiais de aula da Professora Joana Becker Paulo (ISPGAYA)
> Disciplina: Analise Matematica II - Licenciatura EI

---

## 1. Introducao ao Espaco n-dimensional

### 1.1 Conceito Fundamental

O **Espaco Euclidiano** com $n$ dimensoes e representado por:

$$\mathbb{R}^n = \{(x_1, x_2, x_3, ..., x_n) \mid x_i \in \mathbb{R}, i = 1, 2, 3, ..., n\}$$

- $\mathbb{R}^1$: reta real (1 variavel)
- $\mathbb{R}^2$: plano cartesiano (2 variaveis)
- $\mathbb{R}^3$: espaco tridimensional (3 variaveis)
- $\mathbb{R}^4$ em diante: apenas representacao analitica

### 1.2 Tipos de Funcoes

| Tipo | Definicao | Exemplo |
|------|-----------|---------|
| **Funcao Escalar** | $f: \mathbb{R}^n \to \mathbb{R}$ | $f(x,y) = x^2 + y^2$ |
| **Funcao Vetorial** | $f: \mathbb{R}^n \to \mathbb{R}^m$ | $f(x,y) = (R(x,y), G(x,y), B(x,y))$ |

> [!note] Funcao Multivariavel
> Uma funcao e chamada **multivariavel** se a sua entrada (input) for composta de multiplas variaveis.

---

## 2. Aplicacoes Praticas

### 2.1 Computacao Grafica
- **Formato Matricial**: dados em pixels (matrizes $M_{ijk}$ com cor)
- **Formato Vetorial**: dados em coordenadas (linhas, polígonos, curvas)
- Imagens digitais modeladas como: $f(x, y) = (R(x, y), G(x, y), B(x, y))$

### 2.2 Mecânica dos Fluidos
- Hidrodinâmica e Aerodinâmica
- Variáveis: $(x, y, z, t)$ - espaço e tempo
- Forca, velocidade, densidade

### 2.3 Grandezas Físicas
- **Grandezas Vetoriais**: forca, velocidade, aceleração (direção + intensidade + sentido)
- **Grandezas Escalares**: massa, volume, temperatura (apenas numero real)

---

## 3. Função de Duas Variáveis

### 3.1 Definição Formal

> [!important] Definicao
> Seja $D$ um conjunto de pares ordenados $(x, y)$ de numeros reais. Uma **funcao de duas variaveis** e uma correspondencia que associa a cada par ordenado $(x,y)$ em $D$ exatamente um numero real $f(x, y)$.

$$f: D \subset \mathbb{R}^2 \to \mathbb{R}$$
$$(x, y) \mapsto z = f(x, y)$$

### 3.2 Domínio da Função

$$D_f = \{(x, y) \in \mathbb{R}^2 \mid f(x, y) \in \mathbb{R}\}$$

### 3.3 Restrições Habituais

| Tipo           | Restricao            | Exemplo                                                           |
| -------------- | -------------------- | ----------------------------------------------------------------- |
| **Fracão**     | Denominador $\neq 0$ | $f(x) = \frac{1}{x}$ → $D_f = \{x \in \mathbb{R} \mid x \neq 0\}$ |
| **Raiz par**   | Radicando $\geq 0$   | $\sqrt{x}$ → $D_f = \{x \in \mathbb{R} \mid x \geq 0\}$           |
| **Raiz impar** | Sem restricao        | $\sqrt[3]{x}$ → $D_f = \mathbb{R}$                                |
| **Logaritmo**  | Argumento $> 0$      | $\ln(x)$ → $D_f = \{x \in \mathbb{R} \mid x > 0\}$                |

> [!warning] Caso Especial
> Raiz quadrada no denominador: argumento deve ser **estritamente maior** que zero (nao pode ser igual).

---

## 4. Exemplos de Dominios

### 4.1 Circunferencia

**Formula Reduzida:**
$$(x - x_0)^2 + (y - y_0)^2 = r^2$$

Onde $(x_0, y_0)$ e o centro e $r$ e o raio.

**Exemplo:** $f(x,y) = \sqrt{x^2 + y^2 - 9}$
- Restricao: $x^2 + y^2 - 9 \geq 0$
- Dominio: $D_f = \{(x,y) \in \mathbb{R}^2 \mid x^2 + y^2 \geq 9\}$
- Interpretacao: exterior da circunferencia de raio 3

### 4.2 Elipse

**Formula Reduzida:**
$$\frac{x^2}{a^2} + \frac{y^2}{b^2} = 1$$

- Se $a > b$: elipse "deitada"
- Se $a = b$: circunferencia (caso especial)

**Exemplo:** $f(x,y) = \ln(9 - x^2 - 9y^2)$
- Restricao: $9 - x^2 - 9y^2 > 0$ → $\frac{x^2}{9} + y^2 < 1$
- Dominio: interior da elipse com $a=3$, $b=1$

### 4.3 Funcoes Combinadas

**Exemplo:** $f(x,y) = \frac{xy}{\sqrt{x^2 - y^2}}$

1. Denominador $\neq 0$
2. Raiz quadrada $\geq 0$
3. Combinando: $x^2 - y^2 > 0$
4. Resultado: $y < -x$ e $y < x$ (regioes entre as retas $y = x$ e $y = -x$)

---

## 5. Funcao de Tres Variaveis

### 5.1 Grafico

$$\text{Graf}(f) = \{(x, y, z) \in \mathbb{R}^3 \mid z = f(x, y)\}$$

### 5.2 Esfera

**Formula Reduzida:**
$$(x - x_0)^2 + (y - y_0)^2 + (z - z_0)^2 = r^2$$

**Formula Geral:**
$$x^2 + y^2 + z^2 + Ax + By + Cz + D = r^2$$

**Exemplo:** $f(x,y,z) = \frac{x^2 + y^2 + z^2}{\sqrt{e^{x^2+y^2+z^2} - e^9}}$
- Restricao: $e^{x^2+y^2+z^2} - e^9 > 0$
- Usando propriedade exponencial: $x^2 + y^2 + z^2 > 9$
- Dominio: exterior da esfera de raio 3

---

## 6. Funcoes por Partes (Ramos)

### 6.1 Definicao

$$f(x,y) = \begin{cases} g_1(x,y), & \text{se } (x,y) \in D_1 \\ g_2(x,y), & \text{se } (x,y) \in D_2 \end{cases}$$

### 6.2 Calculo do Dominio
1. Estudar dominio de cada ramo separadamente
2. Unir os dominios: $D(f) = D(f_1) \cup D(f_2)$

---

## 7. Limite e Continuidade

### 7.1 Diferenca do Caso Unidimensional

Em $\mathbb{R}$: apenas 2 direcoes (esquerda e direita)
$$\lim_{x \to p^-} f(x) \quad \text{e} \quad \lim_{x \to p^+} f(x)$$

Em $\mathbb{R}^2$: **infinitas direcoes** de aproximacao ao ponto $(p, q)$

### 7.2 Teste dos Dois Caminhos

> [!important] Criterio
> Se $f(x,y) \to L_1$ pelo caminho $C_1$ e $f(x,y) \to L_2$ pelo caminho $C_2$ com $L_1 \neq L_2$, entao:
> $$\lim_{(x,y) \to (p,q)} f(x,y) \text{ nao existe}$$

### 7.3 Familias de Curvas para Teste

1. **Familia de retas:** $y = mx$
2. **Familia de parabolas:** $y = mx^2$

### 7.4 Exemplo Completo

$$\lim_{(x,y) \to (0,0)} \frac{x^2 y}{x^2 + y^2}$$

**Caminho 1:** $y = mx$
$$\lim_{x \to 0} \frac{x^2(mx)}{x^2 + (mx)^2} = \lim_{x \to 0} \frac{mx^3}{x^2(1 + m^2)} = \lim_{x \to 0} \frac{mx}{1 + m^2} = 0$$

**Caminho 2:** $y = mx^2$
$$\lim_{x \to 0} \frac{x^2(mx^2)}{x^2 + (mx^2)^2} = \lim_{x \to 0} \frac{mx^4}{x^2(1 + m^2x^2)} = \lim_{x \to 0} \frac{mx^2}{1 + m^2x^2} = 0$$

**Conclusao:** O limite existe e vale **0** (mesmo valor em ambos os caminhos).

> [!note] Observacao
> - Se o primeiro teste der divergente ($\pm\infty$), nao e necessario o segundo
> - Se der um numero, **sempre testar o segundo caminho**

---

## 8. Operacoes com Vetores

### 8.1 Adicao de Vetores em $\mathbb{R}^n$

$$\vec{x} + \vec{y} = (x_1 + y_1, x_2 + y_2, ..., x_n + y_n)$$

### 8.2 Multiplicacao por Escalar

$$\lambda \vec{x} = (\lambda x_1, \lambda x_2, ..., \lambda x_n)$$

### 8.3 Regra do Paralelogramo

Para vetores com mesma origem:
- **Soma:** diagonal do paralelogramo formado
- **Subtracao:** usar vetor oposto $-\vec{v}$ e aplicar soma

---

## 9. Resumo de Formulas

| Figura | Formula Reduzida | Centro/Vertice |
|--------|------------------|----------------|
| Circunferencia | $(x-x_0)^2 + (y-y_0)^2 = r^2$ | $(x_0, y_0)$, raio $r$ |
| Elipse | $\frac{(x-x_0)^2}{a^2} + \frac{(y-y_0)^2}{b^2} = 1$ | $(x_0, y_0)$, semi-eixos $a$, $b$ |
| Esfera | $(x-x_0)^2 + (y-y_0)^2 + (z-z_0)^2 = r^2$ | $(x_0, y_0, z_0)$, raio $r$ |

---

## 10. Trabalho Pratico - Dominio de Funcoes

> [!note] Estrutura do Relatorio
> 1. Definicao da funcao escolhida
> 2. Determinacao do dominio (com justificacao matematica)
> 3. Interpretacao geometrica (regiao aberta/fechada, limitada/ilimitada)
> 4. Pseudocodigo de validacao de inputs
> 5. Reflexao: dominio como mecanismo de validacao de dados

---

#AM2 #analise-matematica #funcoes-multivariavel #dominio #limites
