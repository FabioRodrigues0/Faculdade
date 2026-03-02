import java.util.ArrayList;
import java.util.List;
import java.util.Scanner;
import java.io.BufferedReader;
import java.io.FileReader;
import java.io.IOException;

public class Main {    
    public static void main(String[] args) throws IOException {
        List<String> client_choices = new ArrayList<>();
        List<Produto> produtos = new ArrayList<>();
        double orcamento = 0.0;
        
        BufferedReader br = new BufferedReader(new FileReader("produtos_supermercado.csv"));
        String linha;
        
        br.readLine();
        while ((linha = br.readLine()) != null) {
            String[] campos = linha.split(",");
            Produto produto = new Produto(campos[0], Double.parseDouble(campos[1]), Double.parseDouble(campos[2]), Double.parseDouble(campos[3]), Float.parseFloat(campos[4]));
            produtos.add(produto);
        }
        br.close();
        
        Scanner scanner = new Scanner(System.in);
        // Ler linha a linha
        
        System.out.println("Indique 3 produtos que vai desejar comprar:");
        
        client_choices.add(scanner.next());
        client_choices.add(scanner.next());
        client_choices.add(scanner.next());
        
        System.out.println("---");
        System.out.println("Indique o seu orçamento:");
        orcamento = scanner.nextDouble();
        System.out.println("---");
        
        String fatura = "----Fatura----\n\n";
        double total_pagar = 0;
        
        for (String choice : client_choices) {
            Produto produto = Shop.procurarProduto(produtos, choice);
            
            double a = 1;
            double b = produto.getPreco1()+produto.getPreco2()+produto.getPreco3();
            double c = (produto.getPreco1()*produto.getPreco2()*produto.getPreco3())/(orcamento/3);
            
            double raiz1 = (-b + Math.sqrt(Math.pow(b, 2) - 4 * a * c)) / (2 * a);
            double raiz2 = (-b - Math.sqrt(Math.pow(b, 2) - 4 * a * c)) / (2 * a);
            
            double min1 = Math.min(Math.abs(produto.getPreco1()-raiz1), Math.abs(produto.getPreco1()-raiz2));
            double min2 = Math.min(Math.abs(produto.getPreco2()-raiz1), Math.abs(produto.getPreco2()-raiz2));
            double min3 = Math.min(Math.abs(produto.getPreco3()-raiz1), Math.abs(produto.getPreco3()-raiz2));

            fatura += min1 < min2 && min1 < min3
                ? "> " + produto.getNome() + " : " + produto.getPreco1() + " desc: " + (produto.getDesconto()*100) + "%%\n"
                : min2 < min3
                    ? "> " + produto.getNome() + " : " + produto.getPreco2() + " desc: " + (produto.getDesconto()*100) + "%%\n"
                    : "> " + produto.getNome() + " : " + produto.getPreco3() + " desc: " + (produto.getDesconto()*100) + "%%\n";
              
            total_pagar += min1 < min2 && min1 < min3
                ? produto.getPreco1() * (1+produto.getDesconto())
                : min2 < min3
                    ? produto.getPreco2() * (1+produto.getDesconto())
                    : produto.getPreco3() * (1+produto.getDesconto());
                    
        }
        fatura += "Total: %.2f";
        
        System.out.printf(fatura, total_pagar);
    }
}
