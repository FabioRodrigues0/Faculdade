from dataclasses import dataclass


@dataclass
class Aluno:
    numero: int
    nome: str
    media: float


def pesquisar_aluno(alunos: list[Aluno], numero: int) -> Aluno | None:
    for a in alunos:
        if a.numero == numero:
            return a
    return None


def ordenar_por_media(alunos: list[Aluno]) -> None:
    # insertion sort, por média decrescente
    for i in range(1, len(alunos)):
        atual = alunos[i]
        j = i - 1
        while j >= 0 and alunos[j].media < atual.media:
            alunos[j + 1] = alunos[j]
            j -= 1
        alunos[j + 1] = atual


def main():
    alunos = [
        Aluno(103, "Ana", 16.5),
        Aluno(101, "Bruno", 14.0),
        Aluno(102, "Carla", 18.0),
        Aluno(104, "Diogo", 9.5),
        Aluno(105, "Eva", 12.0),
    ]
    alunoMax: Aluno = alunos[0]

    for a in alunos:
        print(f"{a.nome}  {a.media}")
        if alunoMax.media < a.media:
            alunoMax = a

    print(f"Melhor média: {alunoMax.nome} ({alunoMax.media})")

    print(pesquisar_aluno(alunos, 102))
    print(pesquisar_aluno(alunos, 999))

    alunos.append(Aluno(106, "Filipe", 15.0))
    ordenar_por_media(alunos)

    print("Ordenados por média decrescente:")
    for a in alunos:
        print(f"{a.numero}  {a.nome}  {a.media}")


if __name__ == "__main__":
    main()
