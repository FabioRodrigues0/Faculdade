package pt.project;

import java.util.List;
import java.util.Scanner;

public class Registo {

  public static List<Produto> run(Scanner sc, List<Produto> produtos) {
    boolean cod_certo = true;
    boolean preco_certo = true;
    boolean qtd_certa = true;
    float preco = 0.00f;
    String nome = "";
    String cod = "";
    int qtd = 0;

    while (cod_certo) {
      System.out.println("Codigo:");
      cod = sc.next();
      String codigo = cod;

      boolean existe = produtos.stream().anyMatch(c -> c.get_codigo().equals(codigo));

      if (existe) {
        System.out.println("Já existe um produto com esse codigo, indica um codigo valido");
      } else {
        cod_certo = false;
      }
    }

    sc.nextLine();
    System.out.println("Nome: ");
    nome = sc.nextLine();

    while (preco_certo) {
      preco = Leitura.decimal(sc, "Preco:");

      if (preco > 0) {
        preco_certo = false;
      } else {
        System.out.println("Preco invalido");
      }
    }

    while (qtd_certa) {
      qtd = Leitura.inteiro(sc, "Quantidade:");

      if (qtd >= 0) {
        qtd_certa = false;
      } else {
        System.out.println("Quantidade invalida");
      }
    }

    produtos.add(new Produto(cod, nome, preco, qtd));

    return produtos;
  }
}
