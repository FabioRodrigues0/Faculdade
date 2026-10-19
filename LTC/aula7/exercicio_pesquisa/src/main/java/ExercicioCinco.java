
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

public class ExercicioCinco extends BricksScene {

    private final BricksApplication app;

    private final List<Integer> lista = List.of(18, 7, 25, 3, 14, 9, 31, 12);

    private final List<Integer> listaOrdenada = List.of(3, 7, 9, 12, 14, 18, 25, 31);

    private final int[] valores = {14, 31, 20};
    private final List<State<String>> desordenado = List.of(state(""), state(""), state(""));
    private final List<State<String>> corrigido = List.of(state(""), state(""), state(""));

    private final Modifier celula = new Modifier()
            .width(180)
            .height(44)
            .alignment(Pos.CENTER)
            .border(Color.GRAY, 0, 1, 1, 0);

    ExercicioCinco(BricksApplication app) {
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
                        new Text("Exercicio 5"),
                        new Text("Desordenado: " + lista),
                        new Text("Ordenado: " + listaOrdenada),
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
                                                                                .children(new Text("Binária (desordenado)").bold()),
                                                                        new Box()
                                                                                .modifier(cabecalho)
                                                                                .children(new Text("Binária (corrigido)").bold())
                                                                ),
                                                        linha(0),
                                                        linha(1),
                                                        linha(2)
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
                                    desordenado.get(i).set(descrever(Pesquisar.binaria(lista, valores[i])));
                                    corrigido
                                            .get(i)
                                            .set(descrever(Pesquisar.binaria(listaOrdenada, valores[i])));
                                    rerender();
                                })),
                        new Box()
                                .modifier(celula)
                                .children(new Text(desordenado.get(i).get())),
                        new Box()
                                .modifier(celula)
                                .children(new Text(corrigido.get(i).get()))
                );
    }

    private String descrever(Pesquisar.Resultado resultado) {
        if (resultado.posicao() == -1) {
            return "Não Encontrado";
        }
        return "Posição " + resultado.posicao();
    }
}
