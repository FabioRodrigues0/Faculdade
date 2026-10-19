package pt.project;

import java.util.List;
import java.util.Scanner;

public class Registo {

  public static List<Tarefa> run(Scanner sc, List<Tarefa> tarefas) {
    boolean desc_certa = true;
    boolean prio_certa = true;
    String descricao = "";
    int prioridade = 0;

    sc.nextLine();

    while (desc_certa) {
      System.out.println("Descricao: ");
      descricao = sc.nextLine().trim();

      if (descricao.isEmpty()) {
        System.out.println("Descricao invalida");
      } else {
        desc_certa = false;
      }
    }

    while (prio_certa) {
      System.out.println("Prioridade (1 - Baixa, 2 - Média, 3 - Alta):");
      prioridade = sc.nextInt();

      if (prioridade >= 1 && prioridade <= 3) {
        prio_certa = false;
      } else {
        System.out.println("Prioridade invalida");
      }
    }

    Tarefa t = new Tarefa(descricao, prioridade);
    tarefas.add(t);
    System.out.println("Tarefa criada com o ID " + t.get_id());

    return tarefas;
  }
}
