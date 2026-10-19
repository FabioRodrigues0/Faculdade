package pt.project;

import java.util.Scanner;

/** Classe principal da aplicação. */
public class App {

  /**
   * Ponto de entrada da aplicação.
   *
   * @param args argumentos da linha de comandos
   */
  public static void main(String[] args) {
    Scanner sc = new Scanner(System.in);
    boolean isRun = true;

    do {
      System.out.println("1 - Mostrar Mensagem");
      System.out.println("2 - Mostrar outra mensagem");
      System.out.println("0 - Sair");

      int op = sc.nextInt();

      switch (op) {
        case 1 -> {
          System.out.println("Uma mensagem");
      }
        case 2 -> {
          System.out.println(
              "Uma outra mesagem totalmente diferente da outra anterior que era curta e direta");
        }
        case 0 -> {
          isRun = false;
        }
        default -> {
          break;
        }
      }

    } while (isRun);
  }
}
