---
date: 15-03-2026
tags:
  - tipo/conceito
  - contexto/SO
disciplina:
  - SO
---
# Sinais

### Definição
Sinais são eventos assíncronos enviados entre processos.

### Comportamento ao receber um sinal
O processo pode:
- **Capturar** — executar um [[handler]] personalizado
- **Ignorar** — descartar o sinal
- **Default** — executar o comportamento padrão do sistema (frequentemente terminar o processo)

### Sinais importantes

| Sinal | Descrição |
|-------|-----------|
| `SIGKILL` | Termina imediatamente — **não pode ser capturado nem ignorado** |
| `SIGTERM` | Pedido de terminação — pode ser tratado |
| `SIGINT` | Ctrl+C |
| `SIGCHLD` | Filho terminou |
| `SIGUSR1` | Sinal custom definido pelo utilizador |
| `SIGSTOP` | Pausa o processo — **não pode ser capturado nem ignorado** |

> ⚠️ Exame: SIGKILL e SIGSTOP nunca podem ser capturados nem ignorados. SIGTERM pode.

### Funcionamento
Úteis para releitura de configurações sem reiniciar o processo — envia-se um sinal e o processo reage sem parar.

### Propriedades
- São assíncronos (podem chegar a qualquer momento)
- Podem ser enviados entre processos

### Relações
- [[processo]]
- [[fork]]
- [[handler]]
