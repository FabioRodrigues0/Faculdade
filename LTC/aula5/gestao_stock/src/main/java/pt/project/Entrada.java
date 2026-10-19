package pt.project;

import java.util.List;
import java.util.Optional;
import java.util.Scanner;

public class Entrada {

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

      p.set_quantidade(p.get_quantidade() + qtd);
      System.out.println(p.get_codigo() + " - " + p.get_nome() + " " + p.get_quantidade());
    } else {
      System.out.println("Nao existe nenhum produto com o codigo " + cod);
    }

    return produtos;
  }
}
