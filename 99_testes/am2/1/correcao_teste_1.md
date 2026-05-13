---
tags:
  - tipo/correcao
  - contexto/AM2
disciplina: AM2
teste: "[[teste_am2_1]]"
resolucao: "[[Caderno sem título.pdf]]"
---

# Correção — Teste 1 — AM2

> [!info] Pontuação estimada
> **~3.5 / 20 valores**
> (Q1: 0.5 | Q2: 1.8 | Q3: 0 | Q4: 0.75 | Q5: 0.5 | Q6: 0 | Q7–10: 0)

---

## 1. Classificação de funções — 0.5 / 1

Tipos certos (escalar/vetorial). Mas a dimensão deve ser específica com base na função dada — não usar $\mathbb{R}^n$ ou $\mathbb{R}^m$ genérico. Exemplos: a) $\mathbb{R}^2 \to \mathbb{R}$, b) $\mathbb{R} \to \mathbb{R}^3$, c) $\mathbb{R}^2 \to \mathbb{R}$.

---

## 2. Domínio em R² — ~1.8 / 4

**a)** ✗ A restrição usada ($\neq 0$) é a de denominador. Para raiz quadrada a condição é $\geq 0$. O domínio não é o que escreveste.

**b)** ✓ Correto.

**c)** ⚠️ Condição correta ($x - y^2 > 0$). Mas a notação $]0,+\infty[\ \setminus \ldots$ não faz sentido — o domínio é uma região do plano $\mathbb{R}^2$, não um subconjunto de $\mathbb{R}$.

---

## 3. Domínio em R³ — 0 / 2

Não feito.

---

## 4. Limite por substituição — ~0.75 / 1.5

O limite em $(1,2)$ está correto. Faltou discutir a continuidade no ponto — verificar as 3 condições: $f$ definida em $(1,2)$, limite existe, e $\lim = f(1,2)$.

---

## 5. Estudo por caminhos — ~0.5 / 2.5

**Retas ($y = mx$):** ✗ O passo de cancelar o $m$ em $\dfrac{1-m}{1+m}$ está errado — $m$ não é fator comum da soma/diferença, não podes cancelar assim. O resultado correto é $\dfrac{1-m^2}{1+m^2}$, que depende de $m$ (ex: $m=0$ dá $1$, $m=1$ dá $0$).

**Parábolas ($y = mx^2$):** ✓ Correto. Resultado tende para $1$ independente de $m$.

**Conclusão "Existe limite":** ✗ Errada — decorre do erro nas retas. Com o cálculo correto das retas, a conclusão é que o limite **não existe**.

---

## 6. Limites iterados — 0 / 2

✗ Abordagem errada. O que escreveste parece uma aplicação da regra da derivada do quociente, o que não tem nada a ver com limites iterados. Os limites iterados calculam-se por substituição direta: primeiro substituis $y = 0$ e calculas em $x$, depois substituis $x = 0$ e calculas em $y$.

---

## 7–10 — 0 / 9

Não feitos.

---

## Pontos fracos a rever

- **Restrições de domínio:** distinguir $\geq 0$ (raiz) de $\neq 0$ (denominador) de $> 0$ (logaritmo)
- **Notação de domínio em $\mathbb{R}^2$:** usar $\{(x,y) \in \mathbb{R}^2 \mid \ldots\}$
- **Cancelamento algébrico:** não podes cancelar $m$ de $\dfrac{1-m}{1+m}$ — só podes cancelar fatores multiplicativos comuns
- **Limites iterados:** substituição direta, não derivação
- **Dimensões de funções:** identificar $n$ e $m$ concretos a partir da função dada
