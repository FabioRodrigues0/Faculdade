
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

public class ExercicioOito extends BricksScene {

    private final BricksApplication app;

    private final int[] tamanhos = {10, 100, 1_000, 10_000, 100_000};
    private final List<State<String>> sequencial = List
            .of(state(""), state(""), state(""), state(""), state(""));
    private final List<State<String>> binaria = List
            .of(state(""), state(""), state(""), state(""), state(""));

    private final Modifier celula = new Modifier()
            .width(180)
            .height(44)
            .alignment(Pos.CENTER)
            .border(Color.GRAY, 0, 1, 1, 0);

    ExercicioOito(BricksApplication app) {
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
                        new Text("Exercicio 8"),
                        new Text("Procurar um valor que não existe em cada vetor"),
                        new Row()
                                .children(
                                        new Column()
                                                .modifier(new Modifier().border(Color.GRAY, 1, 0, 0, 1))
                                                .children(
                                                        new Row()
                                                                .children(
                                                                        new Box()
                                                                                .modifier(cabecalho)
                                                                                .children(new Text("Número de elementos").bold()),
                                                                        new Box()
                                                                                .modifier(cabecalho)
                                                                                .children(new Text("").bold()),
                                                                        new Box()
                                                                                .modifier(cabecalho)
                                                                                .children(new Text("Pesquisa Sequencial").bold()),
                                                                        new Box()
                                                                                .modifier(cabecalho)
                                                                                .children(new Text("Pesquisa Binária").bold())
                                                                ),
                                                        linha(0),
                                                        linha(1),
                                                        linha(2),
                                                        linha(3),
                                                        linha(4)
                                                )
                                )
                );
    }

    // Linha da tabela: cria o vetor 1..n e procura n + 1, que nao existe
    private Component linha(int i) {
        int n = tamanhos[i];
        return new Row()
                .children(
                        new Box()
                                .modifier(celula)
                                .children(new Text(String.format("%,d", n).replace(',', ' '))),
                        new Box()
                                .modifier(celula)
                                .children(new Button("Procurar").onClick(() -> {
                                    List<Integer> lista = new ArrayList<>();
                                    for (int k = 1; k <= n; k++) {
                                        lista.add(k);
                                    }
                                    sequencial
                                            .get(i)
                                            .set(String.valueOf(Pesquisar.sequencial(lista, n + 1).comparacoes()));
                                    binaria
                                            .get(i)
                                            .set(String.valueOf(Pesquisar.binaria(lista, n + 1).comparacoes()));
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
