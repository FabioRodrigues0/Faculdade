
import java.util.ArrayList;
import java.util.List;

import fabiorodrigues.bricks.components.Box;
import fabiorodrigues.bricks.components.Button;
import fabiorodrigues.bricks.components.Column;
import fabiorodrigues.bricks.components.Row;
import fabiorodrigues.bricks.components.Text;
import fabiorodrigues.bricks.core.BricksApplication;
import fabiorodrigues.bricks.core.BricksScene;
import fabiorodrigues.bricks.core.Component;
import fabiorodrigues.bricks.core.State;
import fabiorodrigues.bricks.style.Modifier;
import javafx.geometry.Pos;
import javafx.scene.paint.Color;

public class ExercicioSeis extends BricksScene {

    private final BricksApplication app;

    private final List<Integer> lista = new ArrayList<>();

    private final int[] valores = {1, 500, 1000, 1001};
    private final List<State<String>> sequencial = List
            .of(state(""), state(""), state(""), state(""));
    private final List<State<String>> binaria = List
            .of(state(""), state(""), state(""), state(""));

    private final Modifier celula = new Modifier()
            .width(200)
            .height(44)
            .alignment(Pos.CENTER)
            .border(Color.GRAY, 0, 1, 1, 0);

    ExercicioSeis(BricksApplication app) {
        super(app);
        this.app = app;
        for (int i = 1; i <= 1000; i++) {
            lista.add(i);
        }
    }

    @Override
    public Component render() {
        Modifier cabecalho = new Modifier()
                .width(200)
                .height(44)
                .alignment(Pos.CENTER)
                .background(Color.web("#DCE6F1"))
                .border(Color.GRAY, 0, 1, 1, 0);

        return new Column()
                .gap(12)
                .modifier(new Modifier().padding(15, 20, 15, 20))
                .children(
                        new Text("Exercicio 6"),
                        new Text("Vetor ordenado de 1 a 1000"),
                        new Row()
                                .children(
                                        new Column()
                                                .modifier(new Modifier().border(Color.GRAY, 1, 0, 0, 1))
                                                .children(
                                                        new Row()
                                                                .children(
                                                                        new Box()
                                                                                .modifier(cabecalho)
                                                                                .children(new Text("Valor").bold()),
                                                                        new Box()
                                                                                .modifier(cabecalho)
                                                                                .children(new Text("").bold()),
                                                                        new Box()
                                                                                .modifier(cabecalho)
                                                                                .children(new Text("Comparações - Sequencial").bold()),
                                                                        new Box()
                                                                                .modifier(cabecalho)
                                                                                .children(new Text("Comparações - Binária").bold())
                                                                ),
                                                        linha(0),
                                                        linha(1),
                                                        linha(2),
                                                        linha(3)
                                                )
                                )
                );
    }

    private Component linha(int i) {
        return new Row()
                .children(
                        new Box()
                                .modifier(celula)
                                .children(new Text(String.valueOf(valores[i]))),
                        new Box()
                                .modifier(celula)
                                .children(new Button("Procurar").onClick(() -> {
                                    sequencial
                                            .get(i)
                                            .set(
                                                    String
                                                            .valueOf(
                                                                    Pesquisar.sequencial(lista, valores[i]).comparacoes()
                                                            )
                                            );
                                    binaria
                                            .get(i)
                                            .set(
                                                    String
                                                            .valueOf(Pesquisar.binaria(lista, valores[i]).comparacoes())
                                            );
                                    rerender();
                                })),
                        new Box()
                                .modifier(celula)
                                .children(new Text(sequencial.get(i).get())),
                        new Box()
                                .modifier(celula)
                                .children(new Text(binaria.get(i).get()))
                );
    }
}
