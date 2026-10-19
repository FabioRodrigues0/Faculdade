package pt.project;

import java.util.List;
import java.util.Optional;
import java.util.Scanner;

public class Pesquisar {

  public static void run(Scanner sc, List<Aluno> alunos) {
    System.out.println("Numero:");
    int num = sc.nextInt();

    Optional<Aluno> encontrado = alunos.stream().filter(c -> c.get_numero() == num).findFirst();

    if (encontrado.isPresent()) {
      Aluno a = encontrado.get();
      System.out.println("" + a.get_numero() + " - " + a.get_nome() + " " + a.get_nota());
    } else {
      System.out.println("Nao existe nenhum aluno com o numero " + num);
    }
  }
}
