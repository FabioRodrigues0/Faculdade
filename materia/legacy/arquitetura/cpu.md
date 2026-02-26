---
date: 26-02-2026
tags:
  - tipo/conceito
  - area/arquitetura
  - conceito/cpu
  - contexto/ACOMP
disciplina: ACOMP
---
# CPU (Central Processing Unit)

### Definicao
Unidade Central de Processamento - o "cerebro" do computador, responsavel por executar as instrucoes dos programas. E um dos componentes principais da [[arquitetura_von_neumann]].

### Contexto
Componente central de qualquer computador. Estudado em Arquitetura de Computadores.

### Funcionamento

#### Componentes da CPU

| Componente | Funcao |
|------------|--------|
| **Registos** | Mantem uma copia dos dados do programa (acesso mais rapido) |
| **Control Unit** | Controla a execucao do programa, coordenando os outros componentes |
| **ALU** | Arithmetic Logic Unit - efetua calculos aritmeticos e logicos |
| **System Clock** | Sincroniza as operacoes da CPU atraves de pulsos regulares |

#### ALU (Arithmetic Logic Unit)

**Operacoes Aritmeticas:**
- Adicao, subtracao
- Multiplicacao, divisao
- Incremento, decremento

**Operacoes Logicas:**
- AND, OR, NOT, XOR
- Comparacoes
- Shifts (deslocamentos de bits)

#### Datapath

```
Registos -> ALU -> Registos
     ^               |
     |_______________|
```

### Propriedades

- Clock medido em Hz (ciclos por segundo)
- 1 GHz = 1 bilhao de ciclos/segundo
- O numero e tipo de registos e definido pela [[isa]]

> [!note] Clock e Desempenho
> Um clock mais rapido nao significa sempre melhor desempenho. O numero de ciclos por instrucao (CPI) e a eficiencia da arquitetura tambem importam.

### Relacoes
- [[arquitetura_von_neumann]]
- [[isa]]
- [[registos_mips]]
