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
import fabiorodrigues.bricks.core.StateList;
import fabiorodrigues.bricks.style.Modifier;
import java.util.ArrayList;
import java.util.List;
import javafx.geometry.Pos;
import javafx.scene.paint.Color;

public class ExercicioDois extends BricksScene {
    private final BricksApplication app;
    private final State<Integer> trocasList1 = state(0);
    private final State<Integer> comparacoesList1 = state(0);
    private final State<Integer> trocasList2 = state(0);
    private final State<Integer> comparacoesList2 = state(0);
    private final State<Integer> trocasList3 = state(0);
    private final State<Integer> comparacoesList3 = state(0);

    // listas originais (nunca mudam, cada ordenacao parte daqui)
    private final List<Integer> original1 = List.of(5, 2, 8, 1, 4);
    private final List<Integer> original2 = List.of(1, 2, 3, 4, 5);
    private final List<Integer> original3 = List.of(5, 4, 3, 2, 1);

    // resultado da ordenacao (vazias ate carregar no botao)
    private final StateList<Integer> list1 = stateList(new ArrayList<>());
    private final StateList<Integer> list2 = stateList(new ArrayList<>());
    private final StateList<Integer> list3 = stateList(new ArrayList<>());

    ExercicioDois(BricksApplication _app) {
        super(_app);
        this.app = _app;
    }

    private void bubbleSort(
        List<Integer> _original,
        StateList<Integer> _lista,
        State<Integer> _comparacoes,
        State<Integer> _trocas
    ) {
        Ordenacao.Resultado resultado = Ordenacao.bubbleSort(_original);
        _lista.clear();
        _lista.addAll(resultado.lista());
        _comparacoes.set(resultado.comparacoes());
        _trocas.set(resultado.trocas());
        // state() nao redesenha o ecra sozinho (so o stateList o faz), por isso
        // uma lista ja ordenada (sem set) nao mostrava os contadores novos
        rerender();
    }

    private String mostrar(StateList<Integer> lista) {
        return lista.isEmpty() ? "-" : lista.get().toString();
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
                new Text("Exercicio 2").fontSize(16).modifier(new Modifier().margin(0, 0, 10, 0)),
                new Card()
                    .padding(16)
                    .children(
                        new Column()
                            .children(
                                new Row()
                                    .modifier(cabecalho)
                                    .children(
                                        new Box()
                                            .modifier(celula(140, false))
                                            .children(new Text("Lista").bold()),
                                        new Box()
                                            .modifier(celula(150, false))
                                            .children(new Text("").bold()),
                                        new Box()
                                            .modifier(celula(140, false))
                                            .children(new Text("Ordenada").bold()),
                                        new Box()
                                            .modifier(celula(120, false))
                                            .children(new Text("Comparações").bold()),
                                        new Box()
                                            .modifier(celula(80, true))
                                            .children(new Text("Trocas").bold())
                                    ),
                                new Row()
                                    .children(
                                        new Box()
                                            .modifier(celula(140, false))
                                            .children(new Text(original1.toString()).fontSize(16)),
                                        new Box()
                                            .modifier(celula(150, false))
                                            .children(new Button("ordenar").onClick(() -> {
                                                bubbleSort(
                                                    original1, list1, comparacoesList1, trocasList1
                                                );
                                            })),
                                        new Box()
                                            .modifier(celula(140, false))
                                            .children(new Text(mostrar(list1)).fontSize(16)),
                                        new Box()
                                            .modifier(celula(120, false))
                                            .children(
                                                new Text(String.valueOf(comparacoesList1.get()))
                                            ),
                                        new Box()
                                            .modifier(celula(80, true))
                                            .children(new Text(String.valueOf(trocasList1.get())))

                                    ),
                                new Row()
                                    .children(
                                        new Box()
                                            .modifier(celula(140, false))
                                            .children(new Text(original2.toString()).fontSize(16)),
                                        new Box()
                                            .modifier(celula(150, false))
                                            .children(new Button("ordenar").onClick(() -> {
                                                bubbleSort(
                                                    original2, list2, comparacoesList2, trocasList2
                                                );
                                            })),
                                        new Box()
                                            .modifier(celula(140, false))
                                            .children(new Text(mostrar(list2)).fontSize(16)),
                                        new Box()
                                            .modifier(celula(120, false))
                                            .children(
                                                new Text(String.valueOf(comparacoesList2.get()))
                                            ),
                                        new Box()
                                            .modifier(celula(80, true))
                                            .children(new Text(String.valueOf(trocasList2.get())))

                                    ),
                                new Row()
                                    .children(
                                        new Box()
                                            .modifier(celula(140, false))
                                            .children(new Text(original3.toString()).fontSize(16)),
                                        new Box()
                                            .modifier(celula(150, false))
                                            .children(new Button("ordenar").onClick(() -> {
                                                bubbleSort(
                                                    original3, list3, comparacoesList3, trocasList3
                                                );
                                            })),
                                        new Box()
                                            .modifier(celula(140, false))
                                            .children(new Text(mostrar(list3)).fontSize(16)),
                                        new Box()
                                            .modifier(celula(120, false))
                                            .children(
                                                new Text(String.valueOf(comparacoesList3.get()))
                                            ),
                                        new Box()
                                            .modifier(celula(80, true))
                                            .children(new Text(String.valueOf(trocasList3.get())))

                                    )
                            )
                    )

            );
    }
}
