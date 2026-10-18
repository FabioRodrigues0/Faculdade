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

## Âmbito dos Testes

> [!important] Matéria por momento de avaliação
> O **1.º momento** cobre apenas até à **Ficha 4** (inclusive). A **Ficha 5 — Atrito e Movimento Circular** não saiu no 1.º momento.
>
> O **2.º momento** deve incidir sobretudo da **Ficha 5 até ao fim**.
>
> O **teste final** cobre **toda a matéria**: equivale à junção do 1.º e do 2.º momento. Para simulações de final, não gerar testes curtos de 5/6 perguntas; usar cerca de **10 a 12 exercícios ou blocos de exercícios com alíneas**, com cobertura equilibrada entre a matéria inicial e a matéria posterior.
>
> Atualização da aula de dúvidas de 2026-06-30: o teste final terá **9 perguntas no total**. Dessas, **4 perguntas** vêm de Ficha 1, Ficha 2, Ficha 3 e Ficha 4. As outras **5 perguntas** vêm da matéria posterior, sobretudo dos exercícios indicados:
> - Ficha 5: exercícios 1, 2, 3 e 8
> - Ficha 6: exercícios 1, 2, 3, 6, 7, 8, 9, 16, 18, 19 e 20
> - Ficha 7: exercícios 2, 4, 5, 13, 14, 15 e 17
>
> Deve haver pelo menos um exercício de **molas**, exercícios onde seja preciso **derivar ou integrar**, e pode haver alíneas com valores incógnitos a descobrir por inversão de fórmulas.

Blocos abrangidos no 1.º momento:
> - Bloco 1 — Cinemática 1D
> - Bloco 2 — Cinemática 2D e 3D
> - Bloco 3 — Dinâmica / Leis de Newton
> - Bloco 4 — Estática e Dinâmica com Cabos/Roldanas

Blocos posteriores que entram no final:
- Ficha 5 — Atrito e Movimento Circular
- Ficha 6 — Trabalho e Energia Cinética
- Ficha 7 — Energia Mecânica, Conservação e Molas
- Conteúdos equivalentes das sebentas e apontamentos

## Instruções para /create-test

Ao gerar uma simulação de teste para FIS:

1. Ler pelo menos um dos PDFs de fichas listados em **Ficheiros de Referência** (fichas de exercícios e/ou resoluções)
2. Para testes do professor do modelo de 2023, usar esse teste sobretudo como referência de **estrutura e estilo**: enunciado direto, perguntas curtas, valores numéricos, cotações claras e sem notas explicativas no enunciado
3. Para o teste final, usar **9 perguntas**: 4 da matéria das Fichas 1 a 4 e 5 das Fichas 5 a 7, conforme atualização da aula de dúvidas
4. Misturar conceitos dentro da mesma pergunta através de alíneas, sobretudo quando isso aproximar o teste da estrutura real
5. Os exercícios podem ser inspirados nas fichas, sebentas e testes anteriores, com valores alterados
6. Quando for treino baseado na professora da turma, pode incluir **pelo menos um exercício copiado verbatim** de uma ficha ou sebenta, porque foi referido que pode sair um exercício exato
7. Quando for simulação do professor do modelo de 2023, evitar identificar no enunciado "retirado da ficha"; o teste real tende a apresentar só o problema
8. Seguir o estilo e vocabulário típico observado nos enunciados reais e nas fichas

## Formato dos Testes

> [!important] Exercício direto das fichas/aulas
> A professora confirmou que pode aparecer no teste um exercício que seja **cópia exata** de um exercício dos PDFs de aula ou das fichas. Estudar os exercícios das fichas e das sebentas é essencial — não basta saber a teoria.

> [!note] Modelo de 2023
> O teste de 2023 fornecido pelo utilizador corresponde ao **1.º momento**, portanto só serve diretamente para o estilo da primeira metade da matéria. Para o **final**, usar o mesmo tom e formato, mas aumentar a extensão para cobrir toda a matéria.

### Estrutura esperada
- Exercícios divididos em subalíneas a), b), c)... com progressão lógica
- Mistura de cálculo numérico e demonstração algébrica formal
- Possível pedido de esboços gráficos ($x(t)$, $v(t)$, $a(t)$, trajetória)
- Unidades sempre no SI
- Problemas com contexto físico real (não abstratos)
- Em simulações de final, preferir 10 a 12 blocos curtos em vez de 5 exercícios longos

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

## Exercícios das Fichas

> [!important] Fonte para /create-test
> A professora pode colocar um exercício **cópia exata** de uma ficha. Estes são os enunciados completos de todas as fichas.

### Ficha 1 — Cinemática 1D

1. Pombo-correio retirado do ninho, levado 5150 km, regressou 13,5 dias depois. Sentido positivo: ninho → ponto de libertação.
   - (a) Velocidade média do voo de regresso ao ninho (em ms⁻¹)?
   - (b) Velocidade média do trajecto completo?

2. Bicicleta percorre 15 km a 12 km/h, depois mais 15 km na mesma direcção. Qual a velocidade nos últimos 15 km para que a velocidade média total seja:
   - (a) 6 km/h?
   - (b) 18 km/h?

3. Dois corredores partem simultaneamente do mesmo ponto de uma pista circular de 200 m, em direcções opostas, a 6,20 m/s e 5,50 m/s. Quando se cruzam pela primeira vez:
   - (a) Há quanto tempo correm?
   - (b) Que distância percorreu cada um?

