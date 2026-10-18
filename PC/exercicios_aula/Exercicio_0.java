import java.util.Scanner;

public class Exercicio_0 {
    
    public static void executar() {
        Scanner sc = new Scanner(System.in);
        Main.limparEcra();
        System.out.println("╔════════════════════════════════════════════╗");
        System.out.println("║   EXERCÍCSystem.out 0 - INTRODUÇÃO JAVA           ║");
        System.out.println("╚════════════════════════════════════════════╝");
        System.out.println("");
        
        int x;
        
        System.out.println("Introduza um número inteiro:");
        x = Integer.parseInt(sc.nextLine());
        System.out.println("O numero introduzido foi " + x);
        
        Main.voltarMenuPrincipal();
    }
}
