public class Alinea_2 {
    public static void main(String[] args) {
        int num1, num2, num3, x=1;
        
        IO.println("Indique um número:");
        num1 = Integer.parseInt(IO.readln());
        IO.println("Indique um número:");
        num2 = Integer.parseInt(IO.readln());
        IO.println("Indique um número:");
        num3 = Integer.parseInt(IO.readln());
        
        double discriminante = Math.pow(num2, 2) - 4*num1*num3;
        
        if(discriminante>=0){
            double raiz1 = (-num2 + Math.sqrt(discriminante)) / (2*num1);
            double raiz2 = (-num2 - Math.sqrt(discriminante)) / (2*num1);
            System.out.println("As raízes são: " + raiz1 + " e " + raiz2);
        } else {
            System.out.println("As raízes da função são imaginárias.");
        }
        
        System.out.println("Alinea 2");
    }}