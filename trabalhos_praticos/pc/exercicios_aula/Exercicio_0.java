public class Exercicio_0 {
    
    public static void executar() {
        Main.limparEcra();
        IO.println("╔════════════════════════════════════════════╗");
        IO.println("║   EXERCÍCIO 0 - INTRODUÇÃO JAVA           ║");
        IO.println("╚════════════════════════════════════════════╝");
        IO.println("");
        
        int x;
        
        IO.println("Introduza um número inteiro:");
        x = Integer.parseInt(IO.readln());
        IO.println("O numero introduzido foi " + x);
        
        Main.voltarMenuPrincipal();
    }
}
