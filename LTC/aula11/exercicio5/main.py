from collections import deque


def atender(fila: deque) -> str | None:
    if not fila:
        return None
    return fila.popleft()


def main():
    fila = deque(["A001", "A002", "A003"])

    # 1. próxima senha sem remover
    print("Próxima senha:", fila[0])

    # 2. atender a primeira senha
    print("Atendida:", fila.popleft())

    # 3. adicionar A004 e A005
    fila.append("A004")
    fila.append("A005")

    # 4. senhas em espera
    print("Em espera:", list(fila))

    # 5. e 6. atender todas e testar com a fila vazia
    while fila:
        print("Atendida:", atender(fila))
    print("Fila vazia, atender devolve:", atender(fila))


if __name__ == "__main__":
    main()
