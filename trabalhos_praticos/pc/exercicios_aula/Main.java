public class Main {

    public static void main(String[] args) {
        exibirMenuPrincipal();
    }

    private static void exibirMenuPrincipal() {
        limparEcra();
        IO.println("╔════════════════════════════════════════════╗");
        IO.println("║                                            ║");
        IO.println("║      EXERCÍCIOS DE AULA - PC 2025/26      ║");
        IO.println("║                                            ║");
        IO.println("╚════════════════════════════════════════════╝");
        IO.println("");
        IO.println("  Selecione o exercício:");
        IO.println("");
        IO.println("  [0] Exercício 0 - Introdução Java");
        IO.println("  [1] Exercício 1 - Maior de Três Números");
        IO.println("  [2] Exercício 2 - Semana 23/02");
        IO.println("  [3] Exercicio 3 - Exercicio Palindromo");
        IO.println("");
        IO.println("  [9] Sair");
        IO.println("");
        IO.println("────────────────────────────────────────────");
        IO.print("  Opção: ");
        
        int escolha = Integer.parseInt(IO.readln());
        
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
            case 9:
                limparEcra();
                IO.println("\n  Até breve!\n");
                System.exit(0);
                break;
            default:
                IO.println("\n  Opção inválida!");
                aguardarEnter();
                exibirMenuPrincipal();
        }
    }

    private static void exibirMenuExercicio2() {
        limparEcra();
        IO.println("╔════════════════════════════════════════════╗");
        IO.println("║                                            ║");
        IO.println("║    EXERCÍCIO 2 - SEMANA 23/02/2026        ║");
        IO.println("║                                            ║");
        IO.println("╚════════════════════════════════════════════╝");
        IO.println("");
        IO.println("  Selecione a alínea:");
        IO.println("");
        IO.println("  [1] Alínea 1 - Ordenação de 3 Números");
        IO.println("  [2] Alínea 2 - Raízes de Equação 2º Grau");
        IO.println("  [3] Alínea 3 - (Em desenvolvimento)");
        IO.println("");
        IO.println("  [0] Voltar ao menu principal");
        IO.println("");
        IO.println("────────────────────────────────────────────");
        IO.print("  Opção: ");
        
        int escolha = Integer.parseInt(IO.readln());
        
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
                IO.println("\n  Opção inválida!");
                aguardarEnter();
                exibirMenuExercicio2();
        }
    }

    public static void limparEcra() {
        // Limpa o ecrã (funciona na maioria dos terminais)
        IO.print("\033[H\033[2J");
        System.out.flush();
    }

    public static void aguardarEnter() {
        IO.println("\n  Pressione ENTER para continuar...");
        IO.readln();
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
