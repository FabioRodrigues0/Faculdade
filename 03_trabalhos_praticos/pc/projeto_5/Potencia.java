
public class Potencia {
    private int base;
    private int expoente;

    public Potencia() {
        this.base = 0;
        this.expoente = 0;
        super();
    }

    public Potencia(int _base, int _expoente) {
        this.base = _base;
        this.expoente = _expoente;
        super();
    }

    public int getBase() {
        return base;
    }

    public void setBase(int base) {
        this.base = base;
    }

    public int getExpoente() {
        return expoente;
    }

    public void setExpoente(int expoente) {
        this.expoente = expoente;
    }

    public String show() {
        return "%d%^%d".formatted(this.base, this.expoente);
    }

    @Override
    public String toString() {
        return "Base: %d, Expoente:%d".formatted(this.base, this.expoente);
    }
    
    public Potencia multiplication(Potencia _potencia){
        if (this.base != _potencia.getBase()){
            throw new IllegalArgumentException("Bases diferentes");
        }
        
        return new Potencia(this.base, _potencia.getExpoente()+this.expoente);
    }
}
