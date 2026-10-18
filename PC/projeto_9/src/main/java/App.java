import java.util.ArrayList;
import java.util.Scanner;
import models.CaixaGenerica;

/**
 * Classe principal da aplicação.
 */
public class App {

    /**
     * Ponto de entrada da aplicação.
     *
     * @param args argumentos da linha de comandos
     */
    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);
        ArrayList<CaixaGenerica<Integer>> listCaixas = new ArrayList<>();
        int loop = 0;

        while (loop == 0) {

            System.out.println("--- MENU CAIXA MAGICA ---");
            System.out.println("1 - Adicionar item a caixa magica");
            System.out.println("2 - Listar items da caixa magica");
            System.out.println("3 - Remover item a caixa magica");
            System.out.println("4 - Sair");

            int opcao_menu = sc.nextInt();
            switch (opcao_menu) {
                case 1:
                    System.out.println("Que numero deseja inserir a casa magica:");
                    int num = sc.nextInt();

                    CaixaGenerica<Integer> caixa1 = new CaixaGenerica<>();
                    caixa1.guarda(num);

                    listCaixas.add(caixa1);
                    break;
                case 2:
                    System.out.println("\nCaixas Magicas:");
                    listCaixas.forEach(caixa -> {
                        System.out.println("" + caixa.consulta());
                    });
                    break;
                case 3:
                    listCaixas.forEach(caixa -> {
                        System.out.println("" + caixa.consulta());
                    });
                    System.out.println("");
                    System.out.println("Indique o valor da lista que deseja remover:");
                    int num_remove = sc.nextInt();

                    listCaixas.stream()
                            .filter(caixa -> caixa.consulta() == num_remove)
                        .forEach(caixa -> {
                                caixa.retira();
                                System.out.println("Item retirado");
                            });
                    listCaixas.removeIf(caixa -> caixa.consulta() == null);
                    // code block
                    break;
                case 4:
                    System.out.println("Volte sempre...");

                    try {
                        Thread.sleep(1000);
                        loop = 1;
                    } catch (Exception e) {
                        System.out.println(e);
                    }
                    ;
                    break;
                default:
                    // code block
            }
        }
        sc.close();
    }
}
