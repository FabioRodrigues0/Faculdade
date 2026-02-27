---
date: 25-02-2026
tags:
  - tipo/conceito
  - area/sistemas_digitais
  - contexto/ISD
disciplina: ISD
---
# VHDL

### Definição
**VHDL** (VHSIC Hardware Description Language) e uma linguagem de descrição de hardware usada para descrever o comportamento e estrutura de circuitos digitais.

### Contexto
Usada para sintese de circuitos em FPGA e ASIC. Permite simular antes de implementar.

### Funcionamento

#### Estrutura basica

Cada entidade tem duas partes:
1. **ENTITY**: define portas (interface)
2. **ARCHITECTURE**: descreve comportamento

```vhdl
ENTITY nome IS
  PORT (
    entrada : IN  tipo;
    saida   : OUT tipo
  );
END nome;

ARCHITECTURE comportamento OF nome IS
BEGIN
  -- logica aqui
END comportamento;
```

#### Modos de porta

| Modo | Direcao | Descricao |
|------|---------|-----------|
| IN | Entrada | So leitura |
| OUT | Saida | So escrita |
| BUFFER | Saida | Pode ser lida internamente |
| INOUT | Bidirecional | Leitura e escrita |

### Propriedades

#### Linguagem concorrente
- A ordem dos comandos **nao importa**
- Todos os comandos executam "em paralelo"
- Comandos sequenciais apenas dentro de PROCESS

#### Construcoes concorrentes
- `WHEN ELSE` - atribuicao condicional
- `WITH SELECT` - selecao multipla

#### Construcoes sequenciais (dentro de PROCESS)
- `IF ELSE`
- `CASE WHEN`

### Exemplos

> [!example]- Somador simples
> ```vhdl
> ENTITY soma IS
>   PORT (
>     a, b : IN  INTEGER RANGE 0 TO 7;
>     c    : OUT INTEGER RANGE 0 TO 7
>   );
> END soma;
> 
> ARCHITECTURE teste OF soma IS
> BEGIN
>   c <= a + b;
> END teste;
> ```

> [!example]- MUX 2:1
> ```vhdl
> ENTITY mux2 IS
>   PORT (
>     a, b : IN  STD_LOGIC;
>     sel  : IN  STD_LOGIC;
>     y    : OUT STD_LOGIC
>   );
> END mux2;
> 
> ARCHITECTURE rtl OF mux2 IS
> BEGIN
>   y <= a WHEN sel = '0' ELSE b;
> END rtl;
> ```

### Relações
- [[multiplexador]]
- [[flip_flop]]
- [[circuitos_ttl]]
