import java.util.ArrayList;
import java.util.List;
import java.util.Scanner;

public class Exercicio_2_Alinea_1 {

    public static void executar() {
        Scanner sc = new Scanner(System.in);
        Main.limparEcra();
        System.out.println("╔════════════════════════════════════════════╗");
        System.out.println("║   EX 2.1 - ORDENAÇÃO DE 3 NÚMEROS         ║");
        System.out.println("╚════════════════════════════════════════════╝");
        System.out.println("");
        
        List<Integer> nums = new ArrayList<>();
        for (int i = 0; i < 3; i++) {
            System.out.println("Introduza um número inteiro:");
            nums.add(Integer.parseInt(sc.nextLine()));
        }
        nums.sort(null);

        System.out.print("\nResultado: ");
        for (int i = 0; i < nums.size(); i++) {
            System.out.print(nums.get(i));
            if (i == nums.size() - 1) {
                break;
            }
            System.out.print(nums.get(i).equals(nums.get(i + 1)) ? "=" : "<");
        }
        System.out.println("");
        
        Main.voltarMenuExercicio2();
    }
}
