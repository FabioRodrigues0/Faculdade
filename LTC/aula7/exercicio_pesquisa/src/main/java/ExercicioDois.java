import fabiorodrigues.bricks.components.Box;
import fabiorodrigues.bricks.components.Button;
import fabiorodrigues.bricks.components.Column;
import fabiorodrigues.bricks.components.Row;
import fabiorodrigues.bricks.components.Text;
import fabiorodrigues.bricks.core.BricksApplication;
import fabiorodrigues.bricks.core.BricksScene;
import fabiorodrigues.bricks.core.Component;
import fabiorodrigues.bricks.style.Modifier;
import java.util.List;
import javafx.geometry.Pos;
import javafx.scene.paint.Color;

public class ExercicioDois extends BricksScene {
    private final BricksApplication app;

    // Vetor onde os valores da tabela vao ser procurados
    private final List<Integer> lista = List.of(18, 7, 25, 3, 14, 9, 31, 12);

    ExercicioDois(BricksApplication app) {
        super(app);
        this.app = app;
    }

    @Override
    public Component render() {
        Modifier cabecalho = new Modifier()
            .width(180)
            .height(44)
            .alignment(Pos.CENTER)
            .background(Color.web("#DCE6F1"))
            .border(Color.GRAY, 0, 1, 1, 0);
        Modifier celula = new Modifier()
            .width(180)
            .height(44)
            .alignment(Pos.CENTER)
            .border(Color.GRAY, 0, 1, 1, 0);

        return new Column()
            .gap(12)
            .modifier(new Modifier().padding(15, 20, 15, 20))
            .children(
                new Text("Exercicio 2"),
                new Text(lista.toString()),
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
                                            .children(new Text("Encontrado?").bold()),
                                        new Box()
                                            .modifier(cabecalho)
                                            .children(new Text("Posição").bold()),
                                        new Box()
                                            .modifier(cabecalho)
                                            .children(new Text("Comparações").bold())
                                    ),
                                new Row()
                                    .children(
                                        new Box()
                                            .modifier(celula)
                                            .children(new Text("14")),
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
                                            .children(new Text("31")),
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
                                            .children(new Text("20")),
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
