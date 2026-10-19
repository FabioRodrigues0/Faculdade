package pt.project;

import java.util.List;
import java.util.Scanner;

public class Registo {

  public static List<Integer> run(Scanner sc, List<Integer> notas) {

    System.out.print("Quantos notas pretende inserir?");

    int qnt = sc.nextInt();

    for (int i = 1; i <= qnt; i++) {
      System.out.print("\nNota " + i + ":");

      int nota = sc.nextInt();

      if (nota >= 0 && nota <= 20) {
        notas.add(nota);
      } else {
        System.out.print("Nota invalida");
      }
    }

    return notas;
  }
}
