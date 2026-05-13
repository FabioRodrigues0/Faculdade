---
date: 2026-02-26
tags:
  - tipo/conceito
  - area/programacao
disciplina:
  - contexto/PC
  - contexto/SO
---
# Protótipos de Funções em C

### Definição
Declaração de uma função (assinatura) antes da sua implementação completa.

### Contexto
Programação em C — organização de código.

### Explicação
Métodos que são criados e usados dentro do mesmo ficheiro, no início do ficheiro têm que ter uma declaração (protótipo) desse método, com os parâmetros que normalmente ele precisa.

Isto é necessário porque o compilador de C lê o código de cima para baixo — se usares uma função antes de ela ser definida, o compilador não sabe que ela existe.

### Funcionamento
```c
// Protótipo (declaração) no início
int soma(int a, int b);

int main() {
    int resultado = soma(2, 3);  // usa a função
    return 0;
}

// Definição completa em baixo
int soma(int a, int b) {
    return a + b;
}
```

### Propriedades
- Tem o tipo de retorno, nome e parâmetros
- Termina com `;` (sem corpo)
- Permite usar funções antes de as definir

### Exemplos
```c
// Protótipos
void imprimirMenu();
int calcularMedia(int valores[], int tamanho);
```

### Relações
- [[header-files-c]] — os headers servem para guardar estes protótipos quando usados em múltiplos ficheiros
