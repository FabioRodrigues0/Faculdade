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
Sinais são eventos assíncronos que são enviados de um processo para outros.

Ao receber o sinal o user tem 3 formas de reagir ao mesmo, executar uma função o [[handler]], ignorar ou o default que é executa o defeito default do sistema  em relação aquele tipo de sinal, muitas das vezes e termino do mesmo.

### Funcionamento
Sinais podem ser utilizados para voltar a ler as settings sem estar sempre a ler permanentemente, quando atualizas e mudas as settings, envias um sinal para o processo reler a configuração.

### Propriedades
- São assíncronos (podem chegar a qualquer momento)
- Podem ser enviados entre processos
- Podem ser capturados e tratados pelo processo receptor

### Relações
- [[processo]]
- [[fork]]
- [[handler]]
