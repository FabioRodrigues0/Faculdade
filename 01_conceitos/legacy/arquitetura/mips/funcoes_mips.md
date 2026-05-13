---
date: 26-02-2026
tags:
  - tipo/conceito
  - area/arquitetura
  - conceito/mips
  - contexto/ACOMP
disciplina: ACOMP
---
# Funções MIPS

### Definição
Mecanismo de chamada e retorno de funções (procedimentos) em [[mips]], usando convenções especificas de registos e stack.

### Contexto
Essencial para estruturar programas em Assembly e compreender a execução de código compilado.

### Funcionamento

#### Mecanismo de Chamada

1. **Caller** coloca argumentos em `$a0-$a3`
2. **Caller** usa `jal` para chamar (guarda retorno em `$ra`)
3. **Callee** executa e coloca resultado em `$v0-$v1`
4. **Callee** usa `jr $ra` para retornar

#### Convencao de Registos

| Tipo | Registos | Responsabilidade |
|------|----------|------------------|
| Argumentos | `$a0-$a3` | Caller prepara |
| Retorno | `$v0-$v1` | Callee preenche |
| Temporarios | `$t0-$t9` | Caller-saved |
| Persistentes | `$s0-$s7` | Callee-saved |

#### Uso da Stack

```mips
funcao:
    # Prologo
    addi $sp, $sp, -12    # Reservar 12 bytes
    sw   $ra, 8($sp)      # Guardar endereco retorno
    sw   $s0, 4($sp)      # Guardar $s0
    sw   $s1, 0($sp)      # Guardar $s1
    
    # Corpo da funcao
    
    # Epilogo
    lw   $s1, 0($sp)
    lw   $s0, 4($sp)
    lw   $ra, 8($sp)
    addi $sp, $sp, 12
    jr   $ra
```

### Propriedades

> [!warning] Guardar $ra
> Se uma funcao chama outra (incluindo recursao), DEVE guardar `$ra` na stack.

- Argumentos alem de 4 passam na stack
- Callee deve preservar `$s0-$s7`, `$sp`, `$fp`, `$ra`

### Exemplos

```mips
# Funcao soma(a, b) -> a + b
soma:
    add  $v0, $a0, $a1    # $v0 = $a0 + $a1
    jr   $ra

# Chamada
main:
    li   $a0, 5           # a = 5
    li   $a1, 3           # b = 3
    jal  soma             # Chamar soma(5, 3)
    # Resultado em $v0
```

### Relacoes
- [[mips]]
- [[registos_mips]]
- [[memoria_mips]]
- [[syscalls_mips]]
