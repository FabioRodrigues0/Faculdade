---
tags:
  - tipo/progresso
  - contexto/AM2
disciplina: AM2
---

# Progresso de Testes — AM2

| Teste | Data | Tentadas | Estimativa | Por rever |
|-------|------|:--------:|:----------:|:---------:|
| [[1/teste_am2_1\|Teste 1]] | 2026-03-29 | 5/10 | ~3.5/20 | Q3, Q5(retas), Q6, Q7, Q8, Q9, Q10 |
| [[2/teste_am2_2\|Teste 2]] | 2026-03-31 | 7/10 | ~6/20 | Q2(esboços), Q3(raio), Q4(cond.3), Q5(fatorização), Q6, Q7, Q8, Q9, Q10 |
| [[3/teste_am2_3\|Teste 3]] | 2026-04-10 | 7/10 | ~7/15 | Q2c(faltou y≠1), Q2(notação 1D), Q4(cond.continuidade), Q5(faltou parábolas), Q6(incompleto), Q7(fatorização+sem conclusão), Q8, Q9, Q10 |
| [[4/teste_am2_4\|Teste 4]] | 2026-04-12 | 4/6 | ~5/20 | Q1(∂y errado, ∂x sem y), Q3(sin(xy)→sin(x)), Q4(definição não usada), Q5(sem quociente incremental), Q6(sqrt chain rule, b e c em falta) |
| [[5/teste_am2_5\|Teste 5]] | 2026-04-13 | 7/9 | ~10.5/20 | Q1(∪ em vez de ∧, esboço incompleto), Q3(não feita), Q4(método errado, y=mx para ponto fora da origem), Q6(sem 3 condições), Q8(a:y² derivado, b:expoente incompleto, c:errado), Q9(não feita) |

---

## Fichas e simulações recentes

| Trabalho | Data | Tentadas | Estado | Por rever |
|----------|------|:--------:|:------:|:---------:|
| [[ficha_2_1/Ficha-2-1.pdf\|Ficha 2-1]] | 2026-06-21 | 1-2 parcial | corrigida em Typst | regra da cadeia, quociente, variável constante, Bernoulli ainda separado |
| [[reforco_ficha_1_2/main.pdf\|Reforço Ficha 1 + Ficha 2]] | 2026-06-21 | 1-4 | correção parcial | confusão imagem vs esboço, domínio de soma de quadrados, reta excluída |
| [[simulacao_final_am2/Test-sim.pdf\|Simulação Final AM2]] | 2026-06-21 | 1-3 | correção parcial | domínio de log, elipse, interpretação geométrica de derivadas |
| [[simulacao_final_am2/Test-sim-2.pdf\|Simulação Final AM2 — continuação]] | 2026-06-21 | 4-6 parcial | correção parcial | domínio do disco vs densidade, Jacobiano, Bernoulli |

### Pontos fracos atuais — Simulações/Fichas

- **Imagem vs esboço:** imagem é o conjunto de valores de saída; esboço é desenho do domínio/região.
- **Domínio vs função integranda/densidade:** em integrais, $D$ vem da região indicada no enunciado; a função dentro do integral é o que se integra.
- **Disco de raio 2:** sempre $x^2+y^2\le 4$; o $4$ vem de $2^2$.
- **Polares/Jacobiano:** em polares, $dA=r\,dr\,d\theta$; o fator $r$ não pode faltar.
- **Bernoulli:** primeiro dividir para ficar na forma $y'+P(x)y=Q(x)y^n$; só depois identificar $P$, $Q$ e $n$.
- **Elipse vs circunferência:** se os coeficientes de $x^2$ e $y^2$ são diferentes, a região é geralmente uma elipse.
- **Interpretação geométrica:** derivadas parciais são inclinações/taxas de variação mantendo a outra variável fixa.

---

## Teste 5 — Pontos fracos identificados

- **Notação do domínio (operador lógico):** persistente — usar $\wedge$ (E), nunca $\cup$ (OU) entre condições do domínio
- **Limite por substituição vs caminhos:** erro novo — quando denominador $\neq 0$ no ponto, só substituição; caminhos só para pontos problemáticos (Q4 inteiramente perdida)
- **3 condições de continuidade:** persistente (teste 2, 3, 4, 5) — sem enumerar as 3 condições perde-se 0.5 val mesmo com cálculo certo
- **Derivadas parciais — manter variável constante:** erro persistente pelo 2.º teste consecutivo (teste 4 e 5) — em $\partial f/\partial x$, $y$ é constante e nunca se deriva
- **Quociente incremental em funções por ramos:** não feita pelo 2.º teste consecutivo

---

## Teste 4 — Pontos fracos identificados

- **Regra da cadeia em funções compostas:** erro persistente — $\sin(xy)$ exige $y\cos(xy)$ em relação a $x$; tratar $xy$ como $x$ é um erro grave que afetou Q3 e Q6
- **Derivada de raiz quadrada:** $(\sqrt{u})' = u'/(2\sqrt{u})$ — calcularam $2x$ e $2y$ em vez das derivadas corretas de $\sqrt{x^2+y^2}$ (Q6 anulada)
- **Definição de derivada em funções por ramos:** obrigatório usar o limite — Q4 inteiramente perdida (4 valores) por usar regra do quociente
- **Quociente incremental:** o processo com o limite é o que é avaliado — resultado certo sem método não chega (Q5)
- **Coeficientes em derivadas de potências:** $\frac{d}{dy}(3y^4)=12y^3$ não $4y^3$ — erro de coeficiente em Q1

---

## Teste 3 — Pontos fracos identificados

- **Notação do domínio 2D:** persiste desde o teste 1 — $Df$ tem de ser $\{(x,y)\in\mathbb{R}^2:\ldots\}$, nunca intervalos 1D
- **Limites iterados:** 3.º teste consecutivo com o mesmo erro — faltou sempre o limite externo e a conclusão explícita
- **Condições de continuidade:** nunca verificadas explicitamente após calcular o limite
- **Fatorização:** $x^2+m^2x^4=x^2(1+m^2x^2)$, não $x^2(m^2+x^2)$ — mesmo erro do teste 2
- **Esboços:** continuam a faltar nas alíneas de domínio
- **Esfera vs círculo:** em $\mathbb{R}^3$ a figura é sempre uma **esfera**

## Teste 2 — Pontos fracos identificados

- **Limites iterados:** erro persistente (2º teste consecutivo) — substituição direta, variável a variável
- **Fatorização de denominadores:** erro sistemático — $x^2 + m^2x^4 = x^2(1+m^2x^2)$, não $x^2(m^2+x^2)$; custou pontos em Q5 e Q7
- **Esboços de domínio:** em falta nas 3 alíneas de Q2 — pontos fáceis que se perdem
- **Condição 3 da continuidade:** verificar explicitamente que $\lim = f(\text{ponto})$
- **Domínio R³:** raio da esfera = $\sqrt{4} = 2$, não $4$

## Teste 1 — Pontos fracos identificados

- **Restrições de domínio:** confusão entre condição de raiz ($\geq 0$) e de denominador ($\neq 0$)
- **Notação de domínio em R²:** usar $\{(x,y) \in \mathbb{R}^2 \mid \ldots\}$, não intervalos de $\mathbb{R}$
- **Limites iterados:** o processo é substituição direta, não derivação
- **Teste dos caminhos:** cuidado com os quadrados ao simplificar famílias de retas ($y=mx$)
- **Dimensões das funções:** identificar o $n$ concreto, não usar genérico $\mathbb{R}^n$
