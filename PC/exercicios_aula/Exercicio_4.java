import java.awt.List;
import java.util.Arrays;
import java.util.Scanner;

import veiculo.Veiculo;
import veiculo.VeiculoAereo;
import veiculo.VeiculoAquatico;
import veiculo.VeiculoTerreste;

public class Exercicio_4 {

    public static void executar() {
        Veiculo[] listaVeiculos = null;
        int loop = 0;
        Scanner sc = new Scanner(System.in);
        while (loop == 0) {
          
        }
        System.out.println(
            "Quem quer adicSystem.outnar a lista:\n" +
            "1 - Veiculo\n" +
            "2 - Veiculo Aero\n" +
            "3 - Veiculo Terreste\n" +
            "4 - Veiculo Aquatico\n" +
            "5 - Ver Lista\n" +
            "6 - Executar Açao" +
            "7 - Sair\n"
        );
        String resposta = sc.nextLine();
        switch (resposta) {
            case "1":
                listaVeiculos[listaVeiculos.length + 1] = new Veiculo();
                break;
            case "2":
                listaVeiculos[listaVeiculos.length + 1] = new VeiculoAereo();
            case "3":
                listaVeiculos[listaVeiculos.length + 1] = new VeiculoTerreste();
                break;
            case "4":
                listaVeiculos[listaVeiculos.length + 1] = new VeiculoAquatico();
                break;
            case "5":
                System.out.println(Arrays.toString(listaVeiculos));
                break;
            case "6":
                System.out.println(Arrays.toString(listaVeiculos));
                System.out.println("Qual dos Veiculos pretende executar?");
                int index = Integer.parseInt(sc.nextLine());
                listaVeiculos[index].andar();
            case "7":
                loop = 1;
                break;
            default:
                System.out.println("Insere umas das opçoes no menu!");
                break;
        }
    }
}
