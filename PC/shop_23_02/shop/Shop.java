import java.util.List;
import java.text.Normalizer;

public class Shop {
    public static String normalizar(String texto) {
        String normalized = Normalizer.normalize(texto, Normalizer.Form.NFD);
        return normalized.replaceAll("\\p{InCombiningDiacriticalMarks}+", "")
                         .toLowerCase()
                         .trim();
    }
    public static Produto procurarProduto(List<Produto> lista, String inputCliente) {
    
        String inputNormalizado = normalizar(inputCliente);
    
        for (Produto p : lista) {
    
            String nomeProdutoNormalizado = normalizar(p.getNome());
    
            if (nomeProdutoNormalizado.contains(inputNormalizado)) {
                return p;
            }
        }
    
        return null;
    }
}