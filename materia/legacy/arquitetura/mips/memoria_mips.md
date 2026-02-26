---
date: 26-02-2026
tags:
  - tipo/conceito
  - area/arquitetura
  - conceito/mips
  - contexto/ACOMP
disciplina: ACOMP
---
# Memoria MIPS

### Definicao
Organizacao da memoria na arquitetura [[mips]], dividida em segmentos com funcoes distintas.

### Contexto
Compreender o layout de memoria e essencial para programacao em Assembly e debugging.

### Funcionamento

#### Layout da Memoria

```
Enderecos Altos
+------------------+ 0xFFFFFFFF
|     Stack        | <- Cresce para baixo
|        v         |
|                  |
|        ^         |
|      Heap        | <- Cresce para cima
+------------------+
|   .data          | 0x10000000
+------------------+
|   .text          | 0x00400000
+------------------+
|   Reserved       | 0x00000000
+------------------+
Enderecos Baixos
```

#### Segmentos de Memoria

| Segmento | Enderecos | Descricao |
|----------|-----------|-----------|
| **Reserved** | 0x00000000 - 0x003FFFFF | Reservado ao S.O. |
| **.text** | 0x00400000 - 0x0FFFFFFF | Instrucoes do programa |
| **.data** | 0x10000000 - 0x7FFFFFFF | Dados estaticos |
| **Heap** | Apos .data | Memoria dinamica (cresce para cima) |
| **Stack** | Topo da memoria | Dados locais (cresce para baixo) |

#### Operacoes na Stack

```mips
# Push (guardar $t0 na stack)
addi $sp, $sp, -4    # Reservar 4 bytes
sw   $t0, 0($sp)     # Guardar valor

# Pop (recuperar para $t0)
lw   $t0, 0($sp)     # Carregar valor
addi $sp, $sp, 4     # Libertar 4 bytes
```

### Propriedades

> [!warning] Direcao da Stack
> A stack cresce para **baixo** (enderecos decrescentes). Para reservar espaco, **subtraimos** de `$sp`.

#### Alinhamento de Dados

| Tipo | Alinhamento |
|------|-------------|
| word | Endereco multiplo de 4 |
| half | Endereco par |
| byte | Qualquer endereco |

### Relacoes
- [[mips]]
- [[registos_mips]]
- [[funcoes_mips]]
- [[instrucoes_mips]]
