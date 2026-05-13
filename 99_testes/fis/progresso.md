---
tags:
  - contexto/FIS
  - tipo/progresso
disciplina: FIS
---

# Progresso — Física (FIS)

> [!important] Âmbito do 1.º teste
> O 1.º teste cobre apenas **Fichas 1 a 4** (Cinemática 1D/2D, Dinâmica, Estática com cabos/roldanas). **Ficha 5 (Atrito e Movimento Circular) não sai.**
>
> As pontuações abaixo já foram **reajustadas** para o âmbito real: questões de Ficha 5 foram removidas dos testes e as cotações recalculadas.

## Resumo por teste (ajustado ao âmbito do 1.º teste)

| Teste                      | Data       | Q. tentadas    | Pontuação (ajustada) | Equiv. /20 | Questões problemáticas                                                 |
| -------------------------- | ---------- | -------------- | -------------------- | ---------- | ---------------------------------------------------------------------- |
| [[1/teste_fis_1\|Teste 1]] | 2026-04-17 | 4/6            | ~7/20                | ~7/20      | Q4 (projétil — erro conceptual), Q5, Q6 (não feitas)                   |
| [[2/teste_fis_2\|Teste 2]] | 2026-04-17 | 2/6 (parcial)  | ~1/20                | ~1/20      | Q1 (gravidade ignorada), Q3–Q6 (não feitas)                            |
| [[3/teste_fis_3\|Teste 3]] | 2026-04-20 | 4/7 (parcial)  | ~4/20                | ~4/20      | Q3, Q5 (queda livre/projéteis em branco), Q6, Q7 (não feitas)          |
| [[4/teste_fis_4\|Teste 4]] | 2026-04-21 | 5/5 (parcial)  | ~4,1/13              | ~6,3/20    | Q2 (integração errada), Q3 (integrou em vez de derivar), Q4 (projétil) |
| [[6/teste_fis_6\|Teste 6]] | 2026-04-23 | 4/5 (parcial)  | ~4,8/17              | ~5,7/20    | Q3 (projétil abandonado), Q4 (elevador em branco), Q5 (massas erradas) |
| [[7/teste_fis_7\|Teste 7]] | 2026-04-23 | 6/7 (parcial)  | ~7,1/20              | ~7,1/20    | Q2 (condições iniciais esquecidas), Q5 (decomposição errada), Q6 (sem cálculos), Q7 (não feita — interrompido) |

**Média equivalente /20 (âmbito real):** ~5,2 valores.

---

## Ranking de prioridades (por ordem de urgência)

### 🔴 Prioridade máxima — erros persistentes

1. **Projéteis / movimento 2D com queda** — erro presente em **5 testes consecutivos** (Teste 1 Q4, Teste 2 Q1, Teste 3 Q3+Q5, Teste 4 Q4, Teste 6 Q3). Nunca foi executado até ao fim.
   - **O que falha:** decomposição horizontal/vertical, não aplicar $g$ na vertical, não extrair $t$ de $y = y_0 - \tfrac{1}{2}gt^2$.
   - **Acção:** Ficha 1 ex. 7, 8 + Ficha 2 ex. 7, 8, 9 — resolver mecanicamente, do início ao fim.

2. **Dinâmica — elevador (Ficha 4 ex. 11)** — em branco nos 2 testes em que apareceu (Teste 4 e Teste 6). É dos exercícios mais cotados e é **cópia direta** da ficha.
   - **Acção:** decorar o raciocínio de "balança lê N ⇒ $N - P = ma$" para os três casos (sobe, desce, queda livre).

### 🟠 Prioridade alta — erros graves mas pontuais

3. **Derivar vs integrar** (Teste 4 Q3) — erro conceptual muito grave: integrou $\vec{r}$ para obter $\vec{v}$.
   - **Regra de ouro:** $\vec{r} \xrightarrow{d/dt} \vec{v} \xrightarrow{d/dt} \vec{a}$.

