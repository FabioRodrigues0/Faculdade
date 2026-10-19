import fabiorodrigues.bricks.components.Box;
import fabiorodrigues.bricks.components.Button;
import fabiorodrigues.bricks.components.Column;
import fabiorodrigues.bricks.components.Row;
import fabiorodrigues.bricks.components.Text;
import fabiorodrigues.bricks.core.BricksApplication;
import fabiorodrigues.bricks.core.BricksScene;
import fabiorodrigues.bricks.core.Component;
import fabiorodrigues.bricks.style.Modifier;
import javafx.geometry.Pos;
import javafx.scene.paint.Color;

public class ExercicioSeis extends BricksScene {
    private final BricksApplication app;

    // Vetor ordenado com os inteiros de 1 a 1000
    private final int[] lista = new int[1000];

    ExercicioSeis(BricksApplication app) {
        super(app);
        this.app = app;
        for (int i = 0; i < lista.length; i++) {
            lista[i] = i + 1;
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
        Modifier celula = new Modifier()
            .width(200)
            .height(44)
            .alignment(Pos.CENTER)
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
                                new Row()
                                    .children(
                                        new Box()
                                            .modifier(celula)
                                            .children(new Text("1")),
                                        new Box()
                                            .modifier(celula)
                                            .children(new Button("Procurar")),
                                        new Box()
                                            .modifier(celula)
                                            .children(new Text("")),
                                        new Box()
                                            .modifier(celula)
                                            .children(new Text(""))
                                    ),
                                new Row()
                                    .children(
                                        new Box()
                                            .modifier(celula)
                                            .children(new Text("500")),
                                        new Box()
                                            .modifier(celula)
                                            .children(new Button("Procurar")),
                                        new Box()
                                            .modifier(celula)
                                            .children(new Text("")),
                                        new Box()
                                            .modifier(celula)
                                            .children(new Text(""))
                                    ),
                                new Row()
                                    .children(
                                        new Box()
                                            .modifier(celula)
                                            .children(new Text("1000")),
                                        new Box()
                                            .modifier(celula)
                                            .children(new Button("Procurar")),
                                        new Box()
                                            .modifier(celula)
                                            .children(new Text("")),
                                        new Box()
                                            .modifier(celula)
                                            .children(new Text(""))
                                    ),
                                new Row()
                                    .children(
                                        new Box()
                                            .modifier(celula)
                                            .children(new Text("1001")),
                                        new Box()
                                            .modifier(celula)
                                            .children(new Button("Procurar")),
                                        new Box()
                                            .modifier(celula)
                                            .children(new Text("")),
                                        new Box()
                                            .modifier(celula)
                                            .children(new Text(""))
                                    )
                            )
                    )
            );
    }
}
