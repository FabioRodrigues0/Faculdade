package com.mycompany.app;

import fabiorodrigues.bricks.components.Button;
import fabiorodrigues.bricks.components.Column;
import fabiorodrigues.bricks.components.Row;
import fabiorodrigues.bricks.components.TextField;
import fabiorodrigues.bricks.core.Component;
import fabiorodrigues.bricks.core.State;
import fabiorodrigues.bricks.style.Modifier;
import java.util.ArrayList;
import java.util.List;

/**
 * Cena da calculadora básica.
 * <p>
 * Constrói a interface gráfica com um campo de texto para o ecrã e botões
 * numéricos e operadores aritméticos. Pode ser estendida por subclasses que
 * adicionem linhas de botões extra através de {@link #extraRows()}.
 * </p>
 */
public class SceneCalc {

    /** Valor atualmente apresentado no ecrã (operando em curso). */
    protected final State<String> display;

    /** Operando anterior, guardado quando um operador é selecionado. */
    protected final State<String> prevDisplay;

    /** Operador aritmético selecionado ({@code +}, {@code -}, {@code *}, {@code /}, {@code //}, {@code %}). */
    protected final State<String> operator;

    /** Modificador reutilizável que faz um componente ocupar toda a largura disponível. */
    Modifier maxWidth = new Modifier().fillMaxWidth();

    /**
     * Constrói uma {@code SceneCalc} com os estados partilhados da calculadora.
     *
     * @param display     estado do valor atual no ecrã
     * @param prevDisplay estado do operando anterior
     * @param operator    estado do operador selecionado
     */
    public SceneCalc(State<String> display, State<String> prevDisplay, State<String> operator) {
        this.display = display;
        this.prevDisplay = prevDisplay;
        this.operator = operator;
    }

    /**
     * Devolve linhas de botões adicionais a inserir na cena, antes dos botões numéricos.
     * <p>
     * Por omissão devolve uma lista vazia. Subclasses podem sobrepor este método
     * para acrescentar funcionalidades extra (ex.: botões científicos).
     * </p>
     *
     * @return lista de componentes de linha extra; nunca {@code null}
     */
    protected List<Component> extraRows() {
        return List.of();
    }

    /**
     * Executa o cálculo com base nos valores de {@link #prevDisplay}, {@link #display}
     * e {@link #operator}.
     * <p>
     * Delega na instância de {@link Calculadora} a operação correspondente ao
     * operador armazenado em estado.
     * </p>
     *
     * @return resultado numérico da operação, ou {@code 0} se o operador não for reconhecido
     */
    protected double calculate() {
        Calculadora calc = new Calculadora();
        return switch (operator.get()) {
            case "+" -> calc.soma(
                Integer.parseInt(prevDisplay.get()),
                Integer.parseInt(display.get())
            );
            case "-" -> calc.subtracao(
                Integer.parseInt(prevDisplay.get()),
                Integer.parseInt(display.get())
            );
            case "*" -> calc.multiplicacao(
                Integer.parseInt(prevDisplay.get()),
                Integer.parseInt(display.get())
            );
            case "/" -> calc.dividir(
                Integer.parseInt(prevDisplay.get()),
                Integer.parseInt(display.get())
            );
            case "//" -> calc.dividir_inteiro(
                Integer.parseInt(prevDisplay.get()),
                Integer.parseInt(display.get())
            );
            case "%" -> calc.resto_divisao_inteiro(
                Integer.parseInt(prevDisplay.get()),
                Integer.parseInt(display.get())
            );
            default -> 0;
        };
    }

