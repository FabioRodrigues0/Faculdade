import fabiorodrigues.bricks.components.Box;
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

public class ExercicioTres extends BricksScene {
    private final BricksApplication app;

    // Vetor ordenado onde se procura o valor 25
    private final List<Integer> lista = List.of(3, 7, 9, 12, 14, 18, 25, 31);

    ExercicioTres(BricksApplication app) {
        super(app);
        this.app = app;
    }

    @Override
    public Component render() {
        Modifier cabecalho = new Modifier()
            .width(110)
            .height(44)
            .alignment(Pos.CENTER)
            .background(Color.web("#DCE6F1"))
            .border(Color.GRAY, 0, 1, 1, 0);
        Modifier celula = new Modifier()
            .width(110)
            .height(44)
            .alignment(Pos.CENTER)
            .border(Color.GRAY, 0, 1, 1, 0);
        Modifier cabecalhoDecisao = new Modifier()
            .width(220)
            .height(44)
            .alignment(Pos.CENTER)
            .background(Color.web("#DCE6F1"))
            .border(Color.GRAY, 0, 1, 1, 0);
        Modifier celulaDecisao = new Modifier()
            .width(220)
            .height(44)
            .alignment(Pos.CENTER)
            .border(Color.GRAY, 0, 1, 1, 0);

        return new Column()
            .gap(12)
            .modifier(new Modifier().padding(15, 20, 15, 20))
            .children(
                new Text("Exercicio 3"),
                new Text(lista.toString() + " - procurar 25"),
                new Row()
                    .children(
                        new Column()
                            .modifier(new Modifier().border(Color.GRAY, 1, 0, 0, 1))
                            .children(
                                new Row()
                                    .children(
                                        new Box()
                                            .modifier(cabecalho)
                                            .children(new Text("Passo").bold()),
                                        new Box()
                                            .modifier(cabecalho)
                                            .children(new Text("Início").bold()),
                                        new Box()
                                            .modifier(cabecalho)
                                            .children(new Text("Fim").bold()),
                                        new Box()
                                            .modifier(cabecalho)
                                            .children(new Text("Meio").bold()),
                                        new Box()
                                            .modifier(cabecalho)
                                            .children(new Text("Valor no meio").bold()),
                                        new Box()
                                            .modifier(cabecalhoDecisao)
                                            .children(new Text("Decisão").bold())
                                    ),
                                new Row()
                                    .children(
                                        new Box()
                                            .modifier(celula)
                                            .children(new Text("1")),
                                        new Box()
                                            .modifier(celula)
                                            .children(new Text("")),
                                        new Box()
                                            .modifier(celula)
                                            .children(new Text("")),
                                        new Box()
                                            .modifier(celula)
                                            .children(new Text("")),
                                        new Box()
                                            .modifier(celula)
                                            .children(new Text("")),
                                        new Box()
                                            .modifier(celulaDecisao)
                                            .children(new Text(""))
                                    ),
                                new Row()
                                    .children(
                                        new Box()
                                            .modifier(celula)
                                            .children(new Text("2")),
                                        new Box()
                                            .modifier(celula)
                                            .children(new Text("")),
                                        new Box()
                                            .modifier(celula)
                                            .children(new Text("")),
                                        new Box()
                                            .modifier(celula)
                                            .children(new Text("")),
                                        new Box()
                                            .modifier(celula)
                                            .children(new Text("")),
                                        new Box()
                                            .modifier(celulaDecisao)
                                            .children(new Text(""))
                                    ),
                                new Row()
                                    .children(
                                        new Box()
                                            .modifier(celula)
                                            .children(new Text("3")),
                                        new Box()
                                            .modifier(celula)
                                            .children(new Text("")),
                                        new Box()
                                            .modifier(celula)
                                            .children(new Text("")),
                                        new Box()
                                            .modifier(celula)
                                            .children(new Text("")),
                                        new Box()
                                            .modifier(celula)
                                            .children(new Text("")),
                                        new Box()
                                            .modifier(celulaDecisao)
                                            .children(new Text(""))
                                    ),
                                new Row()
                                    .children(
                                        new Box()
                                            .modifier(celula)
                                            .children(new Text("4")),
                                        new Box()
                                            .modifier(celula)
                                            .children(new Text("")),
                                        new Box()
                                            .modifier(celula)
                                            .children(new Text("")),
                                        new Box()
                                            .modifier(celula)
                                            .children(new Text("")),
                                        new Box()
                                            .modifier(celula)
                                            .children(new Text("")),
                                        new Box()
                                            .modifier(celulaDecisao)
                                            .children(new Text(""))
                                    )
                            )
                    )
            );
    }
}