4. **Integração elementar com condições iniciais** (Teste 4 Q2) — $\int 2\,dt = 2t$ (não $t^2$), e esqueceu $v(0)=5$. Era cópia do Exemplo 12 da Sebenta 1.
   - **Acção:** rever Exemplos 12–14 da Sebenta 1.

### 🟡 Prioridade média — gestão e execução

5. **Terminar o teste** — em todos os 5 testes, entre 2 a 4 valores foram perdidos em questões não tentadas.
   - **Estratégia:** escrever ao menos as equações de base em cada questão dá pontuação parcial.

6. **Leitura atenta dos enunciados** (Teste 4 Q5, Teste 6 Q5): $F_1 = 9{,}0$ N lido como $90$ N; $m_2 = 28$ kg lido como $10$ kg. Verificar sempre os dados antes de calcular.

7. **Módulo e direcção explícitos** — quando o enunciado os pede, dar só componentes $\vec{i},\vec{j}$ é metade da resposta.

### 🟢 Bem consolidado

- Cinemática 1D básica — derivadas e regresso ao repouso (Teste 1 Q1, Teste 6 Q1 perfeitos).
- Máquina de Atwood — fórmula bem aplicada (falha só nos dados).

---

## Teste 1 — Pontos fracos identificados

- **Queda livre / projéteis:** Erro conceptual grave — confundiu velocidade horizontal com movimento vertical. Usado MRU em vez de MRUV na queda, levando a tempo e distância completamente errados. Rever decomposição horizontal/vertical em projéteis.
- **Dinâmica e roldanas (Q5, Q6):** Não tentado. Estudar 2.ª Lei de Newton em sistemas ligados e fórmula da máquina de Atwood.
- **Questões incompletas:** Partes finais de Q1, Q2, Q3 não realizadas — limita muito a pontuação mesmo quando o raciocínio inicial estava correto.

---

## Teste 2 — Pontos fracos identificados

- **Gravidade após lançamento (erro persistente — 2.º teste consecutivo):** Em Q1, após o saco ser largado, o aluno definiu $a = 0$ (ignorou $g$), e usou MRU em vez de MRUV. O mesmo erro do helicóptero no Teste 1. Rever imediatamente: qualquer objecto em voo livre tem sempre $a = -g$ na vertical.
- **Posição inicial esquecida:** Usou $x_0 = 0$ em vez de $x_0 = 40\ \text{m}$ — o saco é largado a 40 m, não ao nível do solo.
- **Teste incompleto:** Apenas Q1 (com erros) e Q2a (correto) realizados; Q3–Q6 em branco.

---

## Teste 3 — Pontos fracos identificados

- **Projéteis e queda livre (erro persistente — 3.º teste consecutivo):** Q3 completamente em branco, Q5 praticamente em branco. Nenhuma equação cinemática vertical escrita. Resolver obrigatoriamente Ficha 1 (ex. 7, 8) e Ficha 2 (ex. 7, 8) antes do próximo teste.
- **Confusão $v(t)$ vs $x(t)$ — Q2c:** Calculou a velocidade em $t = 20$ s quando a pergunta pedia a posição. Faltou uma integração: $x(t) = \int v(t)\,dt$.
- **Terminologia cinemática — Q4c:** Confundiu "movimento uniforme" ($a = 0$) com "movimento uniformemente acelerado" ($a = \text{cte} \neq 0$). Rever definições do Bloco 1.
- **Metade do teste em branco:** Q5, Q6, Q7 não tentadas — 10 valores perdidos. Gerir o tempo ou pelo menos escrever as equações de base.

---

## Teste 4 — Pontos fracos identificados (âmbito ajustado)

