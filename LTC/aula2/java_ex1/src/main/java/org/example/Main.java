package org.example;

import java.util.Scanner;

//TIP To <b>Run</b> code, press <shortcut actionId="Run"/> or
// click the <icon src="AllIcons.Actions.Execute"/> icon in the gutter.
public class Main {
    static void main() {
        Scanner sc = new Scanner(System.in);
        System.out.println("Insira um nomero de 0 a 20");
        float num = sc.nextFloat();

        if ((num % 1) == 0) {
            System.out.print("Numero valido");
        } else {
            System.out.print("Numero invalido");
        }

        sc.close();
    }
}
