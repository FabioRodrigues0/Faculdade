package com.mycompany.app;

/**
 * Classe que representa uma calculadora básica.
 * <p>
 * Disponibiliza operações aritméticas fundamentais: soma, subtração,
 * multiplicação, divisão real, divisão inteira e resto da divisão inteira.
 * Os operandos são números inteiros.
 * </p>
 */
public class Calculadora {

    /**
     * Calcula a soma de dois números.
     *
     * @param a primeiro operando
     * @param b segundo operando
     * @return resultado da soma {@code a + b}
     */
    public int soma(int a, int b) {
        return a + b;
    }

    /**
     * Calcula a subtração de dois números.
     *
     * @param a minuendo
     * @param b subtraendo
     * @return resultado da subtração {@code a - b}
     */
    public int subtracao(int a, int b) {
        return a - b;
    }

    /**
     * Calcula o produto de dois números.
     *
     * @param a primeiro fator
     * @param b segundo fator
     * @return resultado da multiplicação {@code a * b}
     */
    public int multiplicacao(int a, int b) {
        return a * b;
    }

    /**
     * Calcula a divisão real de dois números.
     * <p>
     * Retorna {@code 0} se algum dos operandos for zero.
     * </p>
     *
     * @param a dividendo
     * @param b divisor
     * @return quociente real de {@code a / b}, ou {@code 0} se {@code a} ou {@code b} for zero
     */
    public double dividir(int a, int b) {
        if (a == 0 || b == 0) {
            return 0;
        }
        return a / b;
    }

    /**
     * Calcula a divisão inteira de dois números.
     * <p>
     * Retorna {@code 0} se algum dos operandos for zero.
     * </p>
     *
     * @param a dividendo
     * @param b divisor
     * @return parte inteira do quociente {@code a / b}, ou {@code 0} se {@code a} ou {@code b} for zero
     */
    public int dividir_inteiro(int a, int b) {
        if (a == 0 || b == 0) {
            return 0;
        }
        return (int) a / b;
    }

    /**
     * Calcula o resto da divisão inteira de dois números.
     * <p>
     * Retorna {@code 0} se algum dos operandos for zero.
     * </p>
     *
     * @param a dividendo
     * @param b divisor
     * @return resto de {@code a % b}, ou {@code 0} se {@code a} ou {@code b} for zero
     */
    public int resto_divisao_inteiro(int a, int b) {
        if (a == 0 || b == 0) {
            return 0;
        }
        return a % b;
    }
}
