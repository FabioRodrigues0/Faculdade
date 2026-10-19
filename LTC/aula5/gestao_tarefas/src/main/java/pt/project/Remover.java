package pt.project;

import java.util.List;
import java.util.Optional;
import java.util.Scanner;

public class Remover {

  public static List<Tarefa> run(Scanner sc, List<Tarefa> tarefas) {
    System.out.println("ID:");
    int id = sc.nextInt();

    Optional<Tarefa> encontrado = tarefas.stream().filter(c -> c.get_id() == id).findFirst();

    if (encontrado.isPresent()) {
      Tarefa t = encontrado.get();
      tarefas.remove(t);
      System.out.println("Tarefa removida: " + t.get_id() + " - " + t.get_descricao());
    } else {
      System.out.println("Nao existe nenhuma tarefa com o ID " + id);
    }

    return tarefas;
  }
}
