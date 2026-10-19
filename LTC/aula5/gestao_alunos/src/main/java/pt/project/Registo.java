package pt.project;

import java.util.List;
import java.util.Scanner;

public class Registo {

  public static List<Aluno> run(Scanner sc, List<Aluno> alunos) {
    boolean num_certo = true;
    boolean nota_certa = true;
    float nota = 0.00f;
    String nome = "";
    int num = 0;

    while (num_certo) {
      System.out.println("Numero:");
      num = sc.nextInt();
      int numero = num;

      boolean existe = alunos.stream().anyMatch(c -> c.get_numero() == numero);

      if (existe) {
        System.out.println("Já existe um aluno com esse numero, indica um numero valido");
      } else {
        num_certo = false;
      }
    }

    sc.nextLine();
    System.out.println("Nome: ");
    nome = sc.nextLine();

    while (nota_certa) {
      System.out.println("Nota:");
      nota = sc.nextFloat();

      if (nota >= 0 && nota <= 20) {
        nota_certa = false;
      } else {
        System.out.println("Nota invalida");
      }
    }

    alunos.add(new Aluno(num, nome, nota));

    return alunos;
  }
}
