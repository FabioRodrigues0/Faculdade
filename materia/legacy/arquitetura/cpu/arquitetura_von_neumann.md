---
date: 26-02-2026
tags:
  - tipo/conceito
  - area/arquitetura
  - conceito/cpu
  - contexto/ACOMP
disciplina: ACOMP
---
# Arquitetura de von Neumann

### Definição
Modelo de arquitetura de computador proposto por John von Neumann em 1945, onde o programa e os dados residem na mesma memoria (stored-program concept).

### Contexto
Base da maioria dos computadores modernos. Estudado em Arquitetura de Computadores.

### Explicacao
O conceito revolucionario e que tanto o programa como os dados partilham a mesma memoria, permitindo que programas sejam tratados como dados. Isto possibilita compiladores, interpretadores e programas que modificam outros programas.

### Funcionamento

#### Componentes Principais

| Componente | Funcao |
|------------|--------|
| [[cpu\|CPU]] | Executa as instrucoes do programa |
| Memoria | Armazena o programa e os dados |
| Input/Output (I/O) | Permite a comunicacao com o exterior |

#### System BUS

Os componentes sao interligados por um **System BUS**, composto por:

- **Control bus** - Controla o fluxo de dados e instruções
- **Address bus** - Identifica a localização dos dados e instruções na memoria
- **Data bus** - Transporta os dados e instruções

#### Ciclo de Execucao

```
Fetch -> Decode -> Execute -> (repetir)
```

1. **Fetch** - Buscar a instrucao da memoria
2. **Decode** - Descodificar a instrucao
3. **Execute** - Executar a operacao

### Propriedades

- Programa e dados na mesma memoria
- Execução sequencial de instruções
- Único barramento partilhado (gargalo de von Neumann)

> [!info] Gargalo de von Neumann
> A partilha do mesmo barramento para dados e instrucoes cria um bottleneck. Arquiteturas modernas usam caches separadas para mitigar este problema.

### Relacoes
- [[cpu]]
- [[isa]]
- [[memoria_mips]]
