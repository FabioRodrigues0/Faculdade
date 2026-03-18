import java.util.ArrayList;
import java.util.List;

public class Exercicio_2_Alinea_1 {

    public static void executar() {
        Main.limparEcra();
        IO.println("╔════════════════════════════════════════════╗");
        IO.println("║   EX 2.1 - ORDENAÇÃO DE 3 NÚMEROS         ║");
        IO.println("╚════════════════════════════════════════════╝");
        IO.println("");
        
        List<Integer> nums = new ArrayList<>();
        for (int i = 0; i < 3; i++) {
            IO.println("Introduza um número inteiro:");
            nums.add(Integer.parseInt(IO.readln()));
        }
        nums.sort(null);

        IO.print("\nResultado: ");
        for (int i = 0; i < nums.size(); i++) {
            IO.print(nums.get(i));
            if (i == nums.size() - 1) {
                break;
            }
            IO.print(nums.get(i).equals(nums.get(i + 1)) ? "=" : "<");
        }
        IO.println("");
        
        Main.voltarMenuExercicio2();
    }
}
