import java.util.Scanner;

public class Main {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        int x, y, z;
        
        System.out.println("Indique o primeiro numero:");
        x = scanner.nextInt();
        System.out.println("Indique o segundo numero:");
        y = scanner.nextInt();
        System.out.println("Indique o terceiro numero:");
        z = scanner.nextInt();
        
        String resposta = x>y && x>z ? "O maior numero e o primeiro "+x : y>z ? "O maior numero e o segundo "+y: "O maior numero e o terceiro "+z;
        System.out.println(resposta);
                
    }
}