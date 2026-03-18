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

### Contexto
Sistemas Operativos — comunicação entre processos em sistemas Unix/Linux.

### Explicação
Sinais permitem a comunicação assíncrona entre processos, podendo ser utilizados para notificar eventos ou solicitar ações.

### Funcionamento
Sinais podem ser utilizados para voltar a ler as settings sem estar sempre a ler permanentemente — quando atualizas e mudas as settings, envias um sinal para o processo reler a configuração.

### Propriedades
- São assíncronos (podem chegar a qualquer momento)
- Podem ser enviados entre processos
- Podem ser capturados e tratados pelo processo receptor

### Exemplos
(1 ou 2 exemplos concretos)

### Relações
- [[processo]]
- [[fork]]
