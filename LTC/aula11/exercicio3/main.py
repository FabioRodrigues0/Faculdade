class No:
    def __init__(self, valor, proximo=None):
        self.valor = valor
        self.proximo = proximo


def imprimir(head: No | None) -> None:
    atual = head
    while atual is not None:
        print(atual.valor, end=" -> ")
        atual = atual.proximo
    print("None")


def contar(head: No | None) -> int:
    total = 0
    atual = head
    while atual is not None:
        total += 1
        atual = atual.proximo
    return total


def inserir_inicio(head: No | None, valor) -> No:
    return No(valor, head)


def inserir_fim(head: No | None, valor) -> No:
    novo = No(valor)
    if head is None:
        return novo
    atual = head
    while atual.proximo is not None:
        atual = atual.proximo
    atual.proximo = novo
    return head


def pesquisar(head: No | None, valor) -> bool:
    atual = head
    while atual is not None:
        if atual.valor == valor:
            return True
        atual = atual.proximo
    return False


def remover_inicio(head: No | None) -> No | None:
    if head is None:
        return None
    return head.proximo


def testar(nome: str, head: No | None) -> None:
    print(f"--- {nome} ---")
    imprimir(head)
    print("contar:", contar(head))
    print("pesquisar 10:", pesquisar(head, 10))

    head = inserir_inicio(head, 5)
    print("inserir_inicio 5:", end=" ")
    imprimir(head)

    head = inserir_fim(head, 80)
    print("inserir_fim 80:", end=" ")
    imprimir(head)

    print("pesquisar 80:", pesquisar(head, 80))
    print("pesquisar 99:", pesquisar(head, 99))

    head = remover_inicio(head)
    print("remover_inicio:", end=" ")
    imprimir(head)
    print("contar:", contar(head))


def main():
    head = No(20)
    head = No(10, head)
    head = No(50, head)
    testar("Lista 50 -> 10 -> 20", head)

    testar("Lista vazia", None)

    testar("Lista com um nó", No(7))

    print("--- remover_inicio em casos limite ---")
    print("vazia:", end=" ")
    imprimir(remover_inicio(None))
    print("um nó:", end=" ")
    imprimir(remover_inicio(No(7)))


if __name__ == "__main__":
    main()
