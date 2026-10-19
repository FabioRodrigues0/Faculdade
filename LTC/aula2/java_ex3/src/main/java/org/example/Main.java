package org.example;

import java.util.Scanner;

// TIP To <b>Run</b> code, press <shortcut actionId="Run"/> or
// click the <icon src="AllIcons.Actions.Execute"/> icon in the gutter.
public class Main {
  static void main() {
    Scanner sc = new Scanner(System.in);
    int num_user = 1;
    int qnt = 0;
    int soma = 0;

    do {
      System.out.println("Inseria um numero:");
      int num = sc.nextInt();
      if (num > 0) {
        qnt++;
        soma = num + soma;
      }

      if (num == 0) {
        num_user = 0;
        break;
      }
    } while (num_user == 0);
  }
}
