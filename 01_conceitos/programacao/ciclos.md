---
date: 15-03-2026
tags:
  - tipo/conceito
  - area/programacao
  - contexto/PC
  - contexto/AMP
disciplina:
  - AMP
  - PC
---
# Ciclos
  
### Definição  
- É uma instrução de repetição que faz com que uma instrução (ou bloco de instruções) seja executada de forma repetida 
- Uma instrução de repetição designa-se normalmente por ciclo 
- Um ciclo utiliza uma condição, cujo resultado (verdadeiro ou falso) determina se a repetição deve continuar ou terminar 
	- esta condição denomina-se por condição do ciclo ou condição de paragem
	- alguns dos ciclos irão ter um numero de repetições pre-definidas outros são indefinidos.
- Sempre que a instrução (ou bloco de instruções) de um ciclo é executada, diz-se que se realizou uma iteração (ou um passo) do ciclo 
- A condição do ciclo será testada a cada iteração/passo do ciclo
  
### Contexto  
Uma variável que seja criada dentro de um bloco de um ciclo não consegue ser acedida fora do mesmo, se for necessário isso terá de ser criada fora e ser alterada dentro do ciclo.
  
### Explicação  
(Explicação em linguagem própria)  
  
### Funcionamento  
- A estrutura de um ciclo pode ser de dois tipos (ou formas) 
	- tipo 1 (teste da condição à entrada do ciclo) 
		- primeiro: testa a condição do ciclo 
		- depois: em função do resultado daquela condição 
			- executa a instrução (ou bloco de instruções)
			- volta ao incio onde volta a testar condição ate não atender ela
			- termina o processo repetitivo 
	- tipo 2 (teste da condição à saída do ciclo) 
		- primeiro: executa a instrução (ou bloco de instruções) 
		- depois: testa a condição do ciclo para verificar se 
			- continua para mais uma iteração
			- termina o processo repetitivo
  
### Tipos de Ciclos

#### Ciclo `while` (enquanto)
- Teste da condição **no início** do ciclo
- A instrução pode não ser executada nenhuma vez (se condição for falsa inicialmente)
- Usado quando não se sabe quantas iterações serão necessárias

```java
while( <condição> )
    <instrução>
```

```java
int x = 0;
while( x != 0 ){
    System.out.println(x);
    x = leia.nextInt();
}
```

#### Ciclo `do...while` (faça...enquanto)
- Teste da condição **no final** do ciclo
- A instrução é executada **pelo menos uma vez**
- Ideal para menus e validação de input

```java
do
    <instrução>
while( <condição> );
```

```java
int opcao;
do {
    System.out.println("1 - Opção 1");
    System.out.println("2 - Sair");
    opcao = leia.nextInt();
} while( opcao != 2 );
```

#### Ciclo `for` (para)
- Número de iterações **determinado** à partida
- Estrutura: `for( <início> ; <fim> ; <passo> )`
  - (1) início: executado uma única vez
  - (2) fim: condição testada a cada iteração
  - (3) instruções do ciclo
  - (4) passo: incremento/decremento para chegar ao fim

```java
for( int i=0; i<10; i++ )
    System.out.println( i );
```

**Variações do for:**
```java
// Ciclo decrescente
for( int i=10; i>=0; i-- )
    System.out.println( i );

// Passo de 2
for( int i=0; i<10; i+=2 )
    System.out.println( i );

// Duas variáveis
for( int i=0, j=20; i<j; i++, j-=2 )
    System.out.println( i );
```

#### Ciclo `for-each` (para cada)
- Itera sobre todos os elementos de uma coleção ou array
- Simplifica a leitura de arrays

```java
int []v = { 1, 2, 3, 4, 5 };

for( int n : v )
    System.out.println( n );

// equivale a
for( int i=0; i<5; i++ )
    System.out.println( v[i] );
```

### Propriedades
| Ciclo | Teste | Mínimo Execuções | Uso Típico |
|-------|-------|------------------|------------|
| `while` | Início | 0 | Número indeterminado de iterações |
| `do...while` | Fim | 1 | Menus, validação de input |
| `for` | Início | 0 | Número determinado de iterações |
| `for-each` | - | 0 | Iterar sobre arrays/coleções |

> [!note] Conversão de ciclos
> Todos os ciclos `for` podem ser convertidos em `while` ou `do...while`, mas o inverso pode não ser verdadeiro.

### Instruções de Controlo de Ciclo
- `break`: força a saída imediata do ciclo
- `continue`: salta para a próxima iteração

```java
for( int j=0; ; j++ ){
    if( j == 10 )
        break;  // termina o ciclo quando j=10
    System.out.println( j );
}
```

### Exemplos

**Soma de algarismos:**
```java
int numero = 256;
int n = numero, s = 0;
while( n > 0 ){
    s += n % 10;
    n /= 10;
}
System.out.println( "Soma: " + s );  // Soma: 13
```

**Menu de opções:**
```java
int opcao;
do {
    System.out.println("1 - Opção 1");
    System.out.println("2 - Opção 2");
    System.out.println("3 - Sair");
    opcao = leia.nextInt();
    
    switch( opcao ){
        case 1: /* ... */ break;
        case 2: /* ... */ break;
        case 3: System.out.println("Fim"); break;
        default: System.out.println("Opção inválida!");
    }
} while( opcao != 3 );
```

### Relações
- [[condicional]]
- [[variavel]]
- [[operacoes_logicas]]
- [[array]]