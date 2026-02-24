
public class Main {

    public static void main(String[] args) {
            IO.println("Que alinha deseja executar? (1, 2 ou 3)");
            int choice = Integer.parseInt(IO.readln());

            switch (choice) {
                case 1:
                    Alinea_1.main(args);
                    break;
                case 2:
                    Alinea_2.main(args);
                    break;
                case 3:
                    Alinea_3.main(args);
                    break;
                default:
                    break;
            }
        }
}
