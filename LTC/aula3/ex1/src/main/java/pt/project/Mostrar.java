package pt.project;

import java.util.Scanner;

class Mostrar {
  public static void run(Scanner sc) {
    System.out.println("Intruduza um numero: ");

    int num = sc.nextInt();

    for (int i = 1; i <= num; i++) {
      if ((i % 2) == 0) {
        System.out.println(i + " - par");
      } else {
        System.out.println(i + " - impar");
      }
    }
  }
}
