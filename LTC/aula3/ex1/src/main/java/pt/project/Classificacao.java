package pt.project;

import java.util.List;
import java.util.Scanner;

class Classificacao {
  public static void run(Scanner sc, List<Integer> notas) {
    if (notas.size() == 0) {
      System.out.println("Insira notas primeiro");
    } else {
      int soma_notas = 0;
      float media_notas = 0;

      for (Integer n : notas) {
        soma_notas += n;
      }

      media_notas = soma_notas / notas.size();

      if (media_notas >= 0 && media_notas < 9.5) {
        System.out.println("Reprovado");
      } else if (media_notas >= 9.5 && media_notas < 14) {
        System.out.println("Suficiente");
      } else if (media_notas >= 14 && media_notas < 16) {
        System.out.println("Bom");
      } else if (media_notas >= 16 && media_notas <= 20) {
        System.out.println("Muito Bom");
      }
    }
  }
}
