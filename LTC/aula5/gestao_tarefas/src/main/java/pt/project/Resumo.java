package pt.project;

import java.util.List;
import java.util.Scanner;

public class Resumo {

  public static void run(Scanner sc, List<Tarefa> tarefas) {
    int pendentes = 0;
    int alta = 0;
    int media = 0;
    int baixa = 0;

    for (Tarefa tarefa : tarefas) {
      if (tarefa.get_estado().equals("Pendente")) {
        pendentes++;

        if (tarefa.get_prioridade() == 3) {
          alta++;
        }
        if (tarefa.get_prioridade() == 2) {
          media++;
        }
        if (tarefa.get_prioridade() == 1) {
          baixa++;
        }
      }
    }

    int concluidas = tarefas.size() - pendentes;

    System.out.println("Resumo\n------------------");
    System.out.println("Total de tarefas: " + tarefas.size());
    System.out.println("Pendentes: " + pendentes);
    System.out.println("Concluídas: " + concluidas);
    System.out.println("Pendentes com prioridade alta: " + alta);
    System.out.println("Pendentes com prioridade média: " + media);
    System.out.println("Pendentes com prioridade baixa: " + baixa);
  }
}