4. Automóvel com $x = 2{,}40t^2 - 0{,}120t^3$ a partir de $t = 0$ s.
   - (a) Velocidade média entre 0 s e 10 s.
   - (b) Velocidade nos instantes 0 s, 5 s e 10 s.
   - (c) Quanto tempo depois da partida retorna ao repouso?

5. Velocidade de uma partícula: $v = 3{,}0 + 0{,}10t^2$.
   - (a) Aceleração média entre 0 s e 5 s.
   - (b) Aceleração no instante 0 s e no instante 5 s.
   - (c) Esboce os gráficos de $v$ e $a$ em função do tempo para $t \in [0, 5]$ s.

6. Caça descola de porta-aviões, atinge 270 km/h em ~90 m. Aceleração constante. Calcule a aceleração e o tempo de descolagem.

7. Balão de ar quente sobe a 5 m/s; a 40 m de altitude larga um saco de areia.
   - (a) Posição do saco 0,25 s e 1,0 s após ser largado.
   - (b) Tempo até atingir o solo.
   - (c) Velocidade ao atingir o solo.
   - (d) Altitude máxima atingida pelo saco.
   - (e) Esboce os gráficos de $a$, $v$ e $x$ em função do tempo.

8. Aceleração: $a = 1{,}5t - 0{,}12t^2$; $x(0) = 0$ m, $v(0) = 0$ m/s. Determine:
   - (a) $v(t)$.
   - (b) Velocidade máxima.
   - (c) Posição no instante 20 s.

9. Barata move-se a 1,5 m/s, está 0,9 m à frente. Móvel a 1,20 m da posição inicial da barata. Qual a aceleração mínima para a apanhar antes de se esconder?

10. Automóvel atrás de camião, ambos em repouso, partem no mesmo instante: camião com $a = 2{,}1$ m/s², automóvel com $a = 3{,}4$ m/s². No momento da ultrapassagem, o camião já percorreu 40 m.
    - (a) Tempo até à ultrapassagem.
    - (b) Distância inicial entre os dois.
    - (c) Velocidade de cada um no momento da ultrapassagem.
    - (d) Esboce as posições em função do tempo no mesmo sistema de eixos.

11. Bola lançada do solo com $v_0$; simultaneamente, outra bola largada do repouso a altura $H$ verticalmente acima. Despreze resistência do ar.
    - (a) Tempo até colidirem (em função de $v_0$ e $H$).
    - (b) Valor de $H$ (em função de $v_0$ e $g$) para que a primeira bola tenha velocidade nula na colisão.

---

### Ficha 2 — Cinemática 2D/3D e Projéteis

1. Partícula com $\vec{r} = (2{,}0t - 3{,}0t^2)\vec{i} + (5{,}2 + 2{,}3t)\vec{j} - 1{,}3t^2\vec{k}$.
   - (a) Velocidade média entre 2,0 s e 5,0 s.
   - (b) Velocidade em função do tempo.
   - (c) Velocidade no instante 5,0 s.
   - (d) Distância à origem e velocidade escalar no instante 5,0 s.

2. Entre 0 s e 5 s, partícula tem velocidade média $\vec{v}_m = 2{,}5\vec{i} + 1{,}5\vec{j}$. Posição aos 5 s: $\vec{r} = 18{,}2\vec{i} - 3{,}0\vec{j}$. Determine a posição no instante 0 s.

3. Posição de uma partícula: $\vec{r} = bt^2\vec{i} + ct^3\vec{j}$, onde $b$ e $c$ são constantes positivas. Determine o(s) instante(s) em que o movimento tem a direcção da bissectriz dos quadrantes ímpares.

4. Avião a altitude constante. Em $t = 0$ s: $v_x = 90$, $v_y = 110$. Após 30 s: $v_x = -170$, $v_y = 40$.
   - (a) Esboce os dois vectores velocidade e o vector diferença.
   - (b) Componentes da aceleração média.
   - (c) Módulo, direcção e sentido da aceleração média.

5. Pássaro no plano $xy$: $x = 2{,}4t$, $y = 3{,}0 - 1{,}2t^2$.
   - (a) Esboce a trajectória.
   - (b) Velocidade e aceleração em função do tempo.
   - (c) Módulo, direcção e sentido da velocidade e aceleração em $t = 2{,}0$ s. Como interpreta o resultado?

6. Mostre que a trajectória de um projéctil lançado com direcção não vertical é uma parábola (desprezando resistência do ar e curvatura da Terra).

7. Helicóptero voa horizontalmente a 60 ms⁻¹ e larga uma bomba de 300 m de altitude.
   - (a) Tempo até a bomba atingir o solo.
   - (b) Distância horizontal percorrida.
   - (c) Componentes horizontal e vertical da velocidade ao atingir o solo.
   - (d) Esboce $x(t)$, $y(t)$, $v_x(t)$ e $v_y(t)$.
   - (e) Onde está o helicóptero no momento do impacto?

8. Projéctil lançado ao nível do solo, $v_0 = 60$ ms⁻¹, $\theta = 60°$ acima da horizontal.
   - (a) Componentes horizontal e vertical da velocidade inicial.
   - (b) Altura máxima.
   - (c) Alcance horizontal.
   - (d) Componentes de velocidade e aceleração no ponto mais alto.

9. Automóvel salta vala de 12 m usando rampa a 30°. Extremo da rampa: 3 m acima da vala. Local de aterragem: 1 m acima da vala. Qual a velocidade mínima ao deixar a rampa?

10. Bola de ping-pong desliza até escadas. Chega perpendicularmente às arestas dos degraus. Degraus de 30 cm × 30 cm. Velocidade inicial: 2,5 ms⁻¹. Qual o primeiro degrau que toca?

