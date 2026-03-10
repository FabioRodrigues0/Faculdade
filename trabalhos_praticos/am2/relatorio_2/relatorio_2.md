# Relatório 2 - Limites e Continuidade de Funções de Duas Variáveis

**Disciplina:** Análise Matemática II  
**Grupo:**  Fábio Rodrigues, Rodrigo Ribeiro, Vasco Almeida
**Data:**  10/03/2026

---

## Objetivo

Consolidar o conceito de limite de funções de duas variáveis e analisar a continuidade, estabelecendo a ligação entre comportamento matemático na fronteira do domínio e estabilidade computacional.

---

## 1. Definição da Função

**Função escolhida:**

$$f(x,y) = \frac{y^{100}\ln(x^{100})}{x^{50} + y^{25}}$$

**Ponto de estudo:** $(a, b) = (\ ,\ )$

---

## 2. Determinação do Domínio

### 2.1 Identificação das Restrições

- **Denominador:** $x^{50} + y^{25} \neq 0$
- **Logaritmo:** $x^{100} > 0$ (sempre satisfeito para $x \neq 0$)

### 2.2 Resolução das Condições

Como $x^{100} \geq 0$ para todo $x \in \mathbb{R}$ e $x^{100} > 0$ para $x \neq 0$, a restrição do logaritmo implica $x \neq 0$.

Para o denominador: $x^{50} + y^{25} = 0$ implica $y^{25} = -x^{50}$, ou seja, $y = -x^2$ (para $y < 0$).

### 2.3 Domínio Final

$$D_f = \{(x,y) \in \mathbb{R}^2 : x \neq 0 \land x^{50} + y^{25} \neq 0\}$$

---

## 3. Estudo do Limite

### 3.1 Cálculo do Limite

$$\lim_{(x,y) \to (a, b)} f(x,y) = $$

### 3.2 Estudo por Trajetórias

**Trajetória 1:** $y = $



**Trajetória 2:** $y = $



### 3.3 Análise Comparativa



### 3.4 Conclusão sobre Existência do Limite



---

## 4. Continuidade

### 4.1 Verificação de Continuidade



### 4.2 Tipo de Descontinuidade



### 4.3 Redefinição para Continuidade



---

## 5. Pseudocódigo

```

```

---

## 6. Extensão Temática - Interpretação Gráfica e Estabilidade Computacional

### 6.1 Representação Gráfica da Superfície
![[Pasted image 20260309221946.png|600]]

### 6.2 Comportamento na Fronteira do Domínio

**O que acontece aos valores da função quando o input se aproxima da fronteira?**



**O comportamento é estável ou instável?**



**Dificuldades numéricas possíveis:**



### 6.3 Ligação Matemática-Geométrica-Computacional



---

## Referências


