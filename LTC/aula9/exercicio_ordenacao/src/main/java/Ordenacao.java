import java.util.ArrayList;
import java.util.List;

/**
 * Algoritmos de ordenacao partilhados pelos exercicios. Cada metodo recebe a
 * lista original (que nunca e alterada) e devolve uma copia ordenada com os
 * contadores.
 */
public final class Ordenacao {

    /**
     * Resultado de uma ordenacao. No insertion sort, trocas sao os
     * deslocamentos para a direita.
     */
    public record Resultado(List<Integer> lista, int comparacoes, int trocas) {
    }

    private Ordenacao() {
    }

    /**
     * Bubble sort otimizado: para quando uma passagem nao faz trocas, e cada
     * passagem compara menos um elemento (o maior ja ficou no fim).
     */
    public static Resultado bubbleSort(List<Integer> _original) {
        List<Integer> lista = new ArrayList<>(_original);
        int comparacoes = 0;
        int trocas = 0;
        int fim = lista.size() - 1;
        boolean houveTroca = true;
        while (houveTroca) {
            houveTroca = false;
            for (int i = 0; i < fim; i++) {
                comparacoes++;
                if (lista.get(i) > lista.get(i + 1)) {
                    int temp = lista.get(i);
                    lista.set(i, lista.get(i + 1));
                    lista.set(i + 1, temp);
                    trocas++;
                    houveTroca = true;
                }
            }
            fim--;
        }
        return new Resultado(lista, comparacoes, trocas);
    }

    /** Selection sort: em cada posicao poe o minimo do resto da lista. */
    public static Resultado selectionSort(List<Integer> _original) {
        List<Integer> lista = new ArrayList<>(_original);
        int comparacoes = 0;
        int trocas = 0;
        for (int i = 0; i < lista.size(); i++) {
            int min = i;
            for (int j = i + 1; j < lista.size(); j++) {
                if (lista.get(j) < lista.get(min)) {
                    min = j;
                }
                comparacoes++;
            }
            if (min != i) {
                int temp = lista.get(i);
                lista.set(i, lista.get(min));
                lista.set(min, temp);
                trocas++;
            }
        }
        return new Resultado(lista, comparacoes, trocas);
    }

    /** Insertion sort: conta comparacoes e deslocamentos para a direita. */
    public static Resultado insertionSort(List<Integer> _original) {
        List<Integer> lista = new ArrayList<>(_original);
        int comparacoes = 0;
        int deslocamentos = 0;
        for (int i = 1; i < lista.size(); i++) {
            int temp = lista.get(i);
            int j = i - 1;
            while (j >= 0) {
                comparacoes++;
                if (lista.get(j) > temp) {
                    lista.set(j + 1, lista.get(j));
                    deslocamentos++;
                    j = j - 1;
                } else {
                    break;
                }
            }
            lista.set(j + 1, temp);
        }
        return new Resultado(lista, comparacoes, deslocamentos);
    }
}
