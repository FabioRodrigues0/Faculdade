public class Exercicio_3 {

    public static void executar() {
        IO.println(
            "Indique uma palava ou texto para confirmar se é um Palindromo:"
        );
        String resposta = IO.readln();
        resposta = resposta.toLowerCase();
        resposta = resposta.trim();
        resposta = resposta.replaceAll(" ", "");
        String inverso = new StringBuilder(resposta).reverse().toString();

        if (resposta.equals(inverso)) {
            IO.println(
                String.format(
                    "A palavra ou texto: %s é um palindromó de %s",
                    resposta,
                    inverso
                )
            );
        } else {
            IO.println(
                "A palavra ou texto:\n" +
                    resposta +
                    " não é um palindromó de:\n" +
                    inverso
            );
        }
    }
}
