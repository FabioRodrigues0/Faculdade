package pt.project;

import java.util.List;
import java.util.Scanner;

public class Mostrar {
  public static void run(Scanner sc, List<Produto> produtos) {
    System.out.println(String.format("%-10s%-15s%-12s%s", "Código", "Produto", "Preço", "Stock"));
    System.out.println("---------------------------------------------");
    for (Produto produto : produtos) {
      System.out.println(
          String.format(
              "%-10s%-15s%-12s%d",
              produto.get_codigo(),
              produto.get_nome(),
              String.format("%.2f", produto.get_preco()) + " €",
              produto.get_quantidade()));
    }
  }
}
