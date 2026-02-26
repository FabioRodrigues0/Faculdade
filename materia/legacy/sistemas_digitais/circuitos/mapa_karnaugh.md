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

### Definicao
Metodo grafico para simplificacao de funcoes booleanas. Organiza os mintermos numa grelha que facilita a identificacao de agrupamentos.

### Contexto
Ferramenta fundamental para minimizacao de circuitos logicos combinatorios.

### Funcionamento

#### Tamanho do mapa

| Variaveis | Celulas | Mapa |
|-----------|---------|------|
| 2 | 4 = 2² | 2x2 |
| 3 | 8 = 2³ | 2x4 |
| 4 | 16 = 2⁴ | 4x4 |

#### Mapa 2 variaveis

```
    B
A   0  1
0 │ 0  1 │
1 │ 2  3 │
```

#### Mapa 3 variaveis

```
      BC
A    00  01  11  10
0  │ 0   1   3   2  │
1  │ 4   5   7   6  │
```

#### Mapa 4 variaveis

```
        CD
AB    00  01  11  10
00  │  0   1   3   2  │
01  │  4   5   7   6  │
11  │ 12  13  15  14  │
10  │  8   9  11  10  │
```

### Propriedades

#### Regras de agrupamento

> [!important] Agrupar em potencias de 2
> Tamanhos validos: 1, 2, 4, 8, 16...

1. Agrupar o **maior numero possivel** de 1s
2. Grupos podem ser: horizontais, verticais, ou retangulares
3. Grupos podem **envolver** as bordas (mapa e ciclico)
4. Cada 1 deve pertencer a pelo menos um grupo
5. Um 1 pode pertencer a **varios grupos**

#### Don't Care (d ou X)
- Estados que nunca ocorrem
- Podem ser tratados como 0 ou 1 conforme conveniente

### Exemplos

> [!example]- Simplificacao 3 variaveis
> Funcao: F = Σm(0,2,4,5,6)
> 
> ```
>       BC
> A    00  01  11  10
> 0  │ 1   0   0   1  │
> 1  │ 1   1   0   1  │
> ```
> 
> Agrupamentos:
> - Coluna 00: A̅B̅C̅ + AB̅C̅ = B̅C̅
> - Coluna 10: A̅BC̅ + ABC̅ = BC̅
> - Linha 1, colunas 00-01: AB̅
> 
> **F = B̅C̅ + BC̅ + AB̅ = C̅ + AB̅**

### Relacoes
- [[multiplexador]]
- [[circuitos_ttl]]
