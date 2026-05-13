---
date: 25-02-2026
tags:
  - tipo/conceito
  - area/sistemas_digitais
  - conceito/circuitos
  - contexto/ISD
disciplina: ISD
---
# Mapa de Karnaugh

### Definição
Método gráfico para simplificação de funções booleanas. Organiza as variáveis numa grelha que facilita a identificação de agrupamentos.

### Contexto
Ferramenta fundamental para minimização de circuitos lógicos combinatórios.

### Funcionamento

#### Tamanho do mapa

| Variaveis | Celulas | Mapa |
|-----------|---------|------|
| 2 | 4 = 2² | 2x2 |
| 3 | 8 = 2³ | 2x4 |
| 4 | 16 = 2⁴ | 4x4 |

#### Estrutura do mapa (3 variáveis — ISD)

Para maquinas de estados com 2 flip-flops ($Q_1$, $Q_0$) e 1 entrada ($B$):

![[materia/legacy/assets/mapa_karnaugh|mapa_karnaugh|300]]

- **Colunas** (4 slots): da esquerda para a direita correspondem a $\bar{Q_0}\bar{Q_1}$, $\bar{Q_0}Q_1$, $Q_0 Q_1$, $Q_0 \bar{Q_1}$
- **Linhas** (2 slots): linha de cima = $\bar{B}$, linha de baixo = $B$
- **X**: don't-care (estado 11 inalcançável em maquinas de 3 estados)
- **Bordas**: etiquetas indicam onde a variável vale 1

#### Leitura das bordas

As etiquetas nas bordas indicam **onde a variável vale 1**:

- $Q_0$ aparece nas **duas colunas da direita** → nessas colunas $Q_0 = 1$
- $Q_1$ aparece nas **duas colunas centrais** → nessas colunas $Q_1 = 1$
- $B$ aparece na **linha de baixo** → nessa linha $B = 1$

### Propriedades

#### Regras de agrupamento

> [!important] Agrupar em potencias de 2
> Tamanhos validos: 1, 2, 4, 8, 16...

1. Agrupar o **maior numero possível** de 1s
2. Grupos podem ser: horizontais, verticais, ou retangulares
3. Grupos podem **envolver** as bordas (mapa e cíclico)
4. Cada 1 deve pertencer a pelo menos um grupo
5. Um 1 pode pertencer a **vários grupos**

#### Don't Care (d ou X)
- Estados que nunca ocorrem
- Podem ser tratados como 0 ou 1 conforme conveniente

### Exemplos

> [!example]- Exemplo: $D_1$ para maquina de 3 estados
> Tabela de transicao (controlador de zonas):
> 
> | PS | B | NS | $D_1$ |
> |:---:|:---:|:---:|:---:|
> | 00 | 0 | 00 | 0 |
> | 00 | 1 | 01 | 0 |
> | 01 | 0 | 01 | 0 |
> | 01 | 1 | 10 | 1 |
> | 10 | 0 | 10 | 1 |
> | 10 | 1 | 00 | 0 |
> | 11 | X | XX | X |
> 
> Mapa de Karnaugh para $D_1$:
> 
> |       |     |        | $Q_0$ | $Q_0$ |
> | :---: | :-: | :----: | :---: | :---: |
> |       |  0  |   1    |   X   |   0   |
> | $B$   |  0  |   0    |   X   |   1   |
> |       |     | $Q_1$  | $Q_1$ |       |
> 
> Agrupamentos:
> - Celulas com $Q_1=1$ na linha $\bar{B}$: grupo $Q_1 \cdot \bar{B}$
> - Celulas com $Q_0=1$ na linha $B$: grupo $Q_0 \cdot B$
> 
> **$D_1 = Q_0 \cdot B + Q_1 \cdot \bar{B}$**

> [!example]- Exemplo: $D_0$ para maquina de 2 estados
> Tabela de transicao (zonas 1 e 2 apenas):
> 
> | PS | B | NS | $D_0$ |
> |:---:|:---:|:---:|:---:|
> | 00 | 0 | 00 | 0 |
> | 00 | 1 | 01 | 1 |
> | 01 | 0 | 01 | 1 |
> | 01 | 1 | 00 | 0 |
> | 1X | X | XX | X |
> 
> Mapa de Karnaugh para $D_0$:
> 
> |       |     |        | $Q_0$ | $Q_0$ |
> | :---: | :-: | :----: | :---: | :---: |
> |       |  0  |   X    |   X   |   1   |
> | $B$   |  1  |   X    |   X   |   0   |
> |       |     | $Q_1$  | $Q_1$ |       |
> 
> Agrupamentos (aproveitando don't-cares):
> - $Q_0 \cdot \bar{B}$ (celula $Q_0=1, B=0$ com don't-cares)
> - $\bar{Q_0} \cdot B$ (celula $Q_0=0, B=1$ com don't-cares)
> 
> **$D_0 = \bar{Q_0} \cdot B + Q_0 \cdot \bar{B} = Q_0 \oplus B$**

### Relacoes
- [[multiplexador]]
- [[circuitos_ttl]]
