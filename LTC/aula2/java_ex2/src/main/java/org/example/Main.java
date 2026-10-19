package org.example;

import java.util.Scanner;

//TIP To <b>Run</b> code, press <shortcut actionId="Run"/> or
// click the <icon src="AllIcons.Actions.Execute"/> icon in the gutter.
public class Main {
    static void main() {
        Scanner sc = new Scanner(System.in);

        System.out.println("Que operaçao deseja realizar");
        System.out.println("1-Adicionar");
        System.out.println("2-Consultar");
        System.out.println("3-Alterar");
        System.out.println("0-Sair");

        int op = sc.nextInt();

        switch (op) {
            case 0 -> sc.close();
            case 1-> System.out.println("Adicionar");
            case 2-> System.out.println("Consultar");
            case 3-> System.out.println("Alterar");
            default-> System.out.println("Opção invalida");
        }

        sc.close();
    }
}