11. Guarda aponta dardo ao macaco e dispara; no mesmo instante o macaco larga o galho. Mostre que, se a velocidade for suficiente para o dardo chegar à árvore antes do macaco atingir o solo, o macaco é sempre atingido (independentemente da altura, distância e velocidade do dardo).

12. Fragmentos de explosão ao nível do solo encontrados num raio de 50 m. Determine a velocidade de projecção.

13. Terra em órbita circular em torno do Sol: $r = 1{,}50 \times 10^8$ km, período de 365 dias.
    - (a) Velocidade escalar em ms⁻¹.
    - (b) Direcção, sentido e módulo da aceleração.

14. Roda gigante de raio 14,0 m, sentido anti-horário. Passageiro no ponto mais baixo: $v = 3{,}0$ ms⁻¹, ganho de velocidade de 0,500 ms⁻². Determine módulo, direcção e sentido da aceleração.

15. Tapete rolante a 1,0 ms⁻¹, 35,0 m de comprimento. Utente caminha a 0,8 ms⁻¹ em relação ao tapete. Tempo para percorrer o tapete no mesmo sentido? E em sentido contrário?

16. Piloto quer voar de leste para oeste. Vento de 80 km/h de norte para sul. Velocidade do avião em relação ao ar: 320,0 km/h. Em que direcção deve apontar? Qual a velocidade em relação ao solo?

---

### Ficha 3 — Dinâmica / Leis de Newton

1. Duas forças: $F_1 = 9{,}0$ N a 60° e $F_2 = 6{,}0$ N a −53° com o eixo $xx$ positivo. Intensidade, direcção e sentido da resultante.

2. Bloco de gelo em plano horizontal sem atrito. Força horizontal de 80,0 N aplicada; em 5,0 s desloca-se 11,0 m.
   - (a) Massa do bloco.
   - (b) Distância percorrida nos 5,0 s após cessar a força.

3. Bloco de 0,5 kg em superfície sem atrito. Força de 0,6 N aplicada durante 2 s. Posição e velocidade aos 2 s? Se a força voltar a ser aplicada entre 5 s e 7 s, posição e velocidade aos 7 s?

4. Bloco de 32,5 kg com força resultante horizontal de 140 N. Aceleração? Distância em 10 s (partindo do repouso)? Velocidade ao fim de 10 s?

5. Força $F = 30 + 10t^2$ actua em objecto de 5 kg em repouso na origem em $t = 0$. Determine posição e velocidade em função do tempo.

6. Bola de peso 71 N em superfície sem atrito. Força horizontal de 160 N. Aceleração?

7. Aceleração da gravidade em Io (lua de Júpiter): 1,81 ms⁻². Melancia pesa 44,0 N na Terra. Massa? Peso em Io?

8. Bloco de 12,0 kg em superfície com atrito. Força de 40,0 N a 37° abaixo da horizontal. O bloco move-se. Reacção normal da superfície?

9. Esquiador em rampa de 26° é puxado para cima com velocidade constante por um cabo. Massa: 65 kg. Sem atrito. Tensão no cabo?

10. Bala de 1,80 g a 350 m/s penetra 0,130 m num tronco. Força de resistência constante. Tempo de imobilização? Valor da força de resistência?

11. Astronauta (105 kg, com equipamento) ligada a nave ($9{,}05 \times 10^4$ kg) por cabo. No espaço interestelar. Astronauta puxa o cabo com 80,0 N. Força que o cabo exerce na nave? Acelerações da nave e da astronauta?

12. Instrumento de 6,5 kg pendurado por cabo vertical numa nave espacial. Nave parte do repouso, alcança 276 m em 15,0 s com aceleração constante. Força que o cabo exerce sobre o instrumento?

13. Elevador de 2200 kg; cabos suportam máximo de 28000 N. Aceleração máxima para cima? E se estivesse na Lua ($g = 1{,}62$ m/s²)?

14. Cabo uniforme de peso $p$ pendurado verticalmente. Tensão na extremidade superior? Na inferior? No ponto médio?

15. Corrente de 3 elos de 300 g cada, suspensa verticalmente por fio. Tensão no fio: 12 N. Aceleração da corrente? Força do elo superior no elo do meio?

16. Objecto de massa $m$ com $x = At - Bt^3$. Força resultante em função do tempo?

17. Objecto de massa $m$ em repouso na origem. Em $t = 0$: $\vec{F} = (a + by)\vec{i} + ct\vec{j}$, com $\vec{r} = x\vec{i} + y\vec{j}$. Posição e velocidade em função do tempo.

---

### Ficha 4 — Estática e Dinâmica com Cabos/Roldanas

1. Homem segura piano de 220 kg que desliza a velocidade constante para baixo numa rampa de 10°. Sem atrito. Força aplicada na direcção da rampa? E horizontalmente?

2. Fio esticado entre dois pontos à mesma altura; bola suspensa no ponto médio. Tensão no fio = 75% do peso da bola. Qual o ângulo com a horizontal de cada lado?

3. Bola de 0,5 kg suspensa num ponto assimétrico do fio: de um lado 30°, do outro 45° com a horizontal. Tensão em cada lado?

4. Fio fixo ao tecto numa extremidade e à parede na outra. Objecto de peso $p$ suspenso a meio, sem deslizar. Lado parede-objecto: 30° com a horizontal (ascendente). Lado tecto: 45°. Tensões em cada lado?

5. Automóvel de 1130 kg em rampa de 25°, sem atrito, seguro por cabo que faz 30° com a rampa. Tensão no cabo? Força da rampa no automóvel?

