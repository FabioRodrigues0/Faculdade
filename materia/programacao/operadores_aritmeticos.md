---
date: 2026-02-03
tags:
  - tipo/conceito
  - contexto/PC
disciplina:
  - contexto/PC
  - contexto/AMP
---
# Operadores Aritméticos

### Definição
Operadores que realizam operações matemáticas sobre valores numéricos.

### Contexto
Operadores Aritméticos são os operadores já utilizados em contas matemáticas como o $+$, $-$, $*$, $/$, igualmente como em matemática estes operadores não têm todos a mesma prioridade e com a inclusão de novos operadores que não existem na matemática torna a lista um pouco extensa, mas além disso existem também alguns a simplificar operações como a realização de operações com os operadores referidos antes mas o resultado ser atribuído a uma das variáveis utilizadas para a operação.

### Explicação
Em linguagens como C, C++, Java e JavaScript existe também o `++x` além do `x++` que ao serem executados soltos sozinhos fazem o mesmo mas ao serem combinados com outras variáveis o `++x` pode vir a realizar essa operação antes de incrementar o valor de x.

> [!warning] Atenção
> Nem todas as linguagens suportam `++` e `--`. Em **Python**, por exemplo:
> - `++x` não incrementa (apenas aplica o operador unário `+` duas vezes, não faz nada)
> - `x++` dá erro de sintaxe
> 
> Em Python usa-se `x += 1` em vez de `x++`.

### Relações
- [[operadores_de_comparacao]]
- [[operadores_logicos]]
