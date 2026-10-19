package com.mycompany.app;

import fabiorodrigues.bricks.components.Button;
import fabiorodrigues.bricks.components.Row;
import fabiorodrigues.bricks.core.Component;
import fabiorodrigues.bricks.core.State;

import java.util.List;

/**
 * Cena da calculadora científica.
 * <p>
 * Estende {@link SceneCalc} acrescentando uma linha extra de botões com as
 * operações científicas: raiz quadrada (√x), potenciação (x^y) e fatorial (n!).
 * Sobrepõe também o método {@link #calculate()} para tratar o operador de
 * potenciação ({@code ^}).
 * </p>
 */
public class SceneCalcCientifica extends SceneCalc {

    /** Instância de calculadora científica usada para os cálculos avançados. */
    private final CalculadoraCientifica calc = new CalculadoraCientifica();

    /**
     * Constrói uma {@code SceneCalcCientifica} com os estados partilhados da calculadora.
     *
     * @param display     estado do valor atual no ecrã
     * @param prevDisplay estado do operando anterior
     * @param operator    estado do operador selecionado
     */
    public SceneCalcCientifica(State<String> display, State<String> prevDisplay, State<String> operator) {
        super(display, prevDisplay, operator);
    }

    /**
     * Executa o cálculo, adicionando suporte ao operador de potenciação ({@code ^}).
     * <p>
     * Quando o operador armazenado é {@code ^}, calcula {@code prevDisplay ^ display}
     * recorrendo a {@link CalculadoraCientifica#potencia(int, int)}.
     * Para os restantes operadores delega em {@link SceneCalc#calculate()}.
     * </p>
     *
     * @return resultado numérico da operação
     */
    @Override
    protected double calculate() {
        if (operator.get().equals("^")) {
            return calc.potencia(
                Integer.parseInt(prevDisplay.get()),
                Integer.parseInt(display.get())
            );
        }
        return super.calculate();
    }

    /**
     * Devolve a linha de botões científicos a inserir na cena.
     * <p>
     * A linha contém:
     * <ul>
     *   <li><b>√x</b> — calcula a raiz quadrada do valor no ecrã;</li>
     *   <li><b>x^y</b> — guarda o operando atual e define o operador {@code ^};</li>
     *   <li><b>n!</b> — calcula o fatorial do valor no ecrã.</li>
     * </ul>
     * </p>
     *
     * @return lista com a linha de componentes científicos
     */
    @Override
    protected List<Component> extraRows() {
        return List.of(
            new Row()
                .gap(2)
                .modifier(maxWidth)
                .children(
                    new Button("√x")
                        .modifier(maxWidth)
                        .onClick(() -> {
                            if (!display.get().isEmpty()) {
                                int n = (int) Double.parseDouble(display.get());
                                display.set(String.valueOf(calc.raiz_quadrada(n)));
                            }
                        }),
                    new Button("x^y")
                        .modifier(maxWidth)
                        .onClick(() -> {
                            prevDisplay.set(display.get());
                            display.set("");
                            if (!operator.get().isEmpty()) {
                                calculate();
                            }
                            operator.set("^");
                        }),
                    new Button("n!")
                        .modifier(maxWidth)
                        .onClick(() -> {
                            if (!display.get().isEmpty()) {
                                int n = (int) Double.parseDouble(display.get());
                                display.set(String.valueOf(calc.factorial(n)));
                            }
                        })
                )
        );
    }
}
