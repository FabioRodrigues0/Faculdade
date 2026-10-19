package pt.project;

import java.util.ArrayList;
import java.util.List;
import java.util.Scanner;
import pt.project.Tarefa;
import pt.project.Registo;
import pt.project.Mostrar;
import pt.project.Pendentes;
import pt.project.Concluir;
import pt.project.Remover;
import pt.project.Resumo;

/** Classe principal da aplicação. */
public class App {

  public static void menu() {
    System.out.println("===== GESTOR DE TAREFAS =====");
    System.out.println("1. Criar tarefa");
    System.out.println("2. Listar todas as tarefas");
    System.out.println("3. Listar tarefas pendentes");
    System.out.println("4. Concluir tarefa");
    System.out.println("5. Remover tarefa");
    System.out.println("6. Resumo");
    System.out.println("0. Sair");
    System.out.println("Escolha uma opção:");
  }

  /**
   * Ponto de entrada da aplicação.
   *
   * @param args argumentos da linha de comandos
   */
  public static void main(String[] args) {
    boolean isRun = true;
    Scanner sc = new Scanner(System.in);
    List<Tarefa> tarefas = new ArrayList<Tarefa>();

    while (isRun) {
      menu();
      int op = sc.nextInt();

      switch (op) {
      case 1 -> {tarefas = Registo.run(sc, tarefas);}
      case 2 -> Mostrar.run(sc, tarefas);
      case 3 -> Pendentes.run(sc, tarefas);
      case 4 -> {tarefas = Concluir.run(sc, tarefas);}
      case 5 -> {tarefas = Remover.run(sc, tarefas);}
      case 6 -> Resumo.run(sc, tarefas);
      case 0 -> isRun = false;
      default -> System.out.println("Opção Invalida");
      }
    }
  }
}
