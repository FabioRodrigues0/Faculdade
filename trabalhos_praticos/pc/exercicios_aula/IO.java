import java.util.Scanner;

/**
 * Classe utilitária para entrada/saída simplificada
 */
public class IO {
    
    private static Scanner scanner = new Scanner(System.in);
    
    /**
     * Imprime uma linha de texto com quebra de linha
     */
    public static void println(String texto) {
        System.out.println(texto);
    }
    
    /**
     * Imprime texto sem quebra de linha
     */
    public static void print(String texto) {
        System.out.print(texto);
    }
    
    /**
     * Imprime um número inteiro sem quebra de linha
     */
    public static void print(int numero) {
        System.out.print(numero);
    }
    
    /**
     * Lê uma linha de texto do teclado
     */
    public static String readln() {
        return scanner.nextLine();
    }
    
    /**
     * Fecha o scanner (deve ser chamado no fim do programa)
     */
    public static void close() {
        scanner.close();
    }
}
