import java.util.Scanner;

public class Exercicio_3 {

    public static void executar() {
        Scanner sc = new Scanner(System.in);
        System.out.println(
            "Indique uma palava ou texto para confirmar se é um Palindromo:"
        );
        String resposta = sc.nextLine();
        resposta = resposta.toLowerCase();
        resposta = resposta.trim();
        resposta = resposta.replaceAll(" ", "");
        String inverso = new StringBuilder(resposta).reverse().toString();

        if (resposta.equals(inverso)) {
            System.out.println(
                String.format(
                    "A palavra ou texto: %s é um palindromó de %s",
                    resposta,
                    inverso
                )
            );
        } else {
            System.out.println(
                "A palavra ou texto:\n" +
                    resposta +
                    " não é um palindromó de:\n" +
                    inverso
            );
        }
    }
}
