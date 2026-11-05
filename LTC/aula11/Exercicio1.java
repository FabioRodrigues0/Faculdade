// //1. Apresenta todos os elementos e respetivos índices. 
// 2. Calcula a soma dos valores sem recorrer a bibliotecas auxiliares. 
// 3. Determina o maior e o menor elemento. 
// 4. Conta os valores pares. 
// 5. Cria um segundo array com mais uma posição e insere o valor 15 no índice 2, deslocando os restantes 
// elementos. 
// 6. Apresenta o array resultante.

public class Exercicio1 {
    public static void main(String[] args) {
int[] numeros = {12, 7, 25, 4, 18};
        System.out.println("Elementos e respetivos índices:");
        int soma = 0;
        int maior = numeros[0];
        int menor = numeros[0];
        int pares = 0;
        for (int i = 0; i < numeros.length; i++) {
            System.out.println("Índice " + i + ": " + numeros[i]);
            soma += numeros[i];
            if (numeros[i] > maior) {
                maior = numeros[i];
            }
            if (numeros[i] < menor) {
                menor = numeros[i];
            }
            if (numeros[i] % 2 == 0) {
                pares++;
            }
        }
        System.out.println("Soma: " + soma);
        System.out.println("Maior: " + maior);
        System.out.println("Menor: " + menor);
        System.out.println("Pares: " + pares);

        int[] novoArray = numeros.clone();
        
        novoArray[2] = 15;
        for (int i = 3; i < novoArray.length; i++) {
            novoArray[i] = numeros[i - 1];
        }
        System.out.println("Array resultante:");
        for (int i = 0; i < novoArray.length; i++) {
            System.out.println("Índice " + i + ": " + novoArray[i]);
        }
    }
}
