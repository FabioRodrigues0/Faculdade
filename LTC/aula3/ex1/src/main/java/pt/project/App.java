package pt.project;

import java.util.ArrayList;
import java.util.List;
import java.util.Scanner;

/** Classe principal da aplicação. */
public class App {

  private static void menu() {
    System.out.flush();
    System.out.println("======= SISTEMA DE GESTÃO DE ALUNOS =======");
    System.out.println("1 - Registar notas");
    System.out.println("2 - Calcular média");
    System.out.println("3 - Ver classificação");
    System.out.println("4 - Mostrar número de 1 até N");
    System.out.println("0 - Sair");
  }

  /**
   * Ponto de entrada da aplicação.
   *
   * @param args argumentos da linha de comandos
   */
  public static void main(String[] args) {
    menu();
    boolean isRun = true;
    List<Integer> notas = new ArrayList<Integer>();

    do {

      Scanner sc = new Scanner(System.in);
      int op = sc.nextInt();

      switch (op) {
        case 1 -> {
          System.out.flush();
          notas = Registo.run(sc, notas);
          menu();
        }
        case 2 -> {
          Media.run(sc, notas);
          menu();
        }
        case 3 -> {
          Classificacao.run(sc, notas);
          menu();
        }
        case 4 -> {
          Mostrar.run(sc);
          menu();
        }
        case 0 -> {
          isRun = false;
        }
        default -> System.out.print("Opção Invalida");
      }
    } while (isRun);
  }
}
