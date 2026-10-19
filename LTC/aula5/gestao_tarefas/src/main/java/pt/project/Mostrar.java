package pt.project;

import java.util.List;
import java.util.Scanner;

public class Mostrar {
  public static void run(Scanner sc, List<Tarefa> tarefas) {
    if (tarefas.isEmpty()) {
      System.out.println("Nao existem tarefas para mostrar");
      return;
    }

    System.out.println(
        String.format("%-6s%-12s%-12s%s", "ID", "Prioridade", "Estado", "Descrição"));
    System.out.println("----------------------------------------------------");
    for (Tarefa tarefa : tarefas) {
      System.out.println(
          String.format(
              "%-6d%-12s%-12s%s",
              tarefa.get_id(),
              tarefa.get_prioridade_nome(),
              tarefa.get_estado(),
              tarefa.get_descricao()));
    }
  }
}
