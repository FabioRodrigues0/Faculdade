---
tags:
  - contexto/PC
  - progresso
  - teste/modelo
---

# Progresso — Programação e Computadores

## Estado Atual

- **Modelo feito:** 22/06/2026
- **Resultado:** 12,00/20,00
- **Formato:** 25 perguntas de escolha múltipla
- **Tempo gasto:** 19min58s
- **Cotação:** 0,80 por pergunta
- **Penalização errada:** -0,27

## Conclusão do Modelo

Já dá para passar se o teste for parecido, mas há perda em conceitos de vocabulário Java/POO. O estudo deve ser mais de reconhecimento rápido de conceitos do que programação longa.

## Erros e Dúvidas do Modelo

| Pergunta | Tema | Correto | O que fixar |
|---:|---|---|---|
| 6 | Declaração de referência | `Exemplo obj;` declara uma referência | Não cria objeto; objeto só com `new Exemplo(...)` |
| 7 | Tamanho de tipos | `int` ocupa 32 bits | `char` 16, `int` 32, `long` 64, `double` 64 |
| 8 | Método em POO | implementação de uma operação | Método = comportamento/operação implementada |
| 9 | Passagem de parâmetros | por valor no caso de tipos primitivos | Java passa sempre cópias; no modelo escolher primitivos |
| 13 | Conceitos de OOP | nenhuma das outras respostas | Cuidado com opções incompletas/estranhas |
| 16 | `System.out.println(++b);` | instrução simples | Uma chamada/instrução terminada em `;` é simples |
| 21 | Assinatura de método | nome + número, sequência e tipo dos parâmetros | Tipo de retorno não entra na assinatura |
| 24 | Objeto | estrutura de dados + comportamento | Estado + métodos/comportamento |

## Conceitos a Decorar

### Classes, Objetos e Referências

```java
Exemplo obj;
```

Declara uma referência `obj` do tipo `Exemplo`. Ainda não existe objeto.

```java
obj = new Exemplo();
```

Aqui sim é criado um objeto.

### `static`, `final` e Instância

- `static`: pertence à classe.
- sem `static`: pertence ao objeto/instância.
- `final`: constante.
- `static final`: constante de classe.

### Métodos

- Método de classe: tem `static`.
- Método de instância: não tem `static`.
- Construtor: tem o mesmo nome da classe e não tem tipo de retorno.
- Setter/modificador: altera atributo.
- Getter/acessor: devolve atributo.

### Assinatura e Sobrecarga

Assinatura:

```text
nome + número, ordem e tipo dos parâmetros
```

Não inclui tipo de retorno.

Sobrecarga:

```java
void setValor(int x)
void setValor(double x)
```

Mesmo nome, assinaturas diferentes.

### Operadores

```java
int a = 1, b = 2;
a += b++;
```

Resultado: `a = 3`, `b = 3`.

Motivo: `b++` usa primeiro `2`, depois incrementa.

```java
int b = 5;
double c;
c = b / 2 + 3;
```

Resultado: `5.0`.

Motivo: `b / 2` é divisão inteira: `5 / 2 = 2`.

### Ciclos

```java
do {
  ...
} while (condicao);
```

Executa pelo menos uma vez.

Enhanced for:

```java
for (char i : c) {
  System.out.println(i);
}
```

### Matrizes

```java
int[][] m = new int[9][10];
```

9 linhas e 10 colunas.

## Prioridade de Estudo Até Quinta

1. Vocabulário OOP: classe, objeto, referência, método, atributo, interface.
2. `static` / instância / `final`.
3. Construtores e sobrecarga.
4. Assinatura de métodos.
5. Operadores `++`, `+=`, divisão inteira.
6. Arrays, matrizes e ciclos.

## Estratégia no Teste

- Se tiveres 100% dúvida e houver penalização, deixar em branco pode compensar.
- Ler as opções com atenção quando aparece “Nenhuma das outras respostas”.
- Em perguntas com código, simular linha a linha e escrever valores de variáveis.
- Em perguntas de classes, perguntar:
  1. tem `static`?
  2. tem `final`?
  3. tem mesmo nome da classe?
  4. tem tipo de retorno?
