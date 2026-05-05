package formas;

public abstract class Forma {
    public abstract void area();
    public abstract void perimetro ();

    public abstract void operacoes ();

    public void executarOperacao(int op) {
        switch (op) {
            case 1: area(); break;
            case 2: perimetro(); break;
            default: System.out.println("Opção inválida");
        }
    }
}
