
import java.util.List;

import fabiorodrigues.bricks.components.Button;
import fabiorodrigues.bricks.components.Column;
import fabiorodrigues.bricks.components.Row;
import fabiorodrigues.bricks.components.Text;
import fabiorodrigues.bricks.components.TextField;
import fabiorodrigues.bricks.core.BricksApplication;
import fabiorodrigues.bricks.core.BricksScene;
import fabiorodrigues.bricks.core.Component;
import fabiorodrigues.bricks.core.State;
import fabiorodrigues.bricks.style.Modifier;

public class ExercicioSete extends BricksScene {

    private final BricksApplication app;
    private final State<String> numero = state("");
    private final State<String> resultado = state("");

    private final List<Integer> alunos = List
            .of(
                    1023, 1045, 1051, 1078, 1102, 1120, 1156, 1191, 1204, 1250
            );

    ExercicioSete(BricksApplication app) {
        super(app);
        this.app = app;
    }

    @Override
    public Component render() {
        return new Column()
                .gap(12)
                .modifier(new Modifier().padding(15, 20, 15, 20))
                .children(
                        new Text("Exercicio 7"),
                        new Text(alunos.toString()),
                        new Row()
                                .gap(8)
                                .children(
                                        new TextField()
                                                .placeholder("Número de aluno")
                                                .bindTo(numero),
                                        new Button("Procurar").onClick(() -> {
                                            try {
                                                int valor = Integer.parseInt(numero.get().trim());
                                                int posicao = Pesquisar.binaria(alunos, valor).posicao();

                                                if (posicao != -1) {
                                                    resultado.set("Aluno encontrado na posição " + posicao + ".");
                                                } else {
                                                    resultado.set("Aluno não encontrado.");
                                                }
                                            } catch (NumberFormatException e) {
                                                resultado.set("Número de aluno inválido.");
                                            }
                                            rerender();
                                        })
                                ),
                        new Text(resultado.get())
                );
    }
}
