package com.mycompany.app;

import fabiorodrigues.bricks.components.Button;
import fabiorodrigues.bricks.components.Column;
import fabiorodrigues.bricks.components.Row;
import fabiorodrigues.bricks.components.Spacer;
import fabiorodrigues.bricks.components.Text;
import fabiorodrigues.bricks.core.BricksApplication;
import fabiorodrigues.bricks.core.Component;
import fabiorodrigues.bricks.core.State;
import fabiorodrigues.bricks.style.BricksTheme;
import fabiorodrigues.bricks.style.Modifier;

/**
 * Classe principal da aplicação de calculadoras.
 * <p>
 * Estende {@link BricksApplication} e define a interface gráfica raiz.
 * Permite alternar entre a calculadora básica ({@link SceneCalc}) e a
 * calculadora científica ({@link SceneCalcCientifica}) através de um botão
 * presente na barra de título.
 * </p>
 */
public class App extends BricksApplication {

    /** Valor atualmente visível no ecrã da calculadora. */
    private final State<String> display = state("");

    /** Valor do operando anterior, guardado antes de selecionar um operador. */
    private final State<String> prevDisplay = state("");

    /** Operador aritmético selecionado pelo utilizador ({@code +}, {@code -}, etc.). */
    private final State<String> operator = state("");

    /** Cena da calculadora básica. */
    private final SceneCalc sceneCalc = new SceneCalc(display, prevDisplay, operator);

    /** Cena da calculadora científica. */
    private final SceneCalcCientifica sceneCalcCientifica = new SceneCalcCientifica(
        display,
        prevDisplay,
        operator
    );

    /** Indica se a calculadora científica está ativa ({@code true}) ou a básica ({@code false}). */
    private final State<Boolean> mostrarCientifica = state(false);

    /** Componente de cena atualmente apresentado ao utilizador. */
    private final State<Component> scenes = state(sceneCalc.scene());

    // Inicializador de instância: configura o título, tema e dimensões da janela.
    {
        setTitle("Projeto 6");
        setTheme(BricksTheme.dark());
        setSize(390, 330);
    }

    /**
     * Constrói e devolve a árvore de componentes raiz da interface gráfica.
     * <p>
     * Apresenta um cabeçalho com o título "Calculadora" e um botão que alterna
     * entre a vista normal e científica, ajustando também o tamanho da janela.
     * Abaixo do cabeçalho é renderizada a cena de calculadora ativa.
     * </p>
     *
     * @return componente raiz da aplicação
     */
    @Override
    public Component root() {
        return new Column()
            .padding(20)
            .gap(12)
            .modifier(new Modifier().fillMaxWidth())
            .children(
                new Row().children(
                    new Text("Calculadora").fontSize(22.0),
                    new Spacer(),
                    mostrarCientifica.get()
                        ? new Button("Normal").onClick(() -> {
                              scenes.set(sceneCalc.scene());
                              mostrarCientifica.set(false);
                              getStage().setWidth(390);
                              getStage().setHeight(340);
                          })
                        : new Button("Cientifica").onClick(() -> {
                              scenes.set(sceneCalcCientifica.scene());
                              mostrarCientifica.set(true);
                              getStage().setWidth(600);
                              getStage().setHeight(400);
                          })
                ),
                scenes.get()
            );
    }

    /**
     * Ponto de entrada da aplicação.
     *
     * @param args argumentos da linha de comandos (não utilizados)
     */
    public static void main(String[] args) {
        launch(args);
    }
}