6. Bola sólida de 45 kg, diâmetro 32 cm. Fio de 32 cm preso à superfície da bola; outra extremidade fixa a parede vertical. Tensão no fio? Força da bola na parede?

7. Dois blocos de peso $p$ cada num plano inclinado de ângulo $\alpha$, ligados por fio paralelo ao plano. Bloco superior preso a suporte por outro fio paralelo. Tensão em cada fio e força do plano em cada bloco em função de $p$ e $\alpha$. Verificar para $\alpha = 0°$ e $\alpha = 90°$.

8. Três trenós em fila (10 kg, 20 kg, 30 kg), unidos por cabos, puxados por força de 125 N. Superfície de gelo sem atrito. Tensão em cada cabo e aceleração do conjunto?

9. Cabo numa roldana: 15 kg de um lado, 28 kg do outro. Sem atrito. Como se move o sistema e com que aceleração? Tensão no cabo?

10. Avião reboca dois planadores (700 kg cada, resistência 2500 N cada). Tensão máxima no cabo avião–planador 1: 12000 N. Descolagem a 40 m/s. Extensão mínima da pista? Tensão no cabo entre planadores durante a aceleração?

11. Rapaz de 550 N numa balança dentro de elevador (massa total 850 kg). Balança indica 450 N. Como se move o elevador? Aceleração? E quando indica 670 N? E quando indica 0 N — há razões para se preocupar? Porquê? Tensão no cabo em cada situação?

12. Disco numa mesa de ar (sem atrito, 1,75 m de comprimento). Lançado a 3,8 m/s, sofre desvio lateral de 2,5 cm para a direita. Como está a mesa inclinada e com que inclinação?

---

### Ficha 5 — Atrito e Movimento Circular

1. Bloco de 11,2 kg empurrado horizontalmente. Coeficiente de atrito cinético: 0,2. Velocidade constante de 3,5 m/s.
   - (a) Força aplicada?
   - (b) Distância até imobilizar após cessar a força?

2. Bloco de 40 N em repouso. $\mu_e = 0{,}4$, $\mu_c = 0{,}2$.
   - (a) Sem força aplicada, força de atrito?
   - (b) Com força horizontal de 6 N, força de atrito?
   - (c) Força mínima para iniciar movimento?
   - (d) Força para manter velocidade constante após iniciar movimento?
   - (e) Com força de 18 N, força de atrito?

3. Caixa de 45 kg. Começa a mover-se com 313 N. Para velocidade constante de 25 cm/s precisa de 208 N.
   - (a) Coeficientes de atrito estático e cinético.
   - (b) Força para aceleração de 1,1 m/s².
   - (c) Na Lua ($g = 1{,}62$ m/s²): força para iniciar movimento? Aceleração com a força da alínea anterior?

4. Caixa de 85 N; velocidade diminui a 0,9 m/s². Força aplicada: componente horizontal 20 N, componente vertical 25 N para baixo. Coeficiente de atrito cinético?

5. Rampa: desnível vertical 2,50 m, distância horizontal 4,75 m. Homem desce duas caixas (48 kg e 32 kg) com cabo. $\mu_c$ entre rampa e caixa de 48 kg = 0,444; $\mu_c$ entre caixas = 0,800. Velocidade constante de 15 cm/s.
   - (a) Força com que o homem puxa o cabo?
   - (b) Força de atrito na caixa de 32 kg durante a descida?

6. Automóvel a 28,7 m/s; travão de mão imobiliza rodas. $\mu_c = 0{,}8$.
   - (a) Distância de travagem?
   - (b) Em pavimento molhado ($\mu_c = 0{,}25$), velocidade inicial para a mesma distância de travagem?

7. Bloco A (2,25 kg) na mesa, ligado a bloco B (1,30 kg) suspenso por fio numa roldana. $\mu_c = 0{,}45$ entre A e mesa. Sistema libertado do repouso. Tensão no fio e velocidade dos blocos após 3,0 cm?

8. Caixa de 25 kg num plano. $\mu_e = 0{,}35$, $\mu_c = 0{,}25$. Plano começa horizontal e inclina-se gradualmente.
   - (a) Ângulo em que começa a deslizar?
   - (b) Com o ângulo fixo nesse valor, aceleração da caixa e velocidade após 5 m?

9. Caixa de massa $m$ em superfície horizontal. $\mu_e$ e $\mu_c$. Força a ângulo $\theta$ abaixo da horizontal.
   - (a) Força para velocidade constante.
   - (b) Valor crítico de $\mu_e$ acima do qual é impossível mover a caixa nesta direcção.
   - (c) Repita (a) com a força a ângulo $\theta$ acima da horizontal.

10. Força de resistência de fluido: $F = Dv^2$.
    - (a) Pára-quedista de 50 kg com velocidade terminal 42 m/s. Valor de $D$?
    - (b) Para corpo humano em posição horizontal, $D = 0{,}25$ kg/m. Velocidade terminal de pára-quedista de 45 kg?

11. Curva de estrada horizontal, raio 220 m. Automóvel a 25 m/s.
    - (a) Coeficiente de atrito mínimo para não derrapar?
    - (b) Com gelo ($\mu_c = 1/3$ do anterior), velocidade máxima?

12. Curva de estrada de raio $R$ com inclinação lateral $\beta$. Sem atrito. Valor de $\beta$ para que automóvel a velocidade $v$ faça a curva?

13. Baloiços voadores: aro de raio 3 m a 6,5 m de altura, cabos de 5 m. Em movimento, cabos a 30° com a vertical. Período de uma volta completa? Passageiros de massas diferentes têm ângulos diferentes?

