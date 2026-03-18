---
date: 26-02-2026
tags:
  - tipo/conceito
  - area/arquitetura
  - conceito/cpu
  - contexto/ACOMP
disciplina: ACOMP
---
# ISA (Instruction Set Architecture)

### Definição
Interface entre o hardware e o software que define o contrato entre o processador e os programas que nele executam.

### Contexto
Conceito fundamental em Arquitetura de Computadores. Define como programas comunicam com o hardware.

### Funcionamento

#### O que a ISA Define

| Aspecto                    | Descricao                                     |
| -------------------------- | --------------------------------------------- |
| **Instruções**             | Conjunto de operacoes que a CPU pode executar |
| **Registos**               | Numero, tipo e convencoes de uso              |
| **Tipos de dados**         | Tipos que a CPU pode manipular nativamente    |
| **Endereços**              | Regras de enderecamento e acesso a memoria    |
| **Arquitetura da memoria** | Organizacao e layout                          |
| **Interrupts/Exceptions**  | Como lidar com eventos inesperados            |
| **External I/O**           | Como comunicar com perifericos                |

#### Tipos de ISA

| Tipo | Caracteristicas | Exemplos |
|------|-----------------|----------|
| **CISC** | Instrucoes complexas, tamanho variavel | x86 (Intel, AMD) |
| **RISC** | Instrucoes simples, tamanho fixo | [[mips]], [[risc_v]], ARM |

### Propriedades

> [!info] RISC vs CISC
> Arquitecturas RISC favorecem simplicidade e eficiencia energetica. Arquitecturas CISC favorecem compatibilidade retroativa e densidade de codigo.

- **Compatibilidade** - Programas compilados para uma ISA funcionam em qualquer CPU que a implemente
- **Abstração** - Programadores não precisam conhecer detalhes do hardware
- **Inovação** - Fabricantes podem melhorar implementações mantendo compatibilidade

### Exemplos

**Formatos de instrução em [[mips]]:**
- **R-type** - Operações entre registos
- **I-type** - Operações com valores imediatos
- **J-type** - Saltos (jumps)

### Relações
- [[mips]]
- [[risc_v]]
- [[codificacao_instrucoes_mips]]
- [[cpu]]
