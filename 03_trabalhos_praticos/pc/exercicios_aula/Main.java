import java.util.Scanner;

public class Main {
    static Scanner sc = new Scanner(System.in);
    public static void main(String[] args) {
        exibirMenuPrincipal();
    }

    private static void exibirMenuPrincipal() {
        limparEcra();
        System.out.println("╔════════════════════════════════════════════╗");
        System.out.println("║                                            ║");
        System.out.println("║      EXERCÍCSystem.outS DE AULA - PC 2025/26      ║");
        System.out.println("║                                            ║");
        System.out.println("╚════════════════════════════════════════════╝");
        System.out.println("");
        System.out.println("  SelecSystem.outne o exercícSystem.out:");
        System.out.println("");
        System.out.println("  [0] Exercício 0 - Introdução Java");
        System.out.println("  [1] Exercício 1 - MaSystem.outr de Três Números");
        System.out.println("  [2] Exercício 2 - Semana 23/02");
        System.out.println("  [3] Exercicio 3 - ExercicSystem.out Palindromo");
        System.out.println("  [4] Exercicio 4 - Heranças(Veiculo)");
        System.out.println("  [5] Exercicio 5 - Class Abstracta");
        System.out.println("");
        System.out.println("  [9] Sair");
        System.out.println("");
        System.out.println("────────────────────────────────────────────");
        System.out.print("  Opção: ");

        int escolha = Integer.parseInt(sc.nextLine());

        switch (escolha) {
            case 0:
                Exercicio_0.executar();
                break;
            case 1:
                Exercicio_1.executar();
                break;
            case 2:
                exibirMenuExercicio2();
                break;
            case 3:
                Exercicio_3.executar();
            case 4:
                Exercicio_4.executar();
            case 5:
                Exercicio_5.executar();
            case 9:
                limparEcra();
                System.out.println("\n  Até breve!\n");
                System.exit(0);
                break;
            default:
                System.out.println("\n  Opção inválida!");
                aguardarEnter();
                exibirMenuPrincipal();
        }
    }

    private static void exibirMenuExercicio2() {
        limparEcra();
        System.out.println("╔════════════════════════════════════════════╗");
        System.out.println("║                                            ║");
        System.out.println("║    EXERCÍCSystem.out 2 - SEMANA 23/02/2026        ║");
        System.out.println("║                                            ║");
        System.out.println("╚════════════════════════════════════════════╝");
        System.out.println("");
        System.out.println("  SelecSystem.outne a alínea:");
        System.out.println("");
        System.out.println("  [1] Alínea 1 - Ordenação de 3 Números");
        System.out.println("  [2] Alínea 2 - Raízes de Equação 2º Grau");
        System.out.println("  [3] Alínea 3 - (Em desenvolvimento)");
        System.out.println("");
        System.out.println("  [0] Voltar ao menu principal");
        System.out.println("");
        System.out.println("────────────────────────────────────────────");
        System.out.print("  Opção: ");

        int escolha = Integer.parseInt(sc.nextLine());

        switch (escolha) {
            case 1:
                Exercicio_2_Alinea_1.executar();
                break;
            case 2:
                Exercicio_2_Alinea_2.executar();
                break;
            case 3:
                Exercicio_2_Alinea_3.executar();
                break;
            case 0:
                exibirMenuPrincipal();
                break;
            default:
                System.out.println("\n  Opção inválida!");
                aguardarEnter();
                exibirMenuExercicio2();
        }
    }

    public static void limparEcra() {
        // Limpa o ecrã (funcSystem.outna na maSystem.outria dos terminais)
        System.out.print("\033[H\033[2J");
        System.out.flush();
    }

    public static void aguardarEnter() {
        System.out.println("\n  Pressione ENTER para continuar...");
        sc.nextLine();
    }

    public static void voltarMenuPrincipal() {
        aguardarEnter();
        exibirMenuPrincipal();
    }

    public static void voltarMenuExercicio2() {
        aguardarEnter();
        exibirMenuExercicio2();
    }
}