14. Roda gigante vertical, diâmetro 100 m, período 60 s.
    - (a) Velocidade dos passageiros.
    - (b) Passageiro de 882 N. Peso aparente no topo? No fundo?
    - (c) Período para peso aparente nulo no topo?
    - (d) Peso aparente no fundo nas condições de (c)?

15. Rapaz faz balde de água girar por cima da cabeça; distância do centro à superfície da água: 0,6 m. Velocidade mínima para a água não sair?

---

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

---

## Exemplos das Sebentas

> [!important]
> A professora confirmou que os testes podem incluir exercícios que sejam cópia exata de exemplos das sebentas ou das fichas. Todos os exemplos abaixo devem ser considerados candidatos diretos para os testes.

### Sebenta 1 — Cinemática 1D (`apresen1.pptx.pdf`)

> [!note]- Exemplo 1: Velocidade média — $x=3+2t$
> **Enunciado:** Dado $x=3+2t$ (x em metros, t em segundos):
> a) Esboce $x(t)$ para $t\in[0,4]$ s
> b) Calcule a velocidade média nos intervalos [0,2], [1,4], [1,2], [1,1.1] s
>
> **Resolução:**
> a) Reta com declive positivo, $x(0)=3$ m, $x(4)=11$ m
> b) Todos os intervalos: $v_m = 2$ m/s (função linear → velocidade constante)

> [!note]- Exemplo 2: Velocidade média — $x=3-2t$
> **Enunciado:** Dado $x=3-2t$ (x em metros, t em segundos):
> a) Esboce $x(t)$ entre $t=0$ e $t=4$ s
> b) Calcule $v_m$ em [1,4] e [1,1.1] s
>
> **Resolução:**
> a) Reta com declive negativo, $x(0)=3$ m, $x(4)=-5$ m
> b) $v_m[1,4] = -2$ m/s; $v_m[1,1.1] = -2$ m/s

> [!note]- Exemplo 3: Velocidade média — $x=t^2$
> **Enunciado:** Dado $x=t^2$ (x em metros, t em segundos):
> a) Esboce $x(t)$ entre $t=0$ e $t=3$ s
> b) Calcule $v_m$ nos intervalos [1,3], [1,2], [1,1.1], [1,1.01] s
>
> **Resolução:**
> a) Parábola, $x(0)=0$, $x(3)=9$ m
> b) $v_m[1,3]=4$ m/s; $v_m[1,2]=3$ m/s; $v_m[1,1.1]=2.1$ m/s; $v_m[1,1.01]=2.01$ m/s

> [!note]- Exemplo 4: Velocidade instantânea — $x=3+2t$
> **Enunciado:** Do Exemplo 1, $x=3+2t$. Determine a velocidade instantânea.
>
> **Resolução:** $v=\frac{dx}{dt}=2$ m/s (constante)

> [!note]- Exemplo 5: Velocidade instantânea — $x=3-2t$
> **Enunciado:** Do Exemplo 2, $x=3-2t$. Determine a velocidade instantânea.
>
> **Resolução:** $v=\frac{dx}{dt}=-2$ m/s (constante)

> [!note]- Exemplo 6: Velocidade instantânea — $x=t^2$
> **Enunciado:** Dado $x=t^2$. Determine a velocidade instantânea.
>
> **Resolução:** $v=\frac{dx}{dt}=2t$ m/s (velocidade não constante, depende de $t$)

> [!note]- Exemplo 7: Aceleração média — $x=3+2t$
> **Enunciado:** Dado $x=3+2t$. Calcule $a_m$ entre $t=1$ s e $t=3$ s.
>
> **Resolução:** $v=2$ m/s (constante) → $a_m=\frac{\Delta v}{\Delta t}=\frac{2-2}{3-1}=0$ m/s²

> [!note]- Exemplo 8: Aceleração média — $x=t^2$
> **Enunciado:** Dado $x=t^2$. Calcule $a_m$ nos intervalos [0,2], [1,4], [1,2], [1,1.1] s.
>
> **Resolução:** $v=2t$ → $a_m = \frac{\Delta v}{\Delta t} = \frac{2\Delta t}{\Delta t} = 2$ m/s² em todos os intervalos

> [!note]- Exemplo 9: Aceleração instantânea — $x=3+2t$
> **Enunciado:** Dado $x=3+2t$. Determine $v$ e $a$ instantâneas.
>
> **Resolução:** $v=2$ m/s; $a=\frac{dv}{dt}=0$ m/s²

> [!note]- Exemplo 10: Aceleração instantânea — $x=t^2$
> **Enunciado:** Dado $x=t^2$. Determine $v$ e $a$ instantâneas.
>
> **Resolução:** $v=2t$ m/s; $a=\frac{dv}{dt}=2$ m/s²

> [!note]- Exemplo 11: Posição cúbica — derivadas e valores
> **Enunciado:** Dado $x=3+2t+t^2+t^3$ (x em metros, t em segundos):
> a) Determine $v(t)$
> b) Determine $a(t)$
> c) Calcule os valores em $t=0$, $t=1$ e $t=2$ s
>
> **Resolução:**
> a) $v(t)=2+2t+3t^2$ m/s
> b) $a(t)=2+6t$ m/s²
> c)
> | $t$ (s) | $v$ (m/s) | $a$ (m/s²) |
> |---------|-----------|------------|
> | 0       | 2         | 2          |
> | 1       | 7         | 8          |
> | 2       | 18        | 14         |

