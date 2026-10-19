package pt.project;

import java.util.ArrayList;
import java.util.List;
import java.util.Scanner;
import pt.project.Aluno;
import pt.project.Registo;
import pt.project.Mostrar;
import pt.project.Pesquisar;
import pt.project.Alterar;
import pt.project.Remover;
import pt.project.Estatisticas;

/** Classe principal da aplicação. */
public class App {

  public static void menu() {
    System.out.println("1 - Inserir Aluno");
    System.out.println("2 - Listar Alunos");
    System.out.println("3 - Pesquisar Aluno");
    System.out.println("4 - Alterar Nota");
    System.out.println("5 - Remover Aluno");
    System.out.println("6 - Estatisticas");
    System.out.println("0 - Sair");
  }

  /**
   * Ponto de entrada da aplicação.
   *
   * @param args argumentos da linha de comandos
   */
  public static void main(String[] args) {
    boolean isRun = true;
    Scanner sc = new Scanner(System.in);
    List<Aluno> alunos = new ArrayList<Aluno>();

    while (isRun) {
      menu();
      int op = sc.nextInt();

      switch (op) {
      case 1 -> {alunos = Registo.run(sc, alunos);}
      case 2 -> Mostrar.run(sc, alunos);
      case 3 -> Pesquisar.run(sc, alunos);
      case 4 -> {alunos = Alterar.run(sc, alunos);}
      case 5 -> {alunos = Remover.run(sc, alunos);}
      case 6 -> Estatisticas.run(sc, alunos);
      case 0 -> isRun = false;
      default -> System.out.println("Opção Invalida");
      }
    }
  }
}
