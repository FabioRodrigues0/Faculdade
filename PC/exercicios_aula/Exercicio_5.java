import java.awt.List;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Scanner;

import formas.Circulo;
import formas.Forma;
import formas.Retangulo;
import formas.Triangulo;
import veiculo.Veiculo;
import veiculo.VeiculoAereo;
import veiculo.VeiculoAquatico;
import veiculo.VeiculoTerreste;

public class Exercicio_5 {

    public static void executar() {
        ArrayList<Forma> listaFormas = new ArrayList<>();
        int loop = 0;
        Scanner sc = new Scanner(System.in);
        while (loop == 0) {

        System.out.println(
                "Quem quer adicionar a lista:\n" +
                        "1 - Circulo\n" +
                        "2 - Retangulo\n" +
                        "3 - Triangulo\n" +
                        "4 - Ver Lista\n\n" +
                        "OU EXEMPLO(1.2) item 1 operaçao 2\n" +
                        "9 - Sair\n"
        );
            String resposta = sc.nextLine();

            if (resposta.matches("[1-3]")) {
                switch (resposta) {
                    case "1" -> listaFormas.add(new Circulo());
                    case "2" -> listaFormas.add(new Retangulo());
                    case "3" -> listaFormas.add(new Triangulo());
                }
            } else if (resposta.equals("4")) {
                System.out.println(listaFormas);
            } else if (resposta.equals("9")) {
                loop = 1;
            } else if (resposta.matches("\\d+[.]\\d+")) {
                String[] partes = resposta.split("[.]");
                int item = Integer.parseInt(partes[0]);
                int op   = Integer.parseInt(partes[1]);

                if (item < 1 || item > listaFormas.size()) {
                    System.out.println("Item inválido");
                } else {
                    listaFormas.get(item - 1).executarOperacao(op);
                }
            } else {
                System.out.println("Opção inválida");
            }
        }
    }

    public static void main(String[] args) {
        executar();
    }
}
