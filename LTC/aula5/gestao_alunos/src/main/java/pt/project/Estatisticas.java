package pt.project;

import java.util.List;
import java.util.Scanner;

public class Estatisticas {

  public static void run(Scanner sc, List<Aluno> alunos) {
    if (alunos.isEmpty()) {
      System.out.println("Nao existem alunos registados");
      return;
    }

    float soma = 0.00f;
    int aprovados = 0;
    Aluno melhor = alunos.get(0);
    Aluno pior = alunos.get(0);

    for (Aluno aluno : alunos) {
      soma += aluno.get_nota();

      if (aluno.get_nota() >= 9.5f) {
        aprovados++;
      }
      if (aluno.get_nota() > melhor.get_nota()) {
        melhor = aluno;
      }
      if (aluno.get_nota() < pior.get_nota()) {
        pior = aluno;
      }
    }

    float media = soma / alunos.size();
    int reprovados = alunos.size() - aprovados;

    System.out.println("Estatisticas\n------------------");
    System.out.println("Total de alunos: " + alunos.size());
    System.out.println("Media: " + String.format("%.2f", media));
    System.out.println(
        "Melhor nota: " + melhor.get_numero() + " - " + melhor.get_nome() + " " + melhor.get_nota());
    System.out.println(
        "Pior nota: " + pior.get_numero() + " - " + pior.get_nome() + " " + pior.get_nota());
    System.out.println("Aprovados: " + aprovados);
    System.out.println("Reprovados: " + reprovados);
  }
}
