---
tags:
  - contexto/SO
  - tipo/estudo
disciplina: SO
---

# SO — Estudo Focado (campos mais errados)

Cruzamento de erros em **2 testes**: Modelo II (11/06, 4.4/20) + Modelo 2_2 (16/06, 9.4/20).
Total questões analisadas: 80. Erros: 42 (52.5%).

## 🔴 Top 5 áreas críticas

### 1. Algoritmos Substituição de Páginas (errado 8× nos 2 testes)

| Algoritmo             | Frase exata para decorar                                                 | Modelo II     | Modelo 2_2      |
|-----------------------|--------------------------------------------------------------------------|---------------|-----------------|
| **FIFO**              | Substitui página *há mais tempo* em memória, independente de frequência  | Q14 ✗         | Q27 ✗ (cálculo) |
| **LRU**               | Substitui página *não acedida há mais tempo* no passado recente          | Q20 ✗         | Q34 ✗ (cálculo) |
| **Ótimo**             | *Impossível implementar* — precisa conhecer futuro                       | Q24 ✗         | Q28 ✓           |
| **Segunda Tentativa** | FIFO + bit referência: se bit=1, *limpa e continua*; se bit=0, substitui | (não testado) | Q5 ✗            |
| **WSClock**           | Working Set + Clock: bit ref=0 *E* idade > limiar → substitui            | (não testado) | Q15 ✗           |
| **Relógio (Clock)**   | Usa *bit de referência*                                                  | (não testado) | Q36 ✓           |

#### Truques mentais
- *FIFO*: idade pura → fila
- *LRU*: recência de uso → ordem por último acesso
- *Ótimo*: futuro → não implementável
- *Segunda Tentativa*: dá "2ª chance" às páginas com bit ref=1
- *WSClock*: usa idade (working set) + bit ref (clock)

---

### 2. Gestão de Memória — Conceitos (errado 10×)

| Conceito                     | Frase exata                                                                   | Erros                             |
|------------------------------|-------------------------------------------------------------------------------|-----------------------------------|
| **MMU**                      | Traduz endereços *lógicos → físicos*                                          | Modelo II Q5 ✗                    |
| **Page Fault**               | *Trap* porque página não está em RAM                                          | Modelo II Q6 ✗                    |
| **Frag. interna**            | Espaço alocado *> solicitado* (sobra dentro do bloco fixo)                    | Modelo II Q13 ✗, Modelo 2_2 Q19 ✗ |
| **Frag. externa**            | Memória livre suficiente mas em *blocos não contíguos*                        | Modelo II Q2 ✗                    |
| **Paginação vs Segmentação** | Paginação = blocos fixos. Segmentação = lógicos variáveis (visão programador) | Modelo II Q8, Q29 ✗               |
| **Bit validade**             | Página está *em RAM* (não no disco)                                           | Modelo 2_2 Q3 ✗                   |
| **Bit modificação**          | Página foi *alterada em RAM* desde carregada (dirty)                          | Modelo 2_2 Q17 ✓                  |
| **TLB**                      | Cache *hardware* de traduções de endereço                                     | Modelo II Q22 ✗                   |
| **TLB miss**                 | Vai à *Tabela de Páginas* em RAM                                              | Modelo 2_2 Q40 ✗                  |
| **Paginação multi-nível**    | *N níveis = N+1 acessos RAM* por tradução                                     | Modelo 2_2 Q6 ✗                   |
| **Segmentação endereço**     | *Segmento + Offset* (paginação = Página + Offset)                             | Modelo 2_2 Q30 ✗                  |
| **Registo PTBR**             | Aponta para *endereço inicial* da tabela de páginas                           | Modelo 2_2 Q1 ✓                   |
| **Base + Limite**            | Proteção memória contígua. Limite excedido → *trap*                           | Modelo II Q19, Q32, Q37 ✗         |
| **Thrashing**                | Multiprogramação alta → sistema *preso em E/S* a trocar páginas               | Modelo II Q39 ✗                   |

---

### 3. Escalonamento — Conceitos (errado 9×)

| Conceito                                      | Frase exata                                                        | Erros                |
|-----------------------------------------------|--------------------------------------------------------------------|----------------------|
| **Round-Robin**                               | *Fatia tempo fixa* (quantum) cíclica entre processos Ready         | Modelo II Q1 ✗       |
| **Quantum pequeno (RR)**                      | Colapso por *overhead* trocas contexto                             | Modelo II Q33 ✗      |
| **Quantum → ∞ (RR)**                          | Aproxima-se de *FCFS*                                              | Modelo 2_2 Q32 ✓     |
| **SJF preemptivo**                            | Processo novo com burst menor *INTERROMPE* atual (= SRTF)          | Modelo II Q9, Q27 ✗  |
| **Efeito Comboio (FCFS)**                     | Processos curtos esperam processo longo                            | Modelo II Q18 ✗      |
| **Efeito Comboio métrica**                    | Prejudica *tempo médio de espera*                                  | Modelo II Q36 ✗      |
| **Troca de Contexto**                         | Guardar estado atual no *PCB*                                      | Modelo II Q16 ✗      |
| **Time-Sharing**                              | *Preempção por interrupções periódicas* (timer)                    | Modelo 2_2 Q14 ✗     |
| **Dispatcher / Ready→Running**                | Decisão do *escalonador de CPU*                                    | Modelo 2_2 Q8 ✗      |
| **Long-term scheduler**                       | Decide processos *disco → RAM*                                     | Modelo 2_2 Q24 ✗     |
| **Mecanismo vs Política**                     | Permite mudar regras prioridade sem alterar troca contexto         | Modelo 2_2 Q16 ✓     |
| **I/O-bound**                                 | Bursts CPU curtos + grandes esperas E/S                            | Modelo 2_2 Q9 ✓      |
| **Inanição**                                  | Ocorre em SJF/SRTF, Prioridades, Filas Multinível. NÃO em FCFS, RR | Modelo 2_2 Q25 ✗     |
| **Envelhecimento (aging)**                    | Aumenta prioridade ao longo do tempo. Mitigação de inanição        | Modelo II Q10, Q25 ✓ |
| **Prioridade não-interrompível + novo maior** | Atual continua. Novo vai *à frente da fila Ready*                  | Modelo 2_2 Q10 ✓     |

