package formas;

public class Triangulo extends Forma{
    @Override
    public void area() {
        System.out.println("area");
    }

    @Override
    public void perimetro() {
        System.out.println("perimentro");
    }

    @Override
    public void operacoes() {
        System.out.println("Qual operaçao deseja fazer?\n"+
                "1 - area" +
                "2 - perimetro" +
                "3 - base" +
                "4 - altura"+
                "9 - sair"
        );
    }
    @Override
    public void executarOperacao(int op) {
        switch (op) {
            case 1: area(); break;
            case 2: perimetro(); break;
            case 3: base(); break;
            case 4: altura(); break;
            default: System.out.println("Opção inválida");
        }
    }

    public void base(){
        System.out.println("base");
    }

    public void altura(){
        System.out.println("altura");
    }
}
