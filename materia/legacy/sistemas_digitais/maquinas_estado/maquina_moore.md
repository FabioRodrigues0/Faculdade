---
date: 25-02-2026
tags:
  - tipo/conceito
  - area/sistemas_digitais
  - conceito/maquinas_estado
  - contexto/ISD
disciplina: ISD
---
# Maquina de Moore

### Definicao
Maquina de estados finitos onde a **saida depende apenas do estado atual**, nao das entradas.

$$\text{Saida} = f(\text{Estado})$$

### Contexto
Modelo de maquina de estados usado em sistemas digitais sequenciais. Alternativa a [[maquina_mealy]].

### Funcionamento

#### Diagrama de estados

```
     ╭───╮  x=0     ╭───╮
    ╱  A  ╲ ──────►╱  B  ╲
   │  /0   │       │  /1   │
    ╲     ╱ ◄──────╲     ╱
     ╰───╯   x=1    ╰───╯
```

- Estado A: saida = 0
- Estado B: saida = 1
- Transicoes dependem da entrada x

#### Tabela de estados

| Estado Atual | Entrada | Proximo Estado | Saida |
|--------------|---------|----------------|-------|
| A | 0 | B | 0 |
| A | 1 | A | 0 |
| B | 0 | B | 1 |
| B | 1 | A | 1 |

> [!info] A saida e definida pelo estado, nao pela transicao

#### Implementacao com [[flip_flop|Flip-Flops]]

1. Codificar estados (ex: A=00, B=01)
2. Criar tabela de transicao
3. Simplificar com [[mapa_karnaugh]]
4. Implementar com FF-D ou FF-JK

### Propriedades

#### Moore vs [[maquina_mealy|Mealy]]

| Aspeto | Moore | Mealy |
|--------|-------|-------|
| Saida depende de | Estado | Estado + Entrada |
| Numero de estados | Mais | Menos |
| Estabilidade | Mais estavel | Pode ser instavel |
| Velocidade | Mais lenta | Mais rapida |

> [!tip] Quando usar Moore
> - Quando a estabilidade da saida e importante
> - Quando as saidas nao devem ter glitches

### Exemplos

> [!example]- Contador 0-1-2-3 (Aula 2 Dez 2020)
> ![[moore_122.png]]
> ![[moore_123.png]]
> ![[moore_124.png]]
> ![[moore_125.png]]

> [!note]- Mapas de Karnaugh e Circuitos
> ![[moore_126.png]]
> ![[moore_127.png]]
> ![[moore_128.png]]
> ![[moore_129.png]]

### Relacoes
- [[maquina_mealy]]
- [[flip_flop]]
- [[mapa_karnaugh]]
- [[circuitos_combinacionais]]