> [!note]- Exemplo 12: Integração — $a=2-0.2t$
> **Enunciado:** $a=2-0.2t$ m/s², $v(0)=5$ m/s, $x(0)=0$ m.
> a) Determine $v(t)$ e $x(t)$
> b) Quando é que $v$ é máxima?
> c) Qual o valor de $v_{max}$?
> d) Qual a posição nesse instante?
>
> **Resolução:**
> a) $v(t)=2t-0.1t^2+5$ m/s; $x(t)=t^2-\frac{1}{30}t^3+5t$ m
> b) $v_{max}$ quando $a=0$ → $2-0.2t=0$ → $t=10$ s
> c) $v_{max}=v(10)=20-10+5=15$ m/s
> d) $x(10)=100-\frac{1000}{30}+50=\frac{350}{3}\approx117$ m

> [!note]- Exemplo 13: Integração — aceleração constante
> **Enunciado:** $a=5$ m/s², $x(0)=7$ m, $v(0)=3$ m/s. Determine $v(t)$ e $x(t)$.
>
> **Resolução:**
> $v(t)=3+5t$ m/s
> $x(t)=7+3t+\frac{5}{2}t^2$ m

> [!note]- Exemplo 14: Corredor com aceleração constante
> **Enunciado:** Um corredor passa por uma marca com $v_0=5$ m/s e acelera uniformemente a $a=0.2$ m/s². Ao fim de $t=3$ s:
> a) Qual a sua velocidade?
> b) Qual a distância percorrida?
>
> **Resolução:**
> a) $v=v_0+at=5+0.2\times3=5.6$ m/s
> b) $x=v_0t+\frac{1}{2}at^2=5\times3+\frac{1}{2}\times0.2\times9=15+0.9=15.9$ m

> [!note]- Exemplo 16: Queda livre — moeda em edifício
> **Enunciado:** Uma moeda cai do topo de um edifício de $25$ m. Desprezando a resistência do ar, quanto tempo demora a atingir o solo?
>
> **Resolução:**
> $y=\frac{1}{2}gt^2$ → $25=\frac{1}{2}\times9.8\times t^2$ → $t=\sqrt{\frac{50}{9.8}}\approx2.26$ s

> [!note]- Exemplo 17: Lançamento vertical — moeda para cima
> **Enunciado:** Uma moeda é lançada para cima desde o solo com $v_0=20$ m/s. Determine:
> a) O tempo total de voo
> b) A velocidade no regresso ao solo
> c) A altura máxima atingida
>
> **Resolução:**
> a) $t_{total}=\frac{2v_0}{g}=\frac{2\times20}{9.8}\approx4.08$ s $\approx 4$ s
> b) $v=-20$ m/s (módulo igual, sentido oposto)
> c) $y_{max}=\frac{v_0^2}{2g}=\frac{400}{19.6}\approx20.4$ m

---

### Sebenta 2+3 — Cinemática 2D (`sebenta2_3.pdf`)

> [!note]- Exemplo 1: Trajetória 2D — $\vec{r}(t)=(t+1)\vec{i}+t^2\vec{j}$
> **Enunciado:** Dado $\vec{r}(t)=(t+1)\vec{i}+t^2\vec{j}$ (metros, segundos). Determine as posições para $t=0,1,2,3$ s e esboce a trajetória.
>
> **Resolução:**
> | $t$ (s) | $\vec{r}$ (m)               |
> |---------|------------------------------|
> | 0       | $\vec{i}$                    |
> | 1       | $2\vec{i}+\vec{j}$           |
> | 2       | $3\vec{i}+4\vec{j}$          |
> | 3       | $4\vec{i}+9\vec{j}$          |

> [!note]- Exemplo 2: Vetores posição, distância e velocidade 2D
> **Enunciado:** $x=2-0.25t^2$, $y=t+0.025t^3$ (x,y em metros; t em segundos).
> a) Vetor posição em $t=2$ s
> b) Distância à origem em $t=2$ s
> c) Velocidade média entre $t=0$ e $t=2$ s
> d) Expressão de $\vec{v}(t)$
> e) Módulo e direção de $\vec{v}$ em $t=2$ s
>
> **Resolução:**
> a) $\vec{r}(2)=(2-1)\vec{i}+(2+0.2)\vec{j}=(1\vec{i}+2.2\vec{j})$ m
> b) $d=\sqrt{1^2+2.2^2}=\sqrt{5.84}\approx2.42$ m
> c) $\vec{v}_m=\frac{\Delta\vec{r}}{\Delta t}=\frac{(1-2)\vec{i}+(2.2-0)\vec{j}}{2}=(-0.5\vec{i}+1.1\vec{j})$ m/s
> d) $\vec{v}(t)=(-0.5t\vec{i}+(1+0.075t^2)\vec{j})$ m/s
> e) $\vec{v}(2)=(-1\vec{i}+1.3\vec{j})$ m/s; $v=\sqrt{1+1.69}\approx1.64$ m/s; $\theta\approx127.6°$ (2.º quadrante)

> [!note]- Exemplo 3: Aceleração 2D — mesmos dados do Exemplo 2
> **Enunciado:** Com $x=2-0.25t^2$, $y=t+0.025t^3$:
> a) Aceleração média entre $t=0$ e $t=2$ s
> b) Aceleração instantânea em $t=2$ s
> c) Direção de $\vec{a}$ em $t=2$ s
>
> **Resolução:**
> a) $\vec{a}_m=\frac{\Delta\vec{v}}{\Delta t}=(-0.5\vec{i}+0.15\vec{j})$ m/s²
> b) $\vec{a}(t)=(-0.5\vec{i}+0.15t\vec{j})$ m/s² → $\vec{a}(2)=(-0.5\vec{i}+0.3\vec{j})$ m/s²
> c) $\theta=\arctan\!\left(\frac{0.3}{-0.5}\right)\approx180°-30.96°\approx149°$

