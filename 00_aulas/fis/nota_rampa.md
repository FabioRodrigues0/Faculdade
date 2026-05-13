# Exemplo
### Dois blocos, cada um com peso $p$, encontram-se num plano inclinado de ângulo $\alpha$ com a horizontal, ligados entre si por um fio paralelo ao plano. O bloco superior está preso a um suporte fixo por outro fio, também paralelo ao plano. Despreze o atrito.

a) Faça o diagrama de forças de cada bloco.

b) Mostre que a tensão no fio que liga os dois blocos é $T_1 = p\sin\alpha$.

c) Mostre que a tensão no fio que liga o bloco superior ao suporte é $T_2 = 2p\sin\alpha$.

d) Determine a força normal do plano em cada bloco.

e) Verifique os resultados para $\alpha = 0°$ e $\alpha = 90°$.

---

# 🧠 Método padrão — Plano inclinado (SEM atrito)

## **PASSO 1 — Escolher eixos (crítico)**

👉 Isto resolve 80% da dificuldade:
- Eixo **$x$** → ao longo do plano
- Eixo **$y$** → perpendicular ao plano

---

## **PASSO 2 — Decompor o peso**

O peso $p = mg$ divide-se em:

- Paralelo ao plano:  
$$
p \sin\alpha  
$$  
- Perpendicular ao plano:  
$$  
p \cos\alpha  
$$

👉 Isto tens de saber automaticamente.

---

## **PASSO 3 — Identificar forças**

Para cada bloco:
- Peso decomposto
- Normal $N$
- Tensões ao longo do fio

---

## **PASSO 4 — Equilíbrio $a = 0$**

Como não há movimento:

$$ 
\sum F_x = 0 \quad \text{e} \quad \sum F_y = 0  
$$

---

# 🔍 Aplicação ao exercício

## 🧩 Estrutura do sistema

Tens:
- Dois blocos iguais
- Ambos puxados para baixo pelo peso $componente (p\sin\alpha)$
- Um fio entre eles → $T_1$
- Um fio ao suporte → $T_2$

---

# ✏️ a) Diagramas (explicação)

## Bloco de baixo:

Forças:
- $p\sin\alpha$ para baixo do plano  
- $T_1$ para cima do plano
- $N$ perpendicular

---

## Bloco de cima:

Forças:
- $p\sin\alpha$ para baixo
- $T_1$ para baixo — puxa-o para baixo
- $T_2$ para cima
- $N$

---

# ✏️ b) Mostrar $T_1 = p\sin\alpha$

Bloco de baixo:

$$  
\sum F_x = 0  
$$

$$ 
T_1 - p\sin\alpha = 0  
$$

$$  
\boxed{T_1 = p\sin\alpha}  
$$

---

# ✏️ c) Mostrar $T_2 = 2p\sin\alpha$

Bloco de cima:

$$ 
\sum F_x = 0  
$$
$$  
T_2 - T_1 - p\sin\alpha = 0  
$$

Substitui $T_1$:

$$ 
T_2 - p\sin\alpha - p\sin\alpha = 0  
$$

$$  
\boxed{T_2 = 2p\sin\alpha}  
$$

---

# ✏️ d) Força normal

Eixo perpendicular:

$$  
\sum F_y = 0  
$$

$$ 
N - p\cos\alpha = 0  
$$
$$  
\boxed{N = p\cos\alpha}  
$$

👉 Igual para os dois blocos **não há forças verticais extra**

---

# ✏️ e) Verificação (super importante no exame)

## Se $\alpha = 0°$:

- $\sin 0 = 0$
- $\cos 0 = 1$
$$  
T_1 = 0,\quad T_2 = 0,\quad N = p  
$$

✔ Plano horizontal → faz sentido

---

## Se $\alpha = 90°$:

- $\sin 90 = 1$
- $\cos 90 = 0$  
$$  
T_1 = p,\quad T_2 = 2p,\quad N = 0  
$$

✔ Plano vertical → sem contacto → sem normal

---

# ⚠️ ERROS TÍPICOS (os teus provavelmente vão estar aqui)

- Usar $mg\cos\alpha$ no eixo errado ❌
- Não inverter o sentido das tensões entre blocos ❌
- Não decompor o peso ❌
- Usar eixos horizontal/vertical em vez do plano ❌
    

---

# 🧠 Resumo ultra rápido (para teste)

1. Eixos → plano
2. Peso → $p\sin\alpha$ e $p\cos\alpha$
3. $\sum F = 0$
4. Resolver bloco a bloco