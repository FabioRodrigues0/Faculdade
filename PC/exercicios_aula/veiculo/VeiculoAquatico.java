package veiculo;

public class VeiculoAquatico extends Veiculo {

    boolean helix;

    public VeiculoAquatico() {
        super();
        this.helix = true;
    }

    public boolean isHelix() {
        return helix;
    }

    public void setHelix(boolean helix) {
        this.helix = helix;
    }

    @Override
    public String toString() {
        return "VeiculoAquatico{" +
                "helix=" + helix +
                ", nome='" + nome + '\'' +
                ", num_portas=" + num_portas +
                ", motor=" + motor +
                '}';
    }

    @Override
    public void andar() {
        System.out.println("Ando na agua");
    }
}
