#set document(title: "Aula 4 – Complexidade de Algoritmos (Resolução)")
#set page(paper: "a4", margin: 2.2cm, numbering: "1")
#set text(lang: "pt", size: 11pt)
#set par(justify: true)
#show raw.where(block: true): block.with(fill: luma(240), inset: 10pt, radius: 4pt, width: 100%)

#let resp(ops, bigo) = table(
  columns: (auto, 1fr),
  stroke: 0.5pt + luma(180),
  [*Número aproximado de operações*], ops,
  [*Complexidade Big O*], bigo,
)

#align(center)[
  #text(size: 16pt, weight: "bold")[Linguagens e Teoria da Computação] \
  #text(size: 13pt)[Aula 4 – Trabalho: Complexidade de Algoritmos] \
  #text(size: 10pt, fill: luma(100))[28-09-2026 · Docente: Jaime Sousa]
]

= Exercício 1

```python
def exemplo1(n):
    for i in range(n):
        print(i)
```

#resp[$n$][$O(n)$]

*Justificação:* A complexidade é $O(n)$ porque anda-se pelo ciclo $n$ vezes.

= Exercício 2

```python
def exemplo2(n):
    for i in range(n):
        for j in range(n):
            print(i, j)
```

#resp[$n^2$][$O(n^2)$]

*Justificação:* Por ter um ciclo `for` dentro de outro ciclo `for` e como ambos estão a ser feitos dentro do `range(n)`, faz com que seja de complexidade $O(n^2)$.

= Exercício 3

_Não é para fazer._

= Exercício 4

```python
def exemplo4(n):
    for i in range(n):
        print(i)

    for j in range(n):
        print(j)
```

#resp[$n + n = 2n$][$O(n)$]

*Justificação:* Como os ciclos `for` estão separados, são somados um ao outro, o que dá $2n$. Na complexidade ignora-se o 2 e fica $O(n)$.

= Exercício 5

```python
def exemplo5(n):
    for i in range(n):
        for j in range(i):
            print(i, j)
```

#resp[$(n(n-1))/2$][$O(n^2)$]

*Justificação:* Por ter um ciclo `for` dentro de outro, mas o de dentro só anda até `i`, faz com que dê $0 + 1 + 2 + dots + (n-1) = (n(n-1))/2$ vezes. Na complexidade ignora-se o $1/2$ e o $n$ que fica a subtrair, e fica $O(n^2)$.

= Resumo final

#table(
  columns: (1fr, 1fr),
  stroke: 0.5pt + luma(150),
  [*Exercício*], [*Complexidade Big O*],
  [1], [$O(n)$],
  [2], [$O(n^2)$],
  [3], [_(não é para fazer)_],
  [4], [$O(n)$],
  [5], [$O(n^2)$],
)
