---
date: 26-02-2026
tags:
  - tipo/conceito
  - area/arquitetura
  - conceito/mips
  - contexto/ACOMP
disciplina: ACOMP
---
# MIPS

### Definição
MIPS (Microprocessor without Interlocked Pipeline Stages) e uma arquitetura de processador [[isa|RISC]] desenvolvida nos anos 80, amplamente usada no ensino de arquitetura de computadores.

### Contexto
Arquitetura de referencia em cursos universitarios devido a sua simplicidade e elegancia. Criada por John Hennessy em Stanford.

### Funcionamento

#### Caracteristicas

| Aspecto | Especificacao |
|---------|---------------|
| Tipo | RISC (Reduced Instruction Set Computer) |
| Tamanho | 32 bits (versoes mais recentes: 64 bits) |
| Registos | 32 registos de 32 bits |
| Instrucoes | Tamanho fixo de 32 bits |

#### Tipos de Dados

| Tipo | Tamanho | Descricao |
|------|---------|-----------|
| `.word` | 4 bytes (32 bits) | Inteiro padrao |
| `.half` | 2 bytes (16 bits) | Meio word |
| `.byte` | 1 byte (8 bits) | Byte individual |
| `.float` | 4 bytes | Ponto flutuante simples |
| `.double` | 8 bytes | Ponto flutuante duplo |

#### Enderecamento

- **Enderecos de 32 bits** (4 bytes)
- **Little endian** - Bit menos significativo no endereco menor
- **Alinhamento**: word (mult. 4), half (par), byte (qualquer)

#### Estrutura de um Programa

```mips
# Comentario
.data           # Segmento de dados
    A: .word 10
    msg: .asciiz "Hello"

.text           # Segmento de codigo
main:
    lw $s0, A
    add $s2, $s0, $s1
```

### Propriedades

- Instruções de tamanho fixo (32 bits)
- Arquitetura load/store (operações apenas em registos)
- Pipeline de 5 estágios

> [!info] MIPS e RISC-V
> A MIPS Technologies anunciou transicao para designs baseados em [[risc_v]], reconhecendo as vantagens do modelo open-source.

### Relacoes
- [[registos_mips]]
- [[memoria_mips]]
- [[instrucoes_mips]]
- [[codificacao_instrucoes_mips]]
- [[funcoes_mips]]
- [[syscalls_mips]]
- [[risc_v]]
- [[mips_vs_riscv]]
