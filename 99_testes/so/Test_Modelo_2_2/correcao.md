---
tags:
  - contexto/SO
  - tipo/correcao
disciplina: SO
teste: teste_SO_3_2026
data_resolucao: 2026-06-16
---

# Correção — Teste SO 3 (Modelo 2_2)

## Resultado

| Métrica | Valor |
|---------|-------|
| Acertos | **23 / 40** (57.5%) |
| Erros | 17 |
| Pontos brutos | 23 × 0.5 = **11.5 val** |
| Penalização (25%) | 17 × 0.5 × 0.25 = **2.125 val** |
| **Nota final** | **9.375 / 20** |

> Comparação Teste Modelo II (11/06): 15/40 = ~4.4/20 → **+5 valores**.
> Continua *abaixo* de 9.5 (mínimo p/ aprovação). Faltam ~17% acertos extra.

---

## Mapa Respostas

| Q | User | Correta | Status | Tema |
|---|------|---------|--------|------|
| 1 | D | D | ✓ | PTBR — Registo tabela páginas |
| 2 | B | B | ✓ | Paginação pura sem TLB = 2×RAM |
| 3 | C | **B** | ✗ | Bit validade |
| 4 | B | **D** | ✗ | Best-Fit |
| 5 | D | **A** | ✗ | Segunda Tentativa |
| 6 | A | **B** | ✗ | Paginação multi-nível |
| 7 | A | A | ✓ | Read-Only trap |
| 8 | A | **B** | ✗ | Ready→Running (dispatcher) |
| 9 | A | A | ✓ | I/O-bound |
| 10 | A | A | ✓ | Prioridade não-interrompível |
| 11 | D | D | ✓ | Throughput |
| 12 | B | B | ✓ | SJF ótimo |
| 13 | B | B | ✓ | Média exponencial |
| 14 | C | **D** | ✗ | Time-Sharing = preempção periódica |
| 15 | A | **B** | ✗ | WSClock |
| 16 | D | D | ✓ | Mecanismo vs política |
| 17 | A | A | ✓ | Bit modificação (dirty) |
| 18 | C | C | ✓ | Filas multinível — inanição |
| 19 | D | **B** | ✗ | Frag. interna vs externa |
| 20 | C | C | ✓ | LRU |
| 21 | C | C | ✓ | Segmentação blocos variáveis |
| 22 | A | A | ✓ | RR quantum esgota → Ready |
| 23 | C | C | ✓ | Waiting → Ready (pós I/O) |
| 24 | C | **D** | ✗ | Escalonador Longo Prazo |
| 25 | D | **B** | ✗ | Inanição prioridade preemptivo |
| 26 | A | A | ✓ | LRU > FIFO mas custo maior |
| 27 | D | **B** | ✗ | FIFO 3 frames → 9 faults |
| 28 | D | D | ✓ | Ótimo precisa futuro |
| 29 | A | **B** | ✗ | EAT TLB 95% = 115 ns |
| 30 | A | **C** | ✗ | Segmentação = Segmento+Offset |
| 31 | C | **B** | ✗ | SJF P1=10,P2=5,P3=8 → 6 ms |
| 32 | C | C | ✓ | RR quantum→∞ ≈ FCFS |
| 33 | C | C | ✓ | RR p/ sistemas interativos |
| 34 | A | **B** | ✗ | LRU 4 frames → 6 faults |
| 35 | A | **B** | ✗ | EAT TLB 98% = 137.4 ns |
| 36 | A | A | ✓ | Clock = bit referência |
| 37 | D | D | ✓ | SRTF → P1→P3→P2 |
| 38 | B | B | ✓ | RR q=4 termina P2 primeiro |
| 39 | A | A | ✓ | Global = melhor balanceamento |
| 40 | A | **C** | ✗ | TLB miss → Tabela Páginas |

---

## Erros por Categoria

