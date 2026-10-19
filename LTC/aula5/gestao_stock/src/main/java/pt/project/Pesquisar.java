package pt.project;

import java.util.List;
import java.util.Optional;
import java.util.Scanner;

public class Pesquisar {

  public static void run(Scanner sc, List<Produto> produtos) {
    System.out.println("Codigo:");
    String cod = sc.next();

    Optional<Produto> encontrado =
        produtos.stream().filter(c -> c.get_codigo().equals(cod)).findFirst();

    if (encontrado.isPresent()) {
      Produto p = encontrado.get();
      System.out.println(
          p.get_codigo()
              + " - "
              + p.get_nome()
              + " "
              + String.format("%.2f", p.get_preco())
              + " € "
              + p.get_quantidade());
    } else {
      System.out.println("Nao existe nenhum produto com o codigo " + cod);
    }
  }
}
