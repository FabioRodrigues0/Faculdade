---
tags:
  - contexto/FIS
  - area/fisica
---

# Física (FIS)

## Informação Geral

- **Código:** 88652
- **Sigla:** FIS
- **Nome completo:** Física
- **Curso:** Engenharia Informática — Licenciatura
- **Professora:** Mafalda Correia

## Conteúdo Programático

### Bloco 1 — Cinemática 1D
- Sistema Internacional de Unidades (SI): tempo (s), comprimento (m), massa (kg)
- Prefixos: quilo ($\times 10^3$), mega ($\times 10^6$), mili ($\times 10^{-3}$), micro ($\times 10^{-6}$), nano ($\times 10^{-9}$)
- Grandezas derivadas: velocidade (m/s), aceleração (m/s²), força (N), energia (J), potência (W)
- Velocidade média, velocidade instantânea, aceleração média, aceleração instantânea
- Relação posição–velocidade–aceleração via derivação e integração
- Movimento uniforme (MRU) e uniformemente variado (MRUV): $v = v_0 + at$, $x = x_0 + v_0t + \tfrac{1}{2}at^2$, $v^2 = v_0^2 + 2a\Delta x$
- Queda livre e lançamento vertical ($g \approx 9{,}8\ \text{m/s}^2$)

### Bloco 2 — Cinemática 2D e 3D
- Vetores posição $\vec{r}$, velocidade $\vec{v}$, aceleração $\vec{a}$ com componentes $\vec{i}$, $\vec{j}$, $\vec{k}$
- Deslocamento vetorial: $\Delta\vec{r} = \vec{r}(t_2) - \vec{r}(t_1)$
- Velocidade escalar: $v = \|\vec{v}\| = \sqrt{v_x^2 + v_y^2 + v_z^2}$
- Movimento de projéteis: decomposição em MRU (horizontal) e MRUV (vertical)
- Equações do projétil: $x = v_0\cos\theta \cdot t$, $y = v_0\sin\theta \cdot t - \tfrac{1}{2}gt^2$
- Altura máxima: $H = v_{0y}^2/(2g)$; Alcance: $R = v_0^2\sin(2\theta)/g$; $R_{max}$ para $\theta = 45°$
- Trajetória parabólica: $y = \tan\theta \cdot x - \dfrac{g}{2v_0^2\cos^2\theta} x^2$
- Movimento circular: $v = 2\pi r/T$, aceleração centrípeta $a_c = v^2/R$
- Aceleração tangencial e aceleração total: $a = \sqrt{a_c^2 + a_{tang}^2}$
- Velocidade relativa e adição vetorial de velocidades

### Bloco 3 — Dinâmica / Leis de Newton
- Segunda Lei de Newton: $\vec{F} = m\vec{a}$; Terceira Lei (ação-reação)
- Peso $P = mg$, força normal $N$, tensão em cabos
- Forças em planos inclinados: $F_\parallel = P\sin\alpha$, $F_\perp = P\cos\alpha$
- Força em função do tempo: integração para obter $v(t)$ e $x(t)$
- Elevadores e sistemas acelerados: $T = m(g \pm a)$

### Bloco 4 — Estática e Dinâmica com Cabos/Roldanas
- Equilíbrio estático: $\sum \vec{F} = 0$
- Tensões em fios e cabos com ângulos
- Sistemas de roldanas — Máquina de Atwood: $a = \dfrac{m_2 - m_1}{m_2 + m_1} g$
- Sistemas ligados por cabos; força de atrito (quando não desprezada)

## Formato dos Testes

> [!warning] Formato ainda não confirmado
> Ainda não há um enunciado de teste real. O que se sabe é deduzido das fichas de exercícios.

### Estrutura esperada (baseada nas fichas)
- Exercícios divididos em subalíneas a), b), c)... com progressão lógica
- Mistura de cálculo numérico e demonstração algébrica formal
- Possível pedido de esboços gráficos ($x(t)$, $v(t)$, $a(t)$, trajetória)
- Unidades sempre no SI
- Problemas com contexto físico real (não abstratos)

### Estilo das perguntas

#### Vocabulário típico
| Usa | Notas |
|-----|-------|
| "Determine..." | Cálculo direto |
| "Mostre que..." | Demonstração algébrica formal, não numérica |
| "Esboce o gráfico de..." | Raciocínio qualitativo |
| "Verifique para $\alpha = 0°$ e $\alpha = 90°$" | Casos extremos como verificação |
| "O que indica a balança?" | Aplicação de N2 em sistemas acelerados |

#### Exemplos de enunciados das fichas

**Cinemática 1D:**
```
"Um automóvel desloca-se com x = 2,40t² − 0,120t³.
Calcule: (a) a velocidade média entre 0 s e 10 s;
(b) a velocidade instantânea aos 0, 5 e 10 s;
(c) quando regressa ao repouso."
```

**Integração de aceleração:**
```
"A aceleração de uma partícula é a = 1,5t − 0,12t², com x(0) = 0 e v(0) = 0.
Determine v(t), a velocidade máxima e x(20)."
```

**Cinemática 2D/3D:**
```
"Uma partícula move-se com r = (2,0t − 3,0t²)i + (5,2 + 2,3t)j − 1,3t²k.
Determine: (a) velocidade média entre 2 s e 5 s; (b) v(t); (c) v(5); (d) distância à origem e velocidade escalar aos 5 s."
```

**Projéteis:**
```
"Um helicóptero voa a 60 m/s a 300 m de altitude e larga uma bomba.
(a) Quanto tempo demora a atingir o solo?
(b) Qual a distância horizontal percorrida?
(c) Onde está o helicóptero no momento do impacto?"
```

**Demonstração:**
```
"Mostre que a trajetória de um projétil lançado com direção não vertical é uma parábola."
```

**Dinâmica — elevador:**
```
"Um rapaz de 550 N está numa balança num elevador. A balança indica 450 N.
(a) Qual o sentido e módulo da aceleração?
(b) E quando indica 670 N?
(c) E quando indica 0 N — o rapaz tem razões para se preocupar? Porquê?"
```

**Estática — roldanas:**
```
"Um cabo passa numa roldana com 15 kg de um lado e 28 kg do outros.
Com que aceleração se move o sistema? Qual a tensão no cabo?"
```


### Características das fichas
- Resoluções detalhadas fornecidas com todos os passos intermédios
- O professor espera que o raciocínio completo seja mostrado
- Verificação de casos extremos é valorizada
- Mistura de contextos: pombo-correio, helicóptero, roda gigante, elevador, macaco na árvore, roldanas

## Ficheiros de Referência

### Fichas de exercícios
- `ficha1fisica.pdf` — Cinemática 1D
- `ficha2.pdf` — Cinemática 2D/3D e projéteis
- *(ficha 3 — enunciado reconstruído a partir da resolução)*
- `folha_4.pdf` — Estática e dinâmica com cabos/roldanas

### Resoluções
- `Resolução_folha1.pdf` — Resolução ficha 1
- `resolução_ficha2.pdf` — Resolução ficha 2
- `Resolução_ficha3.pdf` — Resolução ficha 3 (leis de Newton)
- `Resolução_ficha_4.pdf` — Resolução ficha 4

### Material teórico
- `apresen1.pptx.pdf` — Sebenta manuscrita (Mafalda Correia / José Noromba), 60 páginas
- `sebenta2_3.pdf` — Sebenta blocos 2 e 3
- `sebentas_4_5_6(PARTE1).pdf` — Sebenta blocos 4–6
