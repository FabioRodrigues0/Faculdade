package veiculo;

public class VeiculoAereo extends Veiculo {

    int alturaMax;

    public VeiculoAereo() {
        super();
        this.alturaMax = 20;
    }

    public int getAlturaMax() {
        return alturaMax;
    }

    public void setAlturaMax(int alturaMax) {
        this.alturaMax = alturaMax;
    }

    @Override
    public void andar() {
        System.out.println("Ando no ar");
    }

    @Override
    public String toString() {
        return "VeiculoAereo{" +
                "alturaMax=" + alturaMax +
                ", nome='" + nome + '\'' +
                ", num_portas=" + num_portas +
                ", motor=" + motor +
                '}';
    }
}
