import fabiorodrigues.bricks.components.Box;
import fabiorodrigues.bricks.components.Button;
import fabiorodrigues.bricks.components.Card;
import fabiorodrigues.bricks.components.Column;
import fabiorodrigues.bricks.components.Row;
import fabiorodrigues.bricks.components.Text;
import fabiorodrigues.bricks.core.BricksApplication;
import fabiorodrigues.bricks.core.BricksScene;
import fabiorodrigues.bricks.core.Component;
import fabiorodrigues.bricks.core.StateList;
import fabiorodrigues.bricks.style.Modifier;
import java.util.ArrayList;
import java.util.List;
import javafx.geometry.Pos;
import javafx.scene.paint.Color;

public class ExercicioOito extends BricksScene {
    private final BricksApplication app;

    private final List<Integer> classificacoes = List.of(14, 8, 17, 11, 15, 9, 13, 18, 10, 16);

    private final StateList<Integer> ordenadas = stateList(new ArrayList<>());

    ExercicioOito(BricksApplication _app) {
        super(_app);
        this.app = _app;
    }

    private void insertionSort() {
        Ordenacao.Resultado resultado = Ordenacao.insertionSort(classificacoes);
        ordenadas.clear();
        ordenadas.addAll(resultado.lista());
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
                new Text("Exercicio 8").fontSize(16).modifier(new Modifier().margin(0, 0, 10, 0)),
                new Card()
                    .padding(16)
                    .children(
                        new Column()
                            .children(
                                new Row()
                                    .modifier(cabecalho)
                                    .children(
                                        new Box()
                                            .modifier(celula(250, false))
                                            .children(new Text("Antes").bold()),
                                        new Box()
                                            .modifier(celula(100, false))
                                            .children(new Text("").bold()),
                                        new Box()
                                            .modifier(celula(250, true))
                                            .children(new Text("Depois").bold())
                                    ),
                                new Row()
                                    .children(
                                        new Box()
                                            .modifier(celula(250, false))
                                            .children(
                                                new Text(classificacoes.toString()).fontSize(14)
                                            ),
                                        new Box()
                                            .modifier(celula(100, false))
                                            .children(new Button("ordenar").onClick(() -> {
                                                insertionSort();
                                            })),
                                        new Box()
                                            .modifier(celula(250, true))
                                            .children(new Text(mostrar(ordenadas)).fontSize(14))
                                    )
                            )
                    )
            );
    }
}
