
import fabiorodrigues.bricks.components.Box;
import fabiorodrigues.bricks.components.Button;
import fabiorodrigues.bricks.components.Column;
import fabiorodrigues.bricks.components.Row;
import fabiorodrigues.bricks.components.Text;
import fabiorodrigues.bricks.components.TextField;
import fabiorodrigues.bricks.core.BricksApplication;
import fabiorodrigues.bricks.core.BricksScene;
import fabiorodrigues.bricks.core.Component;
import fabiorodrigues.bricks.core.State;
import fabiorodrigues.bricks.core.StateList;
import fabiorodrigues.bricks.style.Modifier;
import java.util.ArrayList;
import javafx.geometry.Pos;
import javafx.scene.paint.Color;

public class ExercicioDois extends BricksScene {

    private final BricksApplication app;
    private final State<String> valor = state("");
    private final State<String> valor1Encontrado = state("");
    private final State<String> valor2Encontrado = state("");
    private final State<String> valor3Encontrado = state("");

    private final State<String> valor1Posicao = state("");
    private final State<String> valor2Posicao = state("");
    private final State<String> valor3Posicao = state("");

    private final State<String> valor1Comparacoes = state("");
    private final State<String> valor2Comparacoes = state("");
    private final State<String> valor3Comparacoes = state("");

    // Lista onde os valores da tabela vao ser procurados
    private final StateList<Integer> lista = stateList(new ArrayList<>());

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
                new Text("Exercicio 1"),
                new Row()
                    .gap(8)
                    .children(
                        new TextField()
                            .placeholder("Lista de números separados por ,")
                            .bindTo(valor),
                        new Button("Inserir").onClick(() -> {
                            lista.clear();
                            for (String parte : valor.get().split(",")) {
                                lista.add(Integer.parseInt(parte.trim()));
                            }
                        })
                    ),
                new Row()
                    .children(
                        new Column()
                            .modifier(new Modifier().border(Color.GRAY, 1, 0, 0, 1))
                            .children(
                                new Row()
                                    .children(
                                        new Box()
                                            .modifier(cabecalho)
                                            .children(new Text("Valor procurado").bold()),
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
                                new Row()
                                    .children(
                                        new Box()
                                            .modifier(celula)
                                            .children(new Text("14")),
                                        new Box()
                                            .modifier(celula)
                                            .children(new Button("Procurar").onClick(() -> {
                                                Pesquisar.Resultado resultado = Pesquisar
                                                    .sequencial(lista.get(), 14);

                                                if (resultado.posicao() != -1) {
                                                    valor1Encontrado.set("Sim");
                                                    valor1Posicao
                                                        .set(String.valueOf(resultado.posicao()));
                                                } else {
                                                    valor1Encontrado.set("Não");
                                                    valor1Posicao.set("Não Encontrado");
                                                }
                                                valor1Comparacoes
                                                    .set(String.valueOf(resultado.comparacoes()));
                                                rerender();
                                            })),
                                        new Box()
                                            .modifier(celula)
                                            .children(new Text(valor1Encontrado.get())),
                                        new Box()
                                            .modifier(celula)
                                            .children(new Text(valor1Posicao.get())),
                                        new Box()
                                            .modifier(celula)
                                            .children(new Text(valor1Comparacoes.get()))
                                    ),
                                new Row()
                                    .children(
                                        new Box()
                                            .modifier(celula)
                                            .children(new Text("31")),
                                        new Box()
                                            .modifier(celula)
                                            .children(new Button("Procurar").onClick(() -> {
                                                Pesquisar.Resultado resultado = Pesquisar
                                                    .sequencial(lista.get(), 31);

                                                if (resultado.posicao() != -1) {
                                                    valor2Encontrado.set("Sim");
                                                    valor2Posicao
                                                        .set(String.valueOf(resultado.posicao()));
                                                } else {
                                                    valor2Encontrado.set("Não");
                                                    valor2Posicao.set("Não Encontrado");
                                                }
                                                valor2Comparacoes
                                                    .set(String.valueOf(resultado.comparacoes()));
                                                rerender();
                                            })),
                                        new Box()
                                            .modifier(celula)
                                            .children(new Text(valor2Encontrado.get())),
                                        new Box()
                                            .modifier(celula)
                                            .children(new Text(valor2Posicao.get())),
                                        new Box()
                                            .modifier(celula)
                                            .children(new Text(valor2Comparacoes.get()))
                                    ),
                                new Row()
                                    .children(
                                        new Box()
                                            .modifier(celula)
                                            .children(new Text("20")),
                                        new Box()
                                            .modifier(celula)
                                            .children(new Button("Procurar").onClick(() -> {
                                                Pesquisar.Resultado resultado = Pesquisar
                                                    .sequencial(lista.get(), 20);

                                                if (resultado.posicao() != -1) {
                                                    valor3Encontrado.set("Sim");
                                                    valor3Posicao
                                                        .set(String.valueOf(resultado.posicao()));
                                                } else {
                                                    valor3Encontrado.set("Não");
                                                    valor3Posicao.set("Não Encontrado");
                                                }
                                                valor3Comparacoes
                                                    .set(String.valueOf(resultado.comparacoes()));
                                                rerender();
                                            })),
                                        new Box()
                                            .modifier(celula)
                                            .children(new Text(valor3Encontrado.get())),
                                        new Box()
                                            .modifier(celula)
                                            .children(new Text(valor3Posicao.get())),
                                        new Box()
                                            .modifier(celula)
                                            .children(new Text(valor3Comparacoes.get()))
                                    )
                            )
                    )
            );
    }
}