---

### 4. Métricas Escalonamento (errado 4×)

| Métrica             | Definição                    | Fórmula                   |
|---------------------|------------------------------|---------------------------|
| **Turnaround**      | Submissão → conclusão        | Conclusão − Chegada       |
| **Waiting Time**    | Tempo na fila Ready          | Σ tempos espera           |
| **Response Time**   | Submissão → 1ª resposta CPU  | Início 1ª exec − Chegada  |
| **Throughput**      | Processos concluídos / tempo | #processos / tempo total  |
| **CPU Utilization** | % CPU ocupado                | (CPU ativo / total) × 100 |

Erros: Modelo II Q7 (Turnaround), Q30 (Throughput), Modelo 2_2 Q11 ✓

---

### 5. CÁLCULOS (5 fórmulas — todas erradas no Modelo 2_2)

#### 5.1. EAT TLB (errou Q29, Q35)

$$EAT = TLB + hit \times RAM + miss \times 2 \times RAM$$

Exemplos:
- TLB=10, RAM=100, hit=95% → $10 + 0.95×100 + 0.05×200 = $ **115 ns**
- TLB=15, RAM=120, hit=98% → $15 + 0.98×120 + 0.02×240 = $ **137.4 ns**

#### 5.2. SJF tempo médio espera (errou Q31)

1. Ordenar processos por burst *crescente*
2. Espera de cada = soma bursts anteriores
3. Média = soma esperas / N

Exemplo: P1=10, P2=5, P3=8
- Ordem: P2(5) → P3(8) → P1(10)
- Esperas: 0, 5, 13
- Média = (0+5+13)/3 = **6 ms**

#### 5.3. FIFO page faults (errou Q27)

1. Fila de páginas (queue)
2. Cada nova ref: miss = +1 fault. Se cheio, evict primeira (mais antiga)
3. Hit: nada muda

Exemplo: refs 1,2,3,4,1,2,5,1,2,3,4,5 com 3 frames → **9 faults**

#### 5.4. LRU page faults (errou Q34)

1. Track ordem de uso (mais recente atrás)
2. Miss: se cheio, evict primeira (menos recente)
3. Hit: move ref para fim

Exemplo: refs 7,0,1,2,0,3,0,4,2,3,0,3,2 com 4 frames → **6 faults**

#### 5.5. Round Robin terminação (não errado mas treinar)

1. Track quantum (4ms): cada processo corre min(rem, quantum)
2. Vai para fim da fila se rem > 0
3. Quem termina primeiro = quem tem rem=0 primeiro

Exemplo: q=4, P1=10, P2=6, P3=8
- t=0-4 P1 (rem 6), 4-8 P2 (rem 2), 8-12 P3 (rem 4), 12-16 P1 (rem 2), 16-18 P2 (rem 0) → **P2 termina 1º**

#### 5.6. FCFS tempo médio espera (errou Modelo II Q38)

Ordem de chegada (mesma do enunciado). Espera = soma bursts anteriores.

Exemplo: P1=24, P2=3, P3=3 ordem P1→P2→P3
- Esperas: 0, 24, 27. Média = 17 ms

---

## 🎯 Checklist drilling rápido (8 horas total)

- [ ] Decorar **11 frases-tipo** de Memória (1h)
- [ ] Decorar **6 frases-tipo** de Algoritmos Substituição (30min)
- [ ] Decorar **10 frases-tipo** de Escalonamento (1h)
- [ ] Decorar **4 métricas** (15min)
- [ ] 5 cálculos × 2 exemplos cada = **10 exercícios cálculo** (2h)
- [ ] Reler ~Test_Modelo_2_2/correcao.md~ (30min)
- [ ] Refazer Modelo II sem consulta — alvo ≥35/40 (45min)
- [ ] Refazer Modelo 2_2 sem consulta — alvo ≥32/40 (45min)
- [ ] Simulação nova ~/create-test~ — 40Q (1h15)

## ⭐ TOP 5 padrões que aparecem repetidamente

1. **Frag. interna** = dentro do bloco fixo (sobra). **Externa** = livre mas não contíguo. (2× testes)
2. **MMU traduz lógico→físico** — *NÃO* é ALU, *NÃO* é cache. (1× + risco repetir)
3. **Substituição páginas:** decorar critério exato cada algoritmo. (8× testes!)
4. **EAT TLB:** memorizar fórmula + ordem operações. (2× Modelo 2_2)
5. **Estados processo:** Ready→Running = dispatcher. Waiting→Ready (pós E/S). NÃO existe Waiting→Running direto. (3× testes)
