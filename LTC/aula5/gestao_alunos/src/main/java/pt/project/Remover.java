package pt.project;

import java.util.List;
import java.util.Optional;
import java.util.Scanner;

public class Remover {

  public static List<Aluno> run(Scanner sc, List<Aluno> alunos) {
    System.out.println("Numero:");
    int num = sc.nextInt();

    Optional<Aluno> encontrado = alunos.stream().filter(c -> c.get_numero() == num).findFirst();

    if (encontrado.isPresent()) {
      Aluno a = encontrado.get();
      alunos.remove(a);
      System.out.println("Aluno removido: " + a.get_numero() + " - " + a.get_nome());
    } else {
      System.out.println("Nao existe nenhum aluno com o numero " + num);
    }

    return alunos;
  }
}
