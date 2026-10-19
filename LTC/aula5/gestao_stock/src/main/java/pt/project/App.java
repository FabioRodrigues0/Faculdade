package pt.project;

import java.util.ArrayList;
import java.util.List;
import java.util.Scanner;
import pt.project.Produto;
import pt.project.Registo;
import pt.project.Mostrar;
import pt.project.Pesquisar;
import pt.project.Entrada;
import pt.project.Vender;
import pt.project.ValorTotal;

/** Classe principal da aplicação. */
public class App {

  public static void menu() {
    System.out.println("===== GESTÃO DE STOCK =====");
    System.out.println("1. Adicionar produto");
    System.out.println("2. Listar produtos");
    System.out.println("3. Pesquisar produto");
    System.out.println("4. Entrada de stock");
    System.out.println("5. Vender produto");
    System.out.println("6. Valor total do stock");
    System.out.println("0. Sair");
    System.out.println("Escolha uma opção:");
  }

  /**
   * Ponto de entrada da aplicação.
   *
   * @param args argumentos da linha de comandos
   */
  public static void main(String[] args) {
    boolean isRun = true;
    Scanner sc = new Scanner(System.in);
    List<Produto> produtos = new ArrayList<Produto>();

    while (isRun) {
      menu();
      int op = sc.nextInt();

      switch (op) {
      case 1 -> {produtos = Registo.run(sc, produtos);}
      case 2 -> Mostrar.run(sc, produtos);
      case 3 -> Pesquisar.run(sc, produtos);
      case 4 -> {produtos = Entrada.run(sc, produtos);}
      case 5 -> {produtos = Vender.run(sc, produtos);}
      case 6 -> ValorTotal.run(sc, produtos);
      case 0 -> isRun = false;
      default -> System.out.println("Opção Invalida");
      }
    }
  }
}
