import java.util.List;

public class Pesquisar {

    public Pesquisar() {
    }

    public static Integer sequencial(List<Integer> _lista, int valor) {
        for (int i = 0; i < _lista.size(); i++) {
            if (_lista.get(i) == valor) {
                return i;
            }
        }
        return -1;
    }

    public static Integer binaria(List<Integer> _lista, int valor) {
        int inicio = 0;
        int fim = _lista.size() - 1;

        while (inicio <= fim) {
            int meio = (inicio + fim) / 2;

            if (valor == _lista.get(meio)) {
                return meio;
            }

            if (_lista.get(meio) < valor) {
                inicio = meio + 1;
            } else {
                fim = meio - 1;
            }
        }
        return -1;
    }
}
