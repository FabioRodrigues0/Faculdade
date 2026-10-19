package com.mycompany.app;

/**
 * Calculadora científica que estende as capacidades da {@link Calculadora} básica.
 * <p>
 * Para além das operações aritméticas herdadas, disponibiliza raiz quadrada,
 * potenciação e fatorial (calculado por algoritmo recursivo).
 * </p>
 */
public class CalculadoraCientifica extends Calculadora {

    /**
     * Calcula a raiz quadrada de um número inteiro não negativo.
     * <p>
     * Retorna {@code 0} se {@code a} for negativo.
     * </p>
     *
     * @param a número do qual se calcula a raiz quadrada (deve ser &ge; 0)
     * @return raiz quadrada de {@code a}, ou {@code 0} se {@code a} for negativo
     */
    public double raiz_quadrada(int a) {
        if (a < 0) {
            return 0;
        }
        return Math.sqrt(a);
    }

    /**
     * Calcula a potência {@code a} elevado a {@code b}.
     * <p>
     * Retorna {@code 0} se o expoente {@code b} for zero.
     * </p>
     *
     * @param a base
     * @param b expoente
     * @return {@code a} elevado a {@code b}, ou {@code 0} se {@code b} for zero
     */
    public double potencia(int a, int b) {
        if (b == 0) {
            return 0;
        }
        return Math.pow(a, b);
    }

    /**
     * Calcula o fatorial de um número inteiro não negativo usando recursividade.
     * <p>
     * Caso base: {@code n <= 1} devolve {@code 1}.
     * Caso recursivo: {@code n! = n * (n-1)!}
     * </p>
     *
     * @param n número inteiro não negativo
     * @return fatorial de {@code n}
     */
    public long factorial(int n) {
        if (n <= 1) return 1;
        return n * factorial(n - 1);
    }
}
