---
tags:
  - contexto/PC
  - area/programacao
---

# Programação e Computadores (PC)

## Informação Geral

- **Código:** 01100320
- **Sigla:** PC
- **Nome completo:** Programação e Computadores

## Conteúdo Programático

- Java básico: tipos primitivos, literais, operadores, instruções simples, ciclos.
- Arrays e matrizes.
- Programação orientada por objetos: classes, objetos, referências, atributos, métodos, construtores.
- Encapsulamento, interface pública, métodos de instância/classe, atributos de instância/classe.
- Constantes com `final`, membros `static`, construtores sobrecarregados.
- Herança, sobrecarga de métodos, assinatura de métodos, polimorfismo/conceitos OO.
- Compilação Java: código fonte, bytecode e ficheiros `.class`.

## Formato dos Testes

Baseado na Prova Escrita Modelo feita em 22/06/2026:

- Teste de escolha múltipla.
- 25 perguntas.
- Cotação observada: `0,80` valores por pergunta.
- Penalização por resposta errada observada: `-0,27`.
- Perguntas não respondidas parecem valer `0`.
- Tempo do modelo: cerca de 20 minutos.
- Forte foco em teoria Java/POO e leitura de pequenos excertos de código.
- Estilo direto: “Qual o valor final?”, “Em Java, a declaração ... significa que”, “O método ... é”.
- Pode repetir o mesmo excerto de classe em várias perguntas para perguntar sobre construtores, `static`, `final`, getters/setters e referências.

### Temas que aparecem no modelo

- Declaração de `char`: `char letra = 'A';`
- Constantes: palavra reservada `final`.
- Construtores: podem coexistir vários construtores na mesma classe.
- Divisão inteira: `b/2` com `b` inteiro dá divisão inteira antes de ser atribuído a `double`.
- Método de classe: método `static`.
- Declaração `Exemplo obj;`: cria uma referência, não um objeto.
- Tipo primitivo de 32 bits: `int`.
- Método em POO: implementação de uma operação.
- Passagem de parâmetros: em Java, os parâmetros são passados por valor; no modelo a resposta esperada destacou “por valor no caso de tipos primitivos”.
- Herança de classes: transitiva.
- Sobrecarga: mesmo nome, assinaturas diferentes.
- Matrizes: `int[][] m = new int[9][10]` tem 9 linhas e 10 colunas.
- `.class`: contém bytecode.
- Instrução `System.out.println(++b);`: instrução simples.
- `a += b++`: primeiro usa `b`, depois incrementa.
- Ciclo enhanced for: `for (char i : c) System.out.println(i);`
- `do...while`: executa pelo menos uma vez.
- Interface de um objeto: conjunto de métodos públicos.
- Objeto: entidade que combina estrutura de dados com comportamento.
- `private static final`: constante de classe.

## Notas

- Como há penalização, não responder pode ser melhor do que chutar quando a dúvida é total.
- Atenção às respostas “Nenhuma das outras respostas está correta”: no modelo apareceu como resposta certa em conceitos OO.
- Reforçar vocabulário exato:
  - objeto vs classe vs referência;
  - método de classe vs método de instância;
  - variável de classe vs constante de classe;
  - assinatura de método não inclui tipo de retorno;
  - sobrecarga não é redefinição/override.
