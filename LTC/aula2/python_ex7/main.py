def main():
    isRun = True
    maior = -1

    while isRun:
        num = int(input("\nInsira um numero: "))
        if num > 0 and num > maior:
            maior = num
        if num == 0:
            isRun = False

    if maior == -1:
        print("Estás um pouco negativo, tenta beber algum café")
    else:
        print(f"Maior numero inserido foi {maior}")



if __name__ == "__main__":
    main()