### 🔴 Conceitos Memória/Paginação (8 erros)
- **Q3** Bit validade: B — *página está em RAM* (não só "modificada recentemente")
- **Q6** Paginação multi-nível: B — *mais acessos RAM por tradução*
- **Q14** Time-Sharing: D — *preempção via interrupções periódicas* (clock)
- **Q19** Frag interna/externa: B — *interna = bloco fixo sobra; externa = não contígua possível*
- **Q30** Segmentação endereço: C — *Segmento + Offset* (Página+Offset é paginação)
- **Q40** TLB miss: C — vai à *Tabela de Páginas* em RAM

### 🔴 Algoritmos Substituição (3 erros)
- **Q4** Best-Fit: D — *tamanho mais próximo do pedido*
- **Q5** Segunda Tentativa: A — *inspeciona bit referência, limpa se 1*
- **Q15** WSClock: B — *bit ref=0 + idade > limiar*

### 🔴 Escalonamento (4 erros)
- **Q8** Dispatcher: B — *Ready→Running é decisão do escalonador*
- **Q24** Long-term scheduler: D — *carrega processos do disco→RAM* (não é short-term)
- **Q25** Inanição prioridade preempt: B — *baixa prio raramente acede* (D inverte o problema)

### 🔴 Cálculos (5 erros — antes não havia muitos cálculos!)
- **Q27** FIFO 3 frames refs 1,2,3,4,1,2,5,1,2,3,4,5 → **9 faults** (user pôs 11)
- **Q29** EAT: $0.95 × (10+100) + 0.05 × (10+200) = 115$ ns
- **Q31** SJF: ordem P2(5)→P3(8)→P1(10), espera = (0+5+13)/3 = **6 ms**
- **Q34** LRU 4 frames refs 7,0,1,2,0,3,0,4,2,3,0,3,2 → **6 faults**
- **Q35** EAT: $15 + 0.98×120 + 0.02×240 = 137.4$ ns

---

## Frases-tipo para decorar (próximas 48h)

| Conceito | Frase exata |
|----------|-------------|
| Bit validade | "Página está carregada em RAM (não no disco)" |
| Best-Fit | "Bloco livre mais próximo do tamanho pedido" |
| Segunda Tentativa | "FIFO + bit referência: se ref=1, limpa e continua" |
| WSClock | "Combina Working Set + Clock: ref=0 E idade>limiar" |
| Paginação multi-nível desvantagem | "N níveis = N+1 acessos RAM por tradução" |
| Time-Sharing | "Preempção por timer (interrupções periódicas)" |
| Ready→Running | "Escalonador (dispatcher) escolhe próximo da Ready" |
| Long-term scheduler | "Decide quais processos sair de disco para RAM" |
| Inanição (preempt) | "Baixa prioridade NUNCA executa (alta sempre presente)" |
| TLB miss | "Vai ler tabela de páginas em RAM" |
| Segmentação | "Endereço = Segmento + Offset (blocos variáveis)" |

---

## Cálculos — fórmulas para o teste

### EAT (Effective Access Time) — TLB

$$EAT = TLB + hit \times RAM + miss \times 2 \times RAM$$

Exemplos:
- TLB=10, RAM=100, hit=0.95: $EAT = 10 + 0.95×100 + 0.05×200 = 115$ ns
- TLB=15, RAM=120, hit=0.98: $EAT = 15 + 0.98×120 + 0.02×240 = 137.4$ ns

### SJF tempo médio espera

Ordena por burst crescente. Espera de cada processo = soma dos bursts anteriores.

P1=10, P2=5, P3=8 → ordem P2, P3, P1:
- P2 espera 0, P3 espera 5, P1 espera 13
- Média = (0+5+13)/3 = **6 ms**

### FIFO page faults

Track queue de páginas. Substitui a mais antiga. Conta cada miss.

### LRU page faults

Track ordem de uso. Substitui a menos recentemente usada. Hit move para o fim.

---

## Estado Geral

- 5 erros são CÁLCULOS — não previsto inicialmente, este teste tem mais cálculos do que Modelo II!
- Decora as 5 fórmulas acima
- Restantes 12 erros são conceitos — usar tabela frases-tipo
- *Subiu 5 valores* desde Modelo II (4.4 → 9.375). Falta 0.125 para aprovar.
- Próximo passo: refazer este teste após estudar GAPs identificados.
