package pt.project;

import java.util.List;
import java.util.Scanner;

public class Pendentes {

  public static void run(Scanner sc, List<Tarefa> tarefas) {
    List<Tarefa> pendentes =
        tarefas.stream().filter(c -> c.get_estado().equals("Pendente")).toList();

    if (pendentes.isEmpty()) {
      System.out.println("Nao existem tarefas pendentes");
      return;
    }

    Mostrar.run(sc, pendentes);
  }
}