> [!note]- Exemplo 4: Projétil — bola lançada com ângulo
> **Enunciado:** Uma bola é lançada com $v_0=37$ m/s e $\theta=53.1°$.
> a) Em $t=2$ s: posição, velocidade e direção
> b) Instante e altura máxima
> c) Alcance horizontal
>
> **Resolução:**
> a) $x=v_0\cos\theta\cdot t=37\times0.6\times2=44.4$ m; $y=v_0\sin\theta\cdot t-\frac{1}{2}gt^2=37\times0.8\times2-\frac{1}{2}\times9.8\times4=59.2-19.6=39.6$ m
> $v_x=22.2$ m/s; $v_y=29.6-19.6=10$ m/s; $v=\sqrt{22.2^2+10^2}\approx24.35$ m/s; $\theta=\arctan(10/22.2)\approx24.2°$
> b) $v_y=0$ → $t_h=\frac{v_0\sin\theta}{g}=\frac{29.6}{9.8}\approx3.02$ s; $H\approx44.7$ m
> c) $R=\frac{v_0^2\sin 2\theta}{g}=\frac{37^2\times\sin(106.2°)}{9.8}\approx134.1$ m

> [!note]- Exemplo 5: Projétil lançado de janela
> **Enunciado:** Uma bola é lançada de uma janela a $8$ m de altura com $v=10$ m/s e ângulo $\theta=-20°$ (para baixo). Qual o alcance horizontal?
>
> **Resolução:**
> $x=v\cos\theta\cdot t$; $y=h+v\sin\theta\cdot t-\frac{1}{2}gt^2$
> Quando $y=0$: resolver para $t$, depois $x\approx9.21$ m

> [!note]- Exemplo 6: Decomposição de vetor — tangencial e normal
> **Enunciado:** $\vec{w}=4\vec{i}+7\vec{j}$, $\vec{u}=2\vec{i}+\vec{j}$ (vetor unitário da tangente). Determine $\vec{w}_t$ e $\vec{w}_n$.
>
> **Resolução:**
> $\hat{u}=\frac{\vec{u}}{|\vec{u}|}=\frac{2\vec{i}+\vec{j}}{\sqrt{5}}$
> $\vec{w}_t=(\vec{w}\cdot\hat{u})\hat{u}=\frac{(8+7)}{5}(2\vec{i}+\vec{j})=\frac{15}{5}(2\vec{i}+\vec{j})=6\vec{i}+3\vec{j}$
> $\vec{w}_n=\vec{w}-\vec{w}_t=(4-6)\vec{i}+(7-3)\vec{j}=-2\vec{i}+4\vec{j}$

> [!note]- Exemplo 7: Aceleração tangencial e normal — trajetória 2D
> **Enunciado:** Para $x=2-0.25t^2$, $y=t+0.025t^3$, decomponha $\vec{a}$ em componentes tangencial e normal em $t=2$ s.
>
> **Resolução:**
> $\vec{v}(2)=(-1\vec{i}+1.3\vec{j})$ m/s; $|\vec{v}|=1.64$ m/s; $\hat{u}_t=\frac{\vec{v}}{|\vec{v}|}$
> $\vec{a}(2)=(-0.5\vec{i}+0.3\vec{j})$ m/s²
> $a_t=\vec{a}\cdot\hat{u}_t$; $a_n=\sqrt{|\vec{a}|^2-a_t^2}$

> [!note]- Exemplo 8: MCU — Roda de Diversões
> **Enunciado:** Uma roda de diversões tem raio $R=5.0$ m e período $T=4.0$ s. Qual a aceleração centrípeta?
>
> **Resolução:**
> $v=\frac{2\pi R}{T}=\frac{2\pi\times5}{4}\approx7.85$ m/s
> $a_c=\frac{v^2}{R}=\frac{7.85^2}{5}\approx12.3$ m/s²

---

### Sebenta 4+5+6 — Dinâmica / Leis de Newton (`sebenta_4_5_6.pdf`)

> [!note]- Exemplo 9: Força resultante — sobreposição
> **Enunciado:** Determine a força resultante sobre um objeto com várias forças aplicadas.
>
> **Resolução:** $\vec{F}_{res}=\sum\vec{F}_i$ (decomposição em componentes x e y, depois módulo e direção)

> [!note]- Exemplo 10: Decomposição de forças
> **Enunciado:** Decomponha uma força em componentes cartesianas.
>
> **Resolução:** $F_x=F\cos\theta$; $F_y=F\sin\theta$

> [!note]- Exemplo 14: Automóvel a travar — 2.ª Lei de Newton
> **Enunciado:** Um automóvel com peso $P=2.5\times10^4$ N viaja com velocidade constante. De repente trava com força de travagem $F=-1.8\times10^4$ N. Determine a massa e a aceleração.
>
> **Resolução:**
> $m=\frac{P}{g}=\frac{2.5\times10^4}{9.8}\approx2551$ kg
> $a=\frac{F}{m}=\frac{-1.8\times10^4}{2551}\approx-7.06$ m/s²

> [!note]- Exemplo 16: Objeto pendurado por corda com e sem peso próprio
> **Enunciado:** Um objeto de $m=50$ kg está pendurado por uma corda.
> a) Desprezando o peso da corda, qual a tensão?
> b) Se a corda pesa 120 N, qual a tensão na extremidade inferior e superior?
>
> **Resolução:**
> a) $T=mg=50\times9.8=490$ N
> b) $T_{inf}=490$ N (só suporta o objeto); $T_{sup}=490+120=610$ N (suporta objeto + corda)

