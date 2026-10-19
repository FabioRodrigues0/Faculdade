
import java.util.List;

public final class Pesquisar {

    public Pesquisar() {
    }

    public record Resultado(int posicao, int comparacoes) {

    }

    public static Resultado sequencial(List<Integer> _lista, int valor) {
        int comparacoes = 0;
        for (int i = 0; i < _lista.size(); i++) {
            comparacoes++;
            if (_lista.get(i) == valor) {
                return new Resultado(i, comparacoes);
            }
        }
        return new Resultado(-1, comparacoes);
    }

    public static Resultado binaria(List<Integer> _lista, int valor) {
        int comparacoes = 0;
        int inicio = 0;
        int fim = _lista.size() - 1;

        while (inicio <= fim) {
            int meio = (inicio + fim) / 2;
            comparacoes++;

            if (valor == _lista.get(meio)) {
                return new Resultado(meio, comparacoes);
            }

            if (_lista.get(meio) < valor) {
                inicio = meio + 1;
            } else {
                fim = meio - 1;
            }
        }
        return new Resultado(-1, comparacoes);
    }
}
