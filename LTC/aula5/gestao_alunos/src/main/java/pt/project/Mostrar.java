package pt.project;

import java.util.List;
import java.util.Scanner;

public class Mostrar {
  public static void run(Scanner sc, List<Aluno> alunos) {
    System.out.println("Nº    Nome       Nota\n------------------");
    for (Aluno aluno : alunos) {
      System.out.println(
          "" + aluno.get_numero() + " - " + aluno.get_nome() + " " + aluno.get_nota());
    }
  }
}
