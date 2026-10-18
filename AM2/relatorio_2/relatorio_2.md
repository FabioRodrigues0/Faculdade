---
tags:
  - area/matematica
  - conceito/limites
  - conceito/funcao
disciplina:
  - AM2
---
# Relatório 2 - Limites e Continuidade de Funções de Duas Variáveis

**Disciplina:** Análise Matemática II  
**Grupo:**  Fábio Rodrigues, Rodrigo Ribeiro, Vasco Almeida, Tiago Martino
**Data:**  10/03/2026

---

## Objetivo

Consolidar o conceito de limite de funções de duas variáveis e analisar a continuidade, estabelecendo a ligação entre comportamento matemático na fronteira do domínio e estabilidade computacional.

---

## 1. Definição da Função

**Função escolhida:**

$$f(x,y) = \frac{y^{100}\ln(x^{100})}{x^{50} + y^{25}}$$

**Ponto de estudo:** $(x, y) = (0,0)$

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

$$\lim_{(x,y) \to (0, 0)} f(x,y) = \frac{y^{100}\ln(x^{100})}{x^{50} + y^{25}} $$

**Reta:** $y = mx$ 
**Parabola:** $y = mx²$
### 3.2 Conclusão sobre Existência do Limite
Utilizando o método dos dois caminhos verificamos que o resultado e igual ou seja vai existir limite.

---

## 4. Continuidade

### 4.1 Verificação de Continuidade
Como o resultado dos limites e igual ao valor da função nesse mesmo ponto concluímos que a função e continua em $(x,y)=(0,0)$.

---

## 5. Pseudocódigo

```portugol
programa
{
	inclua biblioteca Matematica --> mat
	
	funcao inicio()
	{
		// Variáveis para entrada do usuário
		real x_user, y_user, resultado
		
		// Variáveis para análise de limites (aproximação infinitesimal)
		real h, caminho_eixo_x, caminho_reta_identidade
		real num, den

		// --- PARTE 1: CÁLCULO PARA ENTRADA DO USUÁRIO ---
		escreva("=== CÁLCULO DA FUNÇÃO f(x,y) ===\n")
		escreva("Digite o valor de x: ")
		leia(x_user)
		escreva("Digite o valor de y: ")
		leia(y_user)

		// Estrutura condicional para f(0,0) = 0
		se (x_user == 0 e y_user == 0) 
		{
			resultado = 0.0
			escreva("Resultado em (0,0): ", resultado, "\n")
		}
		senao 
		{
			// Cálculo seguro: ln(x^100) = 100 * ln(|x|)
			se (x_user != 0) 
			{
				num = mat.potencia(y_user, 100.0) * (100 * mat.logaritmo(mat.valor_absoluto(x_user), 2.71828))
				den = mat.potencia(x_user, 50.0) + mat.potencia(y_user, 25.0)
				
				se (den != 0) 
				{
					resultado = num / den
					escreva("Resultado f(", x_user, ",", y_user, "): ", resultado, "\n")
				}
				senao 
				{
					escreva("Resultado: Indeterminação (denominador zero)\n")
				}
			}
			senao 
			{
				escreva("Resultado: Indefinido (logaritmo de zero no numerador)\n")
			}
		}

		escreva("\n=== ANÁLISE DE COMPORTAMENTO NA ORIGEM ===\n")
		
		// h é um valor infinitesimal
		h = 0.000001

		// Caminho 1: Aproximação pelo eixo X (y = 0)
		caminho_eixo_x = 0.0

		// Caminho 2: Aproximação pela reta y = x
		num = mat.potencia(h, 100.0) * (100 * mat.logaritmo(h, 2.71828))
		den = mat.potencia(h, 50.0) + mat.potencia(h, 25.0)
		caminho_reta_identidade = num / den

		escreva("Aproximação pelo eixo X (y=0): ", caminho_eixo_x, "\n")
		escreva("Aproximação pela reta (y=x): ", caminho_reta_identidade, "\n")

		// --- ESTRUTURA CONDICIONAL DE COMPORTAMENTO ---
		
		// 1. Verificação de Possível Divergência
		se (mat.valor_absoluto(caminho_reta_identidade) > 1000000) 
		{
			escreva("RESULTADO: O comportamento sugere POSSÍVEL DIVERGÊNCIA.\n")
		}
		// 2. Verificação de Dependência do Caminho
		senao se (mat.valor_absoluto(caminho_eixo_x - caminho_reta_identidade) > 0.0001) 
		{
			escreva("RESULTADO: O comportamento sugere DEPENDÊNCIA DO CAMINHO.\n")
			escreva("Justificativa: Os valores divergem conforme a direção de aproximação.\n")
		}
		// 3. Verificação de Existência de Limite
		senao 
		{
			escreva("RESULTADO: O comportamento sugere EXISTÊNCIA DE LIMITE.\n")
		}
	}
}
```

---

## 6. Extensão Temática - Interpretação Gráfica e Estabilidade Computacional

### 6.1 Representação Gráfica da Superfície
![[Pasted image 20260309221946.png|600]]
![[Pasted image 20260312103543.png|600]]
### 6.2 Comportamento na Fronteira do Domínio

**O que acontece aos valores da função quando o input se aproxima da fronteira?**
Aproxima-se de zero que é o valor do limite nesse ponto.


**O comportamento é estável ou instável?**
É estável. Pois trata-se de um função exponencial e continua. 


### 6.3 Ligação Matemática-Geométrica-Computacional
Está função não é realista no âmbito da informatica porque não vai haver nada que esteja ao mesmo tempo a tender para 0 e para menos infinito.  

---

### 7 Conclusão
Após a resolução do problema a conclusão que chegamos é que como a função não era realista no âmbito da informática então fizemos uma alteração a função inicial, é só retirar o $\ln$ e a função já podia ser a representação tempo de respostas de um computador, em relação ao numero de utilizadores.





