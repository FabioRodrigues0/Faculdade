package pt.project;

import java.util.Scanner;

public class Leitura {

  /** Lê um decimal aceitando tanto 1.3 como 1,3; repete até o valor ser um numero. */
  public static float decimal(Scanner sc, String pergunta) {
    while (true) {
      System.out.println(pergunta);
      String valor = sc.next();

      if (valor.matches("-?\\d+([.,]\\d+)?")) {
        return Float.parseFloat(valor.replace(',', '.'));
      }

      System.out.println("Valor invalido, indica um numero (ex: 1.3)");
    }
  }

  /** Lê um inteiro; se tiver casas decimais avisa e volta a pedir em vez de rebentar. */
  public static int inteiro(Scanner sc, String pergunta) {
    while (true) {
      System.out.println(pergunta);
      String valor = sc.next();

      if (valor.matches("-?\\d+")) {
        try {
          return Integer.parseInt(valor);
        } catch (NumberFormatException e) {
          System.out.println("Valor demasiado grande");
        }
      } else if (valor.matches("-?\\d*[.,]\\d*")) {
        System.out.println("Nao sao permitidas casas decimais, indica um numero inteiro");
      } else {
        System.out.println("Valor invalido, indica um numero inteiro");
      }
    }
  }
}
