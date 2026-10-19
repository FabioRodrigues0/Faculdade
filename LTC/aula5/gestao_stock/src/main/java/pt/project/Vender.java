package pt.project;

import java.util.List;
import java.util.Optional;
import java.util.Scanner;

public class Vender {

  public static List<Produto> run(Scanner sc, List<Produto> produtos) {
    System.out.println("Codigo:");
    String cod = sc.next();

    Optional<Produto> encontrado =
        produtos.stream().filter(c -> c.get_codigo().equals(cod)).findFirst();

    if (encontrado.isPresent()) {
      Produto p = encontrado.get();
      int qtd;

      do {
        qtd = Leitura.inteiro(sc, "Quantidade:");
        if (qtd <= 0) {
          System.out.println("Quantidade invalida");
        }
      } while (qtd <= 0);

      if (qtd > p.get_quantidade()) {
        System.out.println("Stock insuficiente, existem apenas " + p.get_quantidade());
      } else {
        float total = p.get_preco() * qtd;

        p.set_quantidade(p.get_quantidade() - qtd);
        System.out.println("Quantidade vendida: " + qtd);
        System.out.println("Stock restante: " + p.get_quantidade());
        System.out.println("Valor total da venda: " + String.format("%.2f", total) + " €");
      }
    } else {
      System.out.println("Nao existe nenhum produto com o codigo " + cod);
    }

    return produtos;
  }
}
