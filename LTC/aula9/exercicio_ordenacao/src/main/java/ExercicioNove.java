import fabiorodrigues.bricks.components.Box;
import fabiorodrigues.bricks.components.Button;
import fabiorodrigues.bricks.components.Card;
import fabiorodrigues.bricks.components.Column;
import fabiorodrigues.bricks.components.Row;
import fabiorodrigues.bricks.components.Text;
import fabiorodrigues.bricks.core.BricksApplication;
import fabiorodrigues.bricks.core.BricksScene;
import fabiorodrigues.bricks.core.Component;
import fabiorodrigues.bricks.core.State;
import fabiorodrigues.bricks.style.Modifier;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import javafx.geometry.Pos;
import javafx.scene.paint.Color;

public class ExercicioNove extends BricksScene {
    private final BricksApplication app;

    // cada um guarda o resultado para [A, B, C] (vazio ate carregar no botao)
    private final State<List<Ordenacao.Resultado>> bubble = state(List.of());
    private final State<List<Ordenacao.Resultado>> selection = state(List.of());
    private final State<List<Ordenacao.Resultado>> insertion = state(List.of());

    // vetores de 100 elementos do exercicio 9
    private static final int TAMANHO = 100;
    private final List<Integer> vetorA = crescente();
    private final List<Integer> vetorB = decrescente();
    private final List<Integer> vetorC = aleatorio();

    ExercicioNove(BricksApplication _app) {
        super(_app);
        this.app = _app;
    }

    /** A: 1, 2, ..., 100. */
    private static List<Integer> crescente() {
        List<Integer> lista = new ArrayList<>();
        for (int i = 1; i <= TAMANHO; i++) {
            lista.add(i);
        }
        return List.copyOf(lista);
    }

    /** B: 100, 99, ..., 1. */
    private static List<Integer> decrescente() {
        List<Integer> lista = new ArrayList<>();
        for (int i = TAMANHO; i >= 1; i--) {
            lista.add(i);
        }
        return List.copyOf(lista);
    }

    /** C: os numeros de 1 a 100 baralhados (muda a cada vez que abre o exercicio). */
    private static List<Integer> aleatorio() {
        List<Integer> lista = new ArrayList<>(crescente());
        Collections.shuffle(lista);
        return List.copyOf(lista);
    }

    private Component resultado(State<List<Ordenacao.Resultado>> _algoritmo, int _vetor) {
        if (_algoritmo.get().isEmpty()) {
            return new Text("-");
        }
        Ordenacao.Resultado r = _algoritmo.get().get(_vetor);
        return new Column()
            .gap(0)
            .children(
                new Text("Comparações: " + r.comparacoes()),
                new Text("Trocas: " + r.trocas())
            );
    }

    private Modifier celula(double largura, boolean ultima) {
        return new Modifier()
            .width(largura)
            .padding(8)
            .alignment(Pos.CENTER)
            .border(Color.LIGHTGRAY, 0, ultima ? 0 : 1, 0, 0);
    }

    @Override
    public Component render() {
        Modifier cabecalho = new Modifier().border(Color.GRAY, 0, 0, 2, 0);

        return new Column()
            .modifier(new Modifier().padding(20))
            .gap(10)
            .children(
                new Text("Exercicio 9").fontSize(16).modifier(new Modifier().margin(0, 0, 10, 0)),
                new Card()
                    .padding(16)
                    .children(
                        new Column()
                            .children(
                                new Row()
                                    .modifier(cabecalho)
                                    .children(
                                        new Box()
                                            .modifier(celula(130, false))
                                            .children(new Text("Lista").bold()),
                                        new Box()
                                            .modifier(celula(150, false))
                                            .children(new Text("").bold()),
                                        new Box()
                                            .modifier(celula(180, false))
                                            .children(new Text("Vetor A").bold()),
                                        new Box()
                                            .modifier(celula(180, false))
                                            .children(new Text("Vetor B").bold()),
                                        new Box()
                                            .modifier(celula(180, true))
                                            .children(new Text("Vetor C").bold())
                                    ),
                                new Row()
                                    .children(
                                        new Box()
                                            .modifier(celula(130, false))
                                            .children(new Text("Bubble Sort").fontSize(16)),
                                        new Box()
                                            .modifier(celula(150, false))
                                            .children(new Button("ordenar").onClick(() -> {
                                                bubble
                                                    .set(
                                                        List
                                                            .of(
                                                                Ordenacao.bubbleSort(vetorA),
                                                                Ordenacao.bubbleSort(vetorB),
                                                                Ordenacao.bubbleSort(vetorC)
                                                            )
                                                    );
                                                // state() nao redesenha o ecra sozinho
                                                rerender();
                                            })),
                                        new Box()
                                            .modifier(celula(180, false))
                                            .children(resultado(bubble, 0)),
                                        new Box()
                                            .modifier(celula(180, false))
                                            .children(resultado(bubble, 1)),
                                        new Box()
                                            .modifier(celula(180, true))
                                            .children(resultado(bubble, 2))
                                    ),
                                new Row()
                                    .children(
                                        new Box()
                                            .modifier(celula(130, false))
                                            .children(new Text("Selection Sort").fontSize(16)),
                                        new Box()
                                            .modifier(celula(150, false))
                                            .children(new Button("ordenar").onClick(() -> {
                                                selection
                                                    .set(
                                                        List
                                                            .of(
                                                                Ordenacao.selectionSort(vetorA),
                                                                Ordenacao.selectionSort(vetorB),
                                                                Ordenacao.selectionSort(vetorC)
                                                            )
                                                    );
                                                rerender();
                                            })),
                                        new Box()
                                            .modifier(celula(180, false))
                                            .children(resultado(selection, 0)),
                                        new Box()
                                            .modifier(celula(180, false))
                                            .children(resultado(selection, 1)),
                                        new Box()
                                            .modifier(celula(180, true))
                                            .children(resultado(selection, 2))
                                    ),
                                new Row()
                                    .children(
                                        new Box()
                                            .modifier(celula(130, false))
                                            .children(new Text("Insertion Sort").fontSize(16)),
                                        new Box()
                                            .modifier(celula(150, false))
                                            .children(new Button("ordenar").onClick(() -> {
                                                insertion
                                                    .set(
                                                        List
                                                            .of(
                                                                Ordenacao.insertionSort(vetorA),
                                                                Ordenacao.insertionSort(vetorB),
                                                                Ordenacao.insertionSort(vetorC)
                                                            )
                                                    );
                                                rerender();
                                            })),
                                        new Box()
                                            .modifier(celula(180, false))
                                            .children(resultado(insertion, 0)),
                                        new Box()
                                            .modifier(celula(180, false))
                                            .children(resultado(insertion, 1)),
                                        new Box()
                                            .modifier(celula(180, true))
                                            .children(resultado(insertion, 2))
                                    )
                            )
                    )
            );
    }
}
