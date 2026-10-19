package pt.project;

import java.util.List;
import java.util.Scanner;

public class Media {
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

      System.out.println("Media: " + media_notas);
    }
  }
}