- **Derivar vs integrar (Q3) — erro conceptual muito grave:** Integrou $\vec{r}(t)$ para tentar obter $\vec{v}(t)$ e depois integrou outra vez para obter $\vec{a}(t)$. A relação correcta é $\vec{r} \xrightarrow{d/dt} \vec{v} \xrightarrow{d/dt} \vec{a}$. Memorizar antes de qualquer novo teste.
- **Integração de constantes e condições iniciais (Q2) — erro persistente:** Escreveu $\int 2\,dt = t^2$ (errado — é $2t$) e esqueceu sistematicamente as constantes $v(0)=5$ e $x(0)=0$. Este exercício era cópia exacta do Exemplo 12 da Sebenta 1.
- **Projéteis (Q4) — erro persistente pelo 4.º teste consecutivo:** Questão praticamente em branco outra vez (apenas uma fórmula errada em (a); (b) e (c) vazias). Resolver obrigatoriamente Ficha 2 ex. 7, 8 e 9 antes do próximo teste, com decomposição horizontal/vertical explícita.
- **Leitura do enunciado e ordens de grandeza (Q5):** Usou $F_1 = 90$ N em vez de $9{,}0$ N (factor 10).
- **Ângulos negativos (Q5):** Inverteu os sinais de $\vec{F}_2$ em $-53°$ — não interiorizou que cos é par e sen é ímpar.
- **Módulo e direcção omissos (Q5):** Dar apenas componentes $\vec{i}, \vec{j}$ quando o enunciado pede módulo e direcção é perder metade dos pontos.

> [!note] Q6–Q8 originais (atrito + roda gigante) eram Ficha 5 — removidos do teste por estarem fora do âmbito do 1.º teste.

---

## Teste 6 — Pontos fracos identificados (âmbito ajustado)

- **Projéteis (erro persistente — 5.º teste consecutivo):** Q3 iniciada com a equação correta ($y = 300 - 4{,}9t^2$) mas abandonada antes de calcular $t$. Sabe montar o modelo mas não executa a álgebra final.
- **Elevador / Dinâmica N2 (Q4) — 5 valores em branco:** Exercício cópia direta da Ficha 4 ex. 11, completamente ignorado. É o exercício mais cotado do teste.
- **Massas erradas em Atwood (Q5a):** Usou $m_2 = 10\ \text{kg}$ em vez de $28\ \text{kg}$ — confirmar sempre os dados antes de calcular.
- **Questões em branco (Q4, Q5b):** 8 valores perdidos dentro do âmbito.

> [!note] Q6 original (roda gigante) era Ficha 5 — removida do teste por estar fora do âmbito do 1.º teste.

---

## Teste 7 — Pontos fracos identificados

- **Integração com condições iniciais (Q2) — erro persistente pelo 2.º teste consecutivo:** esqueceu de novo as constantes $v(0)=2$ e $x(0)=1$. Mesmo erro do Teste 4 Q2. Tem de ser memorizado: **cada integração introduz uma constante determinada pelas C.I.**
- **Decomposição de forças vs 2.ª Lei (Q5) — erro conceptual novo e grave:** dividiu cada força pela massa (12/3, 8/3) em vez de decompor em $F_x = F\cos\theta$, $F_y = F\sin\theta$. Confusão entre "decompor uma força" e "aplicar $\vec{F}=m\vec{a}$".
- **Aceleração em projétil (Q4d):** escreveu $a_x = 9{,}8$ m/s² — no projétil $a_x = 0$ sempre.
- **Elevador (Q6) — erro persistente pelo 3.º teste consecutivo:** respondeu apenas "move-se para baixo/cima" sem cálculos nem tensão. Exercício cópia direta da Ficha 4 ex. 11 — 4 valores perdidos. Em c) escreveu justificação incorrecta ("não está em movimento por isso é 0 N" quando na verdade é queda livre com cabo partido).
- **Teste interrompido — Q7 não feita:** 3 valores perdidos. Demonstração formal de $T_1 = p\sin\alpha$ e $T_2 = 2p\sin\alpha$ (Ficha 4 ex. 7) continua por treinar.
- **Ponto positivo:** Q1 e Q3 (cinemática por derivação) estão mecanicamente dominadas. O erro é quase sempre na **integração** e na **dinâmica**, não na derivação.
