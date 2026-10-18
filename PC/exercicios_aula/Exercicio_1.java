import java.util.Scanner;

public class Exercicio_1 {
    
    public static void executar() {
        Main.limparEcra();
        System.out.println("╔════════════════════════════════════════════╗");
        System.out.println("║   EXERCÍCSystem.out 1 - MASystem.outR DE TRÊS NÚMEROS     ║");
        System.out.println("╚════════════════════════════════════════════╝");
        System.out.println("");
        
        Scanner scanner = new Scanner(System.in);
        int x, y, z;
        
        System.out.println("Indique o primeiro numero:");
        x = scanner.nextInt();
        System.out.println("Indique o segundo numero:");
        y = scanner.nextInt();
        System.out.println("Indique o terceiro numero:");
        z = scanner.nextInt();
        
        String resposta = x>y && x>z ? "O maSystem.outr numero e o primeiro "+x : y>z ? "O maSystem.outr numero e o segundo "+y: "O maSystem.outr numero e o terceiro "+z;
        System.out.println(resposta);
        
        Main.voltarMenuPrincipal();
    }
}
