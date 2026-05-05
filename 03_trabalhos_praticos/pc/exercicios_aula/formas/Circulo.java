package formas;

public class Circulo extends Forma{

    @Override
    public void area() {
        System.out.println("area");
    }

    @Override
    public void perimetro() {
        System.out.println("perimetro");
    }

    @Override
    public void operacoes() {
        System.out.println("Qual operaçao deseja fazer?\n"+
                "1 - area" +
                "2 - perimetro" +
                "3 - raio" +
                "9 - sair"
                );
    }

    @Override
    public void executarOperacao(int op) {
        switch (op) {
            case 1: area(); break;
            case 2: perimetro(); break;
            case 3: raio(); break;
            default: System.out.println("Opção inválida");
        }
    }

    public void raio(){
        System.out.println("raio");
    }
}
