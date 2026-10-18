public class Produto {

    private String nome;
    private double preco1;
    private double preco2;
    private double preco3;
    private float desconto;

    public Produto(String _nome, double _preco1, double _preco2, double _preco3, float _desconto) {
        this.nome = _nome;
        this.preco1 = _preco1;
        this.preco2 = _preco2;
        this.preco3 = _preco3;
        this.desconto = _desconto;
    }

    public String getNome() {
        return nome;
    }

    public double getPreco1() {
        return preco1;
    }

    public double getPreco2() {
        return preco2;
    }

    public double getPreco3() {
        return preco3;
    }
    
    public float getDesconto() {
        return desconto;
    }
}
