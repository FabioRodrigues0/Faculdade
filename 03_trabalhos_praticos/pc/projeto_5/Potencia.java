/**
 * Classe que representa uma potência matemática (base^expoente).
 * Implementa um Tipo Abstrato de Dados (TAD) com encapsulamento.
 *
 * Conceito matemático: potência = base^expoente
 */
public class Potencia {

    /** Base da potência. */
    private int base;

    /** Expoente da potência. */
    private int expoente;

    /**
     * Construtor por defeito.
     * Inicializa base e expoente a 0.
     */
    public Potencia() {
        this.base = 0;
        this.expoente = 0;
    }

    /**
     * Construtor com parâmetros.
     *
     * @param base     a base da potência
     * @param expoente o expoente da potência
     */
    public Potencia(int base, int expoente) {
        this.base = base;
        this.expoente = expoente;
    }

    /**
     * Devolve a base da potência.
     *
     * @return base
     */
    public int getBase() {
        return base;
    }

    /**
     * Define a base da potência.
     *
     * @param base novo valor da base
     */
    public void setBase(int base) {
        this.base = base;
    }

    /**
     * Devolve o expoente da potência.
     *
     * @return expoente
     */
    public int getExpoente() {
        return expoente;
    }

    /**
     * Define o expoente da potência.
     *
     * @param expoente novo valor do expoente
     */
    public void setExpoente(int expoente) {
        this.expoente = expoente;
    }

    /**
     * Escreve a potência no formato base^expoente.
     * Exemplo: 2^3
     */
    public void show() {
        System.out.println(this.base + "^" + this.expoente);
    }

    /**
     * Devolve a potência em formato textual.
     * Exemplo: Base: 2, Expoente: 3
     *
     * @return representação textual da potência
     */
    @Override
    public String toString() {
        return "Base: %d, Expoente: %d".formatted(this.base, this.expoente);
    }

    /**
     * Calcula o valor numérico da potência (base^expoente).
     *
     * @return resultado de base elevado ao expoente
     */
    public int calcular() {
        int resultado = 1;
        for (int i = 0; i < this.expoente; i++) {
            resultado *= this.base;
        }
        return resultado;
    }

    /**
     * Multiplica duas potências com a mesma base.
     * Aplica a regra matemática: a^m × a^n = a^(m+n)
     *
     * @param outra outra potência a multiplicar
     * @return nova instância de Potencia com o resultado,
     *         ou null se as bases forem diferentes
     */
    public Potencia multiplication(Potencia outra) {
        if (this.base != outra.getBase()) {
            System.out.println(
                "Erro: não é possível multiplicar potências com bases diferentes."
            );
            return null;
        }
        return new Potencia(this.base, this.expoente + outra.getExpoente());
    }
}
