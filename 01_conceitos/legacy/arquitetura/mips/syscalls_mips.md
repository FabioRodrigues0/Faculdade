---
date: 26-02-2026
tags:
  - tipo/conceito
  - area/arquitetura
  - conceito/mips
  - contexto/ACOMP
disciplina: ACOMP
---
# Syscalls MIPS

### Definição
Chamadas ao sistema (system calls) em [[mips]] que permitem que programas interajam com o sistema operativo para entrada/saída e controlo.

### Contexto
Mecanismo essencial para I/O em programas Assembly MIPS.

### Funcionamento

#### Como Usar

1. Colocar código do serviço em `$v0`
2. Colocar argumentos nos registos apropriados
3. Executar `syscall`
4. Resultado (se houver) fica em `$v0` ou `$f0`

#### Tabela de Syscalls

| Servico | Codigo `$v0` | Argumentos | Resultado |
|---------|--------------|------------|-----------|
| Print integer | 1 | `$a0` = inteiro | - |
| Print float | 2 | `$f12` = float | - |
| Print string | 4 | `$a0` = endereco | - |
| Read integer | 5 | - | `$v0` = inteiro |
| Read float | 6 | - | `$f0` = float |
| Read string | 8 | `$a0`=buffer, `$a1`=max | - |
| Exit | 10 | - | - |

### Propriedades

- Syscalls sao sincronas (bloqueiam ate completar)
- Numeros de syscall especificos do simulador (MARS/SPIM)

### Exemplos

```mips
.data
msg: .asciiz "Digite um numero: "

.text
main:
    # Imprimir string
    li   $v0, 4
    la   $a0, msg
    syscall
    
    # Ler inteiro
    li   $v0, 5
    syscall
    move $t0, $v0        # Guardar em $t0
    
    # Imprimir inteiro
    li   $v0, 1
    move $a0, $t0
    syscall
    
    # Terminar
    li   $v0, 10
    syscall
```

### Relacoes
- [[mips]]
- [[registos_mips]]
- [[ponto_flutuante_mips]]
- [[funcoes_mips]]
