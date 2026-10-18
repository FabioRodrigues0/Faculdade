package veiculo;

public class VeiculoTerreste extends Veiculo {

    int quantidadeRodas;

    public VeiculoTerreste() {
        super();
        this.quantidadeRodas = 4;
    }

    public int getQuantidadeRodas() {
        return quantidadeRodas;
    }

    public void setQuantidadeRodas(int quantidadeRodas) {
        this.quantidadeRodas = quantidadeRodas;
    }

    @Override
    public void andar() {
        System.out.println("Ando na terra");
    }

    @Override
    public String toString() {
        return "VeiculoTerreste{" +
                "quantidadeRodas=" + quantidadeRodas +
                ", nome='" + nome + '\'' +
                ", num_portas=" + num_portas +
                ", motor=" + motor +
                '}';
    }
}
