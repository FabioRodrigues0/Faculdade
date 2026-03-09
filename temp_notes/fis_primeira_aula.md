# Preparação para a Primeira Aula de Física

> [!warning] Nota Temporaria
> Esta nota e para revisao antes da primeira aula. Apagar depois.

---

## Conceitos Base a Rever

A primeira aula de Física em Engenharia tipicamente começa com **Mecânica** e **Cinemática**.

---

## 1. Grandezas Físicas e Unidades

### Sistema Internacional (SI)

| Grandeza | Unidade SI | Simbolo |
|----------|------------|---------|
| Comprimento | metro | m |
| Massa | quilograma | kg |
| Tempo | segundo | s |
| Velocidade | metro por segundo | m/s |
| Aceleracao | metro por segundo ao quadrado | m/s² |
| Forca | newton | N = kg·m/s² |
| Energia/Trabalho | joule | J = N·m |

### Grandezas Escalares vs Vetoriais

- **Escalares**: so tem magnitude (ex: massa, temperatura, tempo)
- **Vetoriais**: magnitude + direção + sentido (ex: velocidade, forca, aceleração)

---

## 2. Cinemática - O Estudo do Movimento

> [!info] Definicao
> Cinematica estuda o movimento dos corpos **sem considerar as causas** (forcas).

### Conceitos Fundamentais

| Conceito | Definicao | Formula |
|----------|-----------|---------|
| **Posicao** ($x$) | Localizacao do corpo num referencial | - |
| **Deslocamento** ($\Delta x$) | Variacao da posicao (vetorial) | $\Delta x = x_f - x_i$ |
| **Distancia** | Comprimento total percorrido (escalar) | - |
| **Trajetoria** | Caminho descrito pelo corpo | - |

### Velocidade

$$v_{media} = \frac{\Delta x}{\Delta t} = \frac{x_f - x_i}{t_f - t_i}$$

$$v_{instantanea} = \lim_{\Delta t \to 0} \frac{\Delta x}{\Delta t} = \frac{dx}{dt}$$

### Aceleracao

$$a_{media} = \frac{\Delta v}{\Delta t} = \frac{v_f - v_i}{t_f - t_i}$$

$$a_{instantanea} = \lim_{\Delta t \to 0} \frac{\Delta v}{\Delta t} = \frac{dv}{dt} = \frac{d^2x}{dt^2}$$

---

## 3. Tipos de Movimento

### MRU - Movimento Retitineo Uniforme

- Velocidade constante ($a = 0$)
- Trajetoria retilinea

$$x(t) = x_0 + v \cdot t$$

### MRUV - Movimento Retitineo Uniformemente Variado

- Aceleracao constante ($a \neq 0$)
- Trajetoria retilinea

**Equacoes Horarias:**

$$v(t) = v_0 + a \cdot t$$

$$x(t) = x_0 + v_0 \cdot t + \frac{1}{2} a \cdot t^2$$

**Equacao de Torricelli** (sem tempo):

$$v^2 = v_0^2 + 2 \cdot a \cdot \Delta x$$

---

## 4. Movimento em 2D/3D

### Vetores Posicao e Velocidade

$$\vec{r}(t) = x(t)\hat{i} + y(t)\hat{j} + z(t)\hat{k}$$

$$\vec{v}(t) = \frac{d\vec{r}}{dt} = v_x\hat{i} + v_y\hat{j} + v_z\hat{k}$$

### Lancamento de Projeteis

Decomposicao em movimento independente:
- **Horizontal (x)**: MRU ($a_x = 0$)
- **Vertical (y)**: MRUV ($a_y = -g$)

$$x(t) = x_0 + v_{0x} \cdot t$$
$$y(t) = y_0 + v_{0y} \cdot t - \frac{1}{2}g \cdot t^2$$

Onde: $v_{0x} = v_0 \cos\theta$ e $v_{0y} = v_0 \sin\theta$

---

## 5. Movimento Circular

### Grandezas Angulares

| Grandeza | Simbolo | Relacao Linear |
|----------|---------|----------------|
| Posicao angular | $\theta$ | $s = r \cdot \theta$ |
| Velocidade angular | $\omega$ | $v = r \cdot \omega$ |
| Aceleracao angular | $\alpha$ | $a_t = r \cdot \alpha$ |

### Aceleracao Centripeta

Direcao: para o centro da trajetoria

$$a_c = \frac{v^2}{r} = \omega^2 \cdot r$$

### Periodo e Frequencia

$$T = \frac{2\pi}{\omega} \quad \text{(periodo)}$$

$$f = \frac{1}{T} = \frac{\omega}{2\pi} \quad \text{(frequencia)}$$

---

## 6. Referenciais

> [!important] Ponto Material vs Corpo Rigido
> - **Ponto material**: dimensoes despreziveis para o problema
> - **Corpo rigido**: dimensoes relevantes, forma nao deforma

### Sistema de Coordenadas

- **Cartesiano**: $(x, y, z)$ - mais comum
- **Polar**: $(r, \theta)$ - util em movimento circular
- **Cilindrico/Esferico**: problemas 3D especificos

---

## Formulas Essenciais (Resumo)

> [!note]- Cinematica 1D
> | Movimento | Equacoes |
> |-----------|----------|
> | MRU | $x = x_0 + vt$ |
> | MRUV | $v = v_0 + at$ |
> | MRUV | $x = x_0 + v_0t + \frac{1}{2}at^2$ |
> | MRUV | $v^2 = v_0^2 + 2a\Delta x$ |

> [!note]- Movimento Circular
> | Grandeza | Formula |
> |----------|---------|
> | Velocidade | $v = \omega r$ |
> | Aceleracao centripeta | $a_c = \frac{v^2}{r}$ |
> | Periodo | $T = \frac{2\pi}{\omega}$ |

---

## Dicas para a Aula

1. **Rever derivadas e integrais** - velocidade e aceleracao sao derivadas da posicao
2. **Atencao aos vetores** - decomposicao em componentes e essencial
3. **Unidades SI** - sempre converter antes de calcular
4. **Diagramas** - desenhar a situacao ajuda a visualizar o problema

---

## Topicos que Podem Surgir Depois

- [[Leis de Newton]] (Dinamica)
- [[Trabalho e Energia]]
- [[Conservacao do Momento Linear]]
- [[Oscilacoes Harmonicas]]
