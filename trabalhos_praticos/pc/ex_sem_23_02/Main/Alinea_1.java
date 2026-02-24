import java.util.ArrayList;
import java.util.List;

public class Alinea_1 {
    public static void main(String[] args) {
        List<Integer> nums = new ArrayList<>();
        for(int i=0; i<3; i++){
            IO.println("Introduza um número inteiro:");
            nums.add(Integer.parseInt(IO.readln()));
        }
        nums.sort(null);
        
        for(int i = 0; i < nums.size(); i++){
            IO.print(nums.get(i));
            if(i == nums.size() - 1){
                break;
            } else if(nums.get(i).equals(nums.get(i + 1))){
               IO.print("="); 
            } else {
                IO.print("<");
            }
        }
    }
}