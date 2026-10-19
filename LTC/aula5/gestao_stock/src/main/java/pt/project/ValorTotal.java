package pt.project;

import java.util.List;
import java.util.Scanner;

public class ValorTotal {

  public static void run(Scanner sc, List<Produto> produtos) {
    if (produtos.isEmpty()) {
      System.out.println("Nao existem produtos registados");
      return;
    }

    float soma = 0.00f;

    for (Produto produto : produtos) {
      soma += produto.get_preco() * produto.get_quantidade();
    }

    System.out.println("Valor total do stock: " + String.format("%.2f", soma) + " €");
  }
}
