---
date: 26-02-2026
tags:
  - tipo/conceito
  - area/sistemas_digitais
  - conceito/circuitos
  - contexto/ISD
disciplina: ISD
---
# Circuitos Combinacionais

### Definição
Circuitos digitais onde a saída depende apenas das entradas atuais, sem memoria de estados anteriores.

$$\text{Saida} = f(\text{Entradas})$$

### Contexto
Base dos sistemas digitais. Usados em calculadoras, decodificadores, e como parte de sistemas sequenciais.

### Funcionamento

#### Portas Logicas Básicas

| Porta | Funcao | Expressao |
|-------|--------|-----------|
| AND | E logico | $F = A \cdot B$ |
| OR | OU logico | $F = A + B$ |
| NOT | Negacao | $F = \overline{A}$ |
| NAND | AND negado | $F = \overline{A \cdot B}$ |
| NOR | OR negado | $F = \overline{A + B}$ |
| XOR | OU exclusivo | $F = A \oplus B$ |

#### Teorema de De Morgan

$$\overline{A \cdot B} = \overline{A} + \overline{B}$$
$$\overline{A + B} = \overline{A} \cdot \overline{B}$$

#### Conversão Função -> Circuito

1. Identificar os termos (produtos ou somas)
2. Implementar cada termo com portas AND
3. Combinar termos com portas OR
4. Aplicar negações onde necessário

### Propriedades

- Sem memoria (stateless)
- Saída determinística
- NAND e NOR são portas universais

> [!note]- Notas manuscritas - Exercicios
> ![[circuitos_combinacionais_28.png]]
> ![[circuitos_combinacionais_29.png]]
> ![[circuitos_combinacionais_30.png]]
> ![[circuitos_combinacionais_31.png]]
> ![[circuitos_combinacionais_32.png]]
> ![[circuitos_combinacionais_33.png]]
> ![[circuitos_combinacionais_34.png]]
> ![[circuitos_combinacionais_35.png]]
> ![[circuitos_combinacionais_36.png]]
> ![[circuitos_combinacionais_37.png]]
> ![[circuitos_combinacionais_38.png]]

### Exemplos

**Alarme com 4 sensores** (ativa se qualquer sensor ativo):
$$F = S_0 + S_1 + S_2 + S_3$$

### Relacoes
- [[materia/legacy/sistemas_digitais/circuitos/mapa_karnaugh]]
- [[circuitos_ttl]]
- [[multiplexador]]
- [[demultiplexador]]
