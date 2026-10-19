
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

public class ExercicioQuatro extends BricksScene {

    private final BricksApplication app;

    private final List<Integer> lista = List.of(3, 7, 9, 12, 14, 18, 25, 31);

    private final int[] valores = {3, 14, 31, 20};
    private final List<State<String>> encontrado = List
            .of(state(""), state(""), state(""), state(""));
    private final List<State<String>> posicao = List
            .of(state(""), state(""), state(""), state(""));
    private final List<State<String>> comparacoes = List
            .of(state(""), state(""), state(""), state(""));

    private final Modifier celula = new Modifier()
            .width(180)
            .height(44)
            .alignment(Pos.CENTER)
            .border(Color.GRAY, 0, 1, 1, 0);

    ExercicioQuatro(BricksApplication app) {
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

        return new Column()
                .gap(12)
                .modifier(new Modifier().padding(15, 20, 15, 20))
                .children(
                        new Text("Exercicio 4"),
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
                                                                        new Box().modifier(cabecalho).children(new Text("")),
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
                                    Pesquisar.Resultado resultado = Pesquisar.binaria(lista, valores[i]);

                                    if (resultado.posicao() != -1) {
                                        encontrado.get(i).set("Sim");
                                        posicao.get(i).set(String.valueOf(resultado.posicao()));
                                    } else {
                                        encontrado.get(i).set("Não");
                                        posicao.get(i).set("Não Encontrado");
                                    }
                                    comparacoes.get(i).set(String.valueOf(resultado.comparacoes()));
                                    rerender();
                                })),
                        new Box()
                                .modifier(celula)
                                .children(new Text(encontrado.get(i).get())),
                        new Box()
                                .modifier(celula)
                                .children(new Text(posicao.get(i).get())),
                        new Box()
                                .modifier(celula)
                                .children(new Text(comparacoes.get(i).get()))
                );
    }
}
