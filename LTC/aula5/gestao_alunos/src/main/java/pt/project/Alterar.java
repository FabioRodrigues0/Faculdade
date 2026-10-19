package pt.project;

import java.util.List;
import java.util.Optional;
import java.util.Scanner;

public class Alterar {

  public static List<Aluno> run(Scanner sc, List<Aluno> alunos) {
    System.out.println("Numero:");
    int num = sc.nextInt();

    Optional<Aluno> encontrado = alunos.stream().filter(c -> c.get_numero() == num).findFirst();

    if (encontrado.isPresent()) {
      Aluno a = encontrado.get();
      float nota;

      do {
        System.out.println("Nota:");
        nota = sc.nextFloat();
        if (nota < 0 || nota > 20) {
          System.out.println("Nota invalida");
        }
      } while (nota < 0 || nota > 20);

      a.set_nota(nota);
      System.out.println(a.get_numero() + " - " + a.get_nome() + " " + a.get_nota());
    } else {
      System.out.println("Nao existe nenhum aluno com o numero " + num);
    }

    return alunos;
  }
}
