---
date: 25-02-2026
tags:
  - tipo/conceito
  - area/sistemas_digitais
  - conceito/maquinas_estado
  - contexto/ISD
disciplina: ISD
---
# Maquina de Mealy

### Definição
Maquina de estados finitos onde a **saída depende do estado atual E da entrada**.

$$\text{Saida} = f(\text{Estado}, \text{Entrada})$$

### Contexto
Modelo de maquina de estados usado em sistemas digitais sequenciais. Alternativa a [[maquina_moore|maquina de moore]].

### Funcionamento

#### Diagrama de estados

![[tabela_de_estados_mealy.excalidraw|150]]

- Notação: **entrada/saída** nas transições
- A saída e indicada na seta, não no estado

#### Tabela de estados

| Estado Atual | Entrada | Proximo Estado | Saida |
|--------------|---------|----------------|-------|
| A | 0 | B | 0 |
| A | 1 | A | 0 |
| B | 0 | B | 0 |
| B | 1 | A | 1 |

> [!info] A saida muda imediatamente com a entrada

#### Implementacao

1. Codificar estados
2. Criar tabela de transicao com saidas
3. Simplificar com [[materia/legacy/sistemas_digitais/circuitos/mapa_karnaugh]]
4. Circuito de saida depende de estado E entrada

### Propriedades

#### Mealy vs [[maquina_moore|Moore]]

| Aspeto | Mealy | Moore |
|--------|-------|-------|
| Saida depende de | Estado + Entrada | Apenas Estado |
| Numero de estados | Menos | Mais |
| Resposta | Mais rapida | Mais lenta |
| Estabilidade | Pode ter glitches | Mais estavel |

> [!tip] Quando usar Mealy
> - Quando precisa de resposta rapida
> - Quando o numero de estados deve ser minimizado

### Exemplos

> [!example]- Detetor de sequencia "110"
> ```
>      0/0        1/0       1/0
> ╭───╮──→╭───╮──→╭───╮──→╭───╮
> │ A │   │ B │   │ C │   │   │
> │   │   │   │   │   │   │   │
> ╰───╯←──╰───╯   ╰───╯   ╰───╯
>   0/0              0/1
> ```
> Saida = 1 quando deteta "110"

> [!example]- Aula 9 Dez 2020 - Detecao de sequencias
> ![[mealy_129.png]]
> ![[mealy_130.png]]
> ![[mealy_131.png]]
> ![[mealy_132.png]]
> ![[mealy_133.png]]

### Relações
- [[maquina_moore]]
- [[flip_flop]]
- [[materia/legacy/sistemas_digitais/circuitos/mapa_karnaugh]]
- [[circuitos_combinacionais]]
