---
tags:
  - contexto/SO
  - tipo/progresso
disciplina: SO
---

# Progresso — Sistemas Operativos (SO)

> [!important] Âmbito Teste 3 (18/06)
> Só aulas 8 (Escalonamento CPU) + 9 (Gestão Memória).
> Teste Modelo II resolvido em aula no dia 11/06 (cobre exatamente este âmbito).

## Resumo por teste

| Teste                                          | Data       | Acertos | Nota    | Estado     |
|------------------------------------------------+------------+---------+---------+------------|
| [[Teste_Modelo_2/Teste_modelo\|Modelo II]]     | 2026-06-11 | 15/40   | 4.375/20| REPROVOU   |
| [[Test_Modelo_2_2/test\|Modelo 2_2 (real)]]    | 2026-06-16 | 23/40   | 9.375/20| Quase aprov|

> Progressão: 4.4 → 9.4 (+5 valores). Falta 0.125 para 9.5.
> Ver ~Test_Modelo_2_2/correcao.md~ para análise detalhada.

### Novidades no teste real (vs Modelo II)
- *5 cálculos* (não previsto inicialmente): EAT TLB×2, SJF, FIFO faults, LRU faults, RR
- Conceitos novos não testados antes: WSClock (Q15), Long-term scheduler (Q24), dirty bit (Q17), Read-Only trap (Q7), processo I/O-bound (Q9), Time-Sharing (Q14), separação mecanismo/política (Q16)
- Sequências de páginas com 3-4 frames (Q27, Q34)

---

## Pontos fracos identificados — Teste Modelo II (11/06)

### 🔴 Crítico — Algoritmos escalonamento (conceitos básicos)

1. **Round-Robin (Q1, Q33)** — não sabe que RR distribui fatia de tempo fixa ciclicamente; não sabe que quantum muito pequeno colapsa sistema por overhead de trocas de contexto.
2. **SJF/SRTF (Q9, Q27)** — confunde SJF preemptivo (= SRTF) com não-preemptivo. Em SJF preemptivo, processo novo com tempo menor INTERROMPE atual.
3. **Efeito Comboio (Q18, Q36)** — não sabe que é "processos curtos esperam processo longo" no FCFS e que prejudica tempo médio espera.

### 🔴 Crítico — Métricas e cálculos escalonamento

4. **Turnaround vs Waiting vs Response (Q7, Q16, Q30)** — confunde métricas:
   - Turnaround = submissão → conclusão
   - Waiting Time = tempo na fila Ready
   - Response Time = submissão → 1ª resposta
   - Throughput = processos/unidade tempo
   - Troca Contexto = guardar estado no PCB
5. **Cálculo FCFS tempo médio espera (Q38)** — errou cálculo de processos 24/3/3 ms. Treinar diagramas de Gantt.

### 🔴 Crítico — Gestão memória (conceitos)

6. **MMU (Q5)** — função = traduzir endereços lógicos → físicos. NÃO é controlar velocidade transferência nem ALU.
7. **Fragmentação externa vs interna (Q2, Q13)** —
   - Externa: memória livre suficiente mas em blocos não contíguos
   - Interna: espaço alocado > solicitado (sobra dentro do bloco)
8. **Page Fault (Q6)** — armadilha (trap) porque página não está em RAM. NÃO é acesso direto ao disco nem terminação do programa.
9. **Paginação vs Segmentação (Q8, Q29)** —
   - Segmentação elimina frag. interna (blocos tamanho variável)
   - Paginação sofre frag. interna (blocos tamanho fixo)
   - Segmentação reflete visão lógica do programador

### 🔴 Crítico — Algoritmos substituição páginas

10. **FIFO (Q14)** — substitui página há mais tempo em memória (independente de frequência).
11. **LRU (Q20)** — substitui página não acedida há mais tempo no passado recente.
12. **Ótimo (Q24)** — impossível implementar (precisa conhecer padrão futuro de acessos).

### 🔴 Crítico — Paginação, TLB, proteção

13. **TLB (Q22)** — cache hardware que guarda traduções de endereços (não é E/S nem swap).
14. **Bit validade/invalidade (Q28)** — indica se página está em RAM ou no disco.
15. **Proteção memória (Q19, Q32, Q37)** —
    - Registo Base + Registo Limite
    - Limite define tamanho exato do espaço endereçamento
    - Acesso fora do limite → armadilha (trap)
16. **Thrashing/Multiprogramação (Q39)** — multiprogramação alta = sistema preso em E/S a trocar páginas em falta.

### 🟢 Bem consolidado

- First-fit (Q3), Inanição em prioridades (Q4), Envelhecimento (Q10, Q25), Endereço lógico vs físico (Q11, Q34), Tamanho página (Q12), Preempção (Q15), Tabela páginas (Q17), Filas multinível (Q21), Desempate SJF (Q23), Paginação endereço (Q26), TLB benefício/miss (Q31, Q40), Segunda Tentativa (Q35).

---

## Plano de Recuperação (até 18/06)

### Aula 8 — Escalonamento CPU
- [ ] Reler PDF aula 8 com foco em definições de cada algoritmo
- [ ] Tabela comparativa: FCFS, SJF, SRTF, RR, Prioridades, Multinível
- [ ] Treinar diagramas de Gantt + cálculo de tempo médio espera/turnaround para 3-5 cenários
- [ ] Memorizar fórmulas/conceitos:
  - Waiting Time = tempo na fila Ready
  - Turnaround = submissão → conclusão
  - Response Time = submissão → 1ª resposta
  - Throughput = #processos / unidade tempo
- [ ] Efeito Comboio: definição + métrica afetada (tempo médio espera)
- [ ] Inanição: SJF, prioridades; mitigação = envelhecimento

### Aula 9 — Gestão Memória
- [ ] Reler PDF aula 9
- [ ] Conceitos fundamentais:
  - Endereço lógico (CPU) vs físico (RAM)
  - MMU = tradutor lógico → físico
  - Registo Base + Limite = proteção em alocação contígua
- [ ] Fragmentação:
  - Externa = blocos livres não contíguos (alocação contígua)
  - Interna = espaço alocado > pedido (paginação, blocos fixos)
- [ ] Paginação:
  - Endereço lógico = número de página + deslocamento
  - Tabela de páginas (mapeamento)
  - Bit validade = página em RAM ou disco
  - TLB = cache de traduções
- [ ] Segmentação:
  - Blocos lógicos tamanho variável (visão do programador)
  - Elimina frag. interna; sofre frag. externa
- [ ] Substituição páginas:
  - FIFO = página mais antiga (anomalia Belady)
  - LRU = menos recentemente usada
  - Ótimo = futuro (impossível implementar)
  - Segunda Tentativa = aproxima LRU com menos overhead
- [ ] Page Fault = trap quando página não está em RAM
- [ ] Thrashing = multiprogramação alta → sistema preso em troca de páginas
