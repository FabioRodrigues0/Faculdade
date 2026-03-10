public class Exercicio_2_Alinea_2 {

    public static void executar() {
        Main.limparEcra();
        IO.println("╔════════════════════════════════════════════╗");
        IO.println("║   EX 2.2 - RAÍZES EQUAÇÃO 2º GRAU        ║");
        IO.println("╚════════════════════════════════════════════╝");
        IO.println("");
        IO.println("  Equação: ax² + bx + c = 0");
        IO.println("");
        
        int num1, num2, num3;

        IO.println("Indique o valor de a:");
        num1 = Integer.parseInt(IO.readln());
        IO.println("Indique o valor de b:");
        num2 = Integer.parseInt(IO.readln());
        IO.println("Indique o valor de c:");
        num3 = Integer.parseInt(IO.readln());

        double discriminante = Math.pow(num2, 2) - 4 * num1 * num3;

        IO.println("");
        if (discriminante >= 0) {
            double raiz1 = (-num2 + Math.sqrt(discriminante)) / (2 * num1);
            double raiz2 = (-num2 - Math.sqrt(discriminante)) / (2 * num1);
            System.out.println("As raízes são: " + raiz1 + " e " + raiz2);
        } else {
            System.out.println("As raízes da função são imaginárias.");
        }
        
        Main.voltarMenuExercicio2();
    }
}
