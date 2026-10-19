def main():
        n = int(input("Indique um numero: "))

        if n <= 0:
            print("Indique um valor positivo")
        else:
            for i in range(1, n):
                if (i % 2) == 0:
                    print(i)
                else:
                    continue


        


if __name__ == "__main__":
    main()