> [!note]- Exemplo 17: Objeto pendurado por 3 cabos
> **Enunciado:** Um objeto de massa $m$ está pendurado por 3 cabos: um vertical ($T_1$), um horizontal ($T_2$) e um inclinado a 60° ($T_3$). Determine as tensões.
>
> **Resolução:**
> Equilíbrio: $\sum F_x=0$, $\sum F_y=0$
> $T_1=mg$
> $T_2=\frac{\sqrt{3}}{3}mg$
> $T_3=\frac{2\sqrt{3}}{3}mg$

> [!note]- Exemplo 18: Automóvel em rampa — cabo
> **Enunciado:** Um automóvel de massa $m$ está em repouso numa rampa de ângulo $\alpha$, preso por um cabo. Determine a tensão no cabo e a reação normal.
>
> **Resolução:**
> $T=mg\sin\alpha$
> $R_N=mg\cos\alpha$

> [!note]- Exemplo 19: Carrinho em rampa ligado a balde por roldana
> **Enunciado:** Um carrinho de massa $m_C$ está numa rampa de 15°, ligado por fio a um balde de massa $m_B$ através de uma roldana. Sem atrito, o sistema move-se com velocidade uniforme. Determine $m_B$ em função de $m_C$.
>
> **Resolução:**
> $m_B g = m_C g\sin(15°)$
> $m_B = m_C\sin(15°)\approx0.26\,m_C$

> [!note]- Exemplo 20: Elevador a desacelerar
> **Enunciado:** Um elevador de 800 kg desce a 10 m/s e para em 25 m.
> a) Tensão no cabo
> b) Leitura de uma balança com uma pessoa de 65 kg
>
> **Resolução:**
> $a=\frac{v^2}{2d}=\frac{100}{50}=2$ m/s² (para cima, pois está a desacelerar a descer)
> a) $T-Mg=Ma$ → $T=M(g+a)=800\times(9.8+2)=9440$ N... 
> mas se $a$ está contra o movimento (desaceleração a descer → $a$ para cima):
> $T=M(g+a)=800\times11.8=9440$ N ✓
> b) $N=m(g+a)=65\times11.8=767$ N

> [!note]- Exemplo 21: Dois blocos com força aplicada — sem atrito
> **Enunciado:** $m_A=2$ kg e $m_B=1$ kg em superfície horizontal sem atrito. Força $F=12$ N aplicada sobre o sistema.
> a) Aceleração do sistema
> b) Força de $A$ sobre $B$
> c) Força de $B$ sobre $A$
>
> **Resolução:**
> a) $a=\frac{F}{m_A+m_B}=\frac{12}{3}=4$ m/s²
> b) $F_{AB}=m_B\cdot a=1\times4=4$ N
> c) $F_{BA}=4$ N (3.ª Lei de Newton — igual e oposta)

> [!note]- Exemplo 22: Dois objetos ligados por fio via roldana
> **Enunciado:** Objetos $m_A$ (sobre mesa) e $m_B$ (suspenso) ligados por fio via roldana na borda da mesa, sem atrito. Determine a aceleração e a tensão.
>
> **Resolução:**
> $a=\frac{m_B g}{m_A+m_B}$
> $T=\frac{m_A m_B}{m_A+m_B}g$

> [!note]- Exemplo 23: Bloco em superfície com atrito — força horizontal e inclinada
> **Enunciado:** Um bloco com $P=500$ N está numa superfície horizontal. Para iniciar o movimento são necessários 230 N; para manter o movimento uniforme, 200 N.
> a) Determine $\mu_e$ e $\mu_c$
> b) Se a força for aplicada a 30° acima da horizontal, qual a força mínima para iniciar e manter o movimento?
>
> **Resolução:**
> a) $\mu_e=\frac{230}{500}=0.46$; $\mu_c=\frac{200}{500}=0.40$
> b) Com força $F$ a 30°: $N=P-F\sin30°$; $F\cos30°=\mu N$
> Para iniciar: $F\approx209.8$ N; para manter: $F\approx187.6$ N

> [!note]- Exemplo 24: Inclinação até escorregamento
> **Enunciado:** Com o bloco do Exemplo 23 sem força aplicada, incline a superfície até o bloco escorregar. Determine o ângulo e a aceleração após escorregamento.
>
> **Resolução:**
> $\tan\alpha=\mu_e$ → $\alpha=\arctan(0.46)\approx24.7°$
> Após escorregamento: $a=g(\sin\alpha-\mu_c\cos\alpha)\approx0.54$ m/s²

> [!note]- Exemplo 25: Velocidade terminal em queda
> **Enunciado:** Uma pessoa de 65 kg cai com resistência do ar $f=Dv$ onde $D=0.25$ kg/m. Determine a velocidade terminal.
>
> **Resolução:**
> $v_t=\sqrt{\frac{mg}{D}}=\sqrt{\frac{65\times9.8}{0.25}}=\sqrt{2548}\approx50.5$ m/s

> [!note]- Exemplo 26: Pêndulo cónico
> **Enunciado:** Uma massa na extremidade de um pêndulo de comprimento $L$ descreve uma circunferência horizontal, com o fio inclinado de $\alpha$. Determine o período em função de $L$, $\alpha$ e $g$.
>
> **Resolução:**
> $T\cos\alpha=mg$; $T\sin\alpha=m\frac{v^2}{r}$ com $r=L\sin\alpha$
> $P_{er}=2\pi\sqrt{\frac{L\cos\alpha}{g}}$
