def main():
    isRun = True;

    while isRun:
        op = int(input("1 - Portugues\n2 - Inglês\n3 - Espanhol\n0 - Sair\n"))

        match op:
            case 1:
                print("Olá!\n")
            case 2:
                print("Hello!\n")
            case 3:
                print("Hola!\n")
            case 0:
                isRun = False
            case _:
                print("Escolha uma opção valida\n")


    
if __name__ == "__main__":
    main()