    /**
     * Constrói e devolve o componente completo da cena da calculadora básica.
     * <p>
     * A cena inclui, por ordem:
     * <ol>
     *   <li>Campo de texto ligado ao estado {@link #display};</li>
     *   <li>Linhas extras fornecidas por {@link #extraRows()};</li>
     *   <li>Linha com botões de resto de divisão, divisão inteira e limpar (AC);</li>
     *   <li>Linhas com dígitos 1–9 intercalados com operadores +, -, *;</li>
     *   <li>Linha com 0, ponto decimal, igual e divisão.</li>
     * </ol>
     * </p>
     *
     * @return componente raiz da cena da calculadora básica
     */
    public Component scene() {
        List<Component> children = new ArrayList<>();
        children.add(new TextField().bindTo(display).modifier(maxWidth));
        children.addAll(extraRows());
        children.add(
            new Row()
                .gap(2)
                .modifier(maxWidth)
                .children(
                    new Button("Resto divisão")
                        .modifier(maxWidth)
                        .onClick(() -> {
                            prevDisplay.set(display.get());
                            display.set("");
                            if (!operator.get().isEmpty()) {
                                calculate();
                            }
                            operator.set("%");
                        }),
                    new Button("Divisão inteira")
                        .modifier(maxWidth)
                        .onClick(() -> {
                            prevDisplay.set(display.get());
                            display.set("");
                            if (!operator.get().isEmpty()) {
                                calculate();
                            }
                            operator.set("//");
                        }),
                    new Button("AC")
                        .modifier(maxWidth)
                        .onClick(() -> {
                            display.set("");
                            prevDisplay.set("");
                            operator.set("");
                        })
                )
        );
        children.add(
            new Row()
                .padding(0)
                .gap(2)
                .modifier(maxWidth)
                .children(
                    new Button("1")
                        .modifier(maxWidth)
                        .onClick(() -> {
                            display.set(display.get() + "1");
                        }),
                    new Button("2")
                        .modifier(maxWidth)
                        .onClick(() -> {
                            display.set(display.get() + "2");
                        }),
                    new Button("3")
                        .modifier(maxWidth)
                        .onClick(() -> {
                            display.set(display.get() + "3");
                        }),
                    new Button("+")
                        .modifier(maxWidth)
                        .onClick(() -> {
                            prevDisplay.set(display.get());
                            display.set("");
                            if (!operator.get().isEmpty()) {
                                calculate();
                            }
                            operator.set("+");
                        })
                )
        );
        children.add(
            new Row()
                .gap(2)
                .modifier(maxWidth)
                .children(
                    new Button("4")
                        .modifier(maxWidth)
                        .onClick(() -> {
                            display.set(display.get() + "4");
                        }),
                    new Button("5")
                        .modifier(maxWidth)
                        .onClick(() -> {
                            display.set(display.get() + "5");
                        }),
                    new Button("6")
                        .modifier(maxWidth)
                        .onClick(() -> {
                            display.set(display.get() + "6");
                        }),
                    new Button("-")
                        .modifier(maxWidth)
                        .onClick(() -> {
                            prevDisplay.set(display.get());
                            display.set("");
                            if (!operator.get().isEmpty()) {
                                calculate();
                            }
                            operator.set("-");
                        })
                )
        );
        children.add(
            new Row()
                .gap(2)
                .modifier(maxWidth)
                .children(
                    new Button("7")
                        .modifier(maxWidth)
                        .onClick(() -> {
                            display.set(display.get() + "7");
                        }),
                    new Button("8")
                        .modifier(maxWidth)
                        .onClick(() -> {
                            display.set(display.get() + "8");
                        }),
                    new Button("9")
                        .modifier(maxWidth)
                        .onClick(() -> {
                            display.set(display.get() + "9");
                        }),
                    new Button("*")
                        .modifier(maxWidth)
                        .onClick(() -> {
                            prevDisplay.set(display.get());
                            display.set("");
                            if (!operator.get().isEmpty()) {
                                calculate();
                            }
                            operator.set("*");
                        })
                )
        );
        children.add(
            new Row()
                .gap(2)
                .modifier(maxWidth)
                .children(
                    new Button("0")
                        .modifier(maxWidth)
                        .onClick(() -> {
                            display.set(display.get() + "0");
                        }),
                    new Button(".")
                        .modifier(maxWidth)
                        .onClick(() -> {
                            if (!display.get().contains(".")) {
                                display.set(display.get() + ".");
                            }
                        }),
                    new Button("=")
                        .modifier(maxWidth)
                        .onClick(() -> {
                            if (!operator.get().isEmpty()) {
                                double result = calculate();
                                display.set(String.valueOf(result));
                                operator.set("");
                            }
                        }),
                    new Button("/")
                        .modifier(maxWidth)
                        .onClick(() -> {
                            prevDisplay.set(display.get());
                            display.set("");
                            if (!operator.get().isEmpty()) {
                                calculate();
                            }
                            operator.set("/");
                        })
                )
        );

        return new Column()
            .padding(0)
            .gap(2)
            .modifier(maxWidth)
            .children(children.toArray(new Component[0]));
    }
}
