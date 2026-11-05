// 1. Apresenta a ação do topo sem a remover. 
// 2. Desfaz a última ação e apresenta a ação removida. 
// 3. Adiciona mais duas ações. 
// 4. Desfaz todas as ações, mostrando-as pela ordem de remoção. 
// 5. Evita erros quando a pilha estiver vazia. 
// 6. Cria um método estático desfazer(Deque<String> historico) que devolva a ação removida ou uma 
// mensagem adequada.

import java.util.ArrayDeque;
import java.util.Deque;

public class Exercicio4 {
    public static void main(String[] args) {
        Deque<String> historico = new ArrayDeque<>();
        historico.push("Escrever A");
        historico.push("Escrever B");
        historico.push("Apagar A");
        System.out.println("Ação no topo: " + historico.peek());// 1.

        System.out.println("Ação removida: " + desfazer(historico));// 2.
        // 3.

        historico.push("Escrever C");
        historico.push("Apagar B");
        // 4.

        while (!historico.isEmpty()) {
            System.out.println("Ação removida: " + desfazer(historico));
        }
    }

    // 5 e 6
    public static String desfazer(Deque<String> historico) {
        if (historico.isEmpty()) {
            return "Não há ações para desfazer.";
        }
        return historico.pop();
    }
}
