def main():

    idade = int(input("Indique a sua idade:"))

    match idade:
        case n if (idade >= 0) and (idade <=12):
            print("Es uma criança")
        case n if (idade >= 13) and (idade <=17):
            print("Es um adolescente")
        case n if (idade >= 18) and (idade <=64):
            print("Es um adulto")
        case n if (idade >= 65) and (idade <=120):
            print("Es um senior")
        case _:
            print("Idade invalida")

if __name__ == "__main__":
    main()
