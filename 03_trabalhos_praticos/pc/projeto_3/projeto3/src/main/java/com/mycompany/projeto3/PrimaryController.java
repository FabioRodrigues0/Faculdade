package com.mycompany.projeto3;

import com.mycompany.projeto3.model.Cesar;
import java.io.BufferedReader;
import java.io.BufferedWriter;
import java.io.File;
import java.io.FileReader;
import java.io.FileWriter;
import java.io.IOException;
import java.util.stream.Collectors;
import javafx.fxml.FXML;
import javafx.scene.control.Button;
import javafx.scene.input.KeyEvent;
import javafx.scene.web.HTMLEditor;
import javafx.stage.FileChooser;
import javafx.stage.FileChooser.ExtensionFilter;
import javafx.stage.Stage;
import javafx.stage.Window;

public class PrimaryController {

    @FXML
    private HTMLEditor txt_buildertext;

    @FXML
    private Button bt_carregar;

    @FXML
    private Button bt_guardar;

    @FXML
    private Button bt_descodificar;

    // guarda o conteudo raw do ficheiro carregado para descodificar corretamente
    private String conteudoFicheiro = null;

    // prompt: "da para impedir de serem escritos acentos e simbolos em 'txt_buildertext'"
    @FXML
    private void initialize() {
        txt_buildertext.addEventFilter(KeyEvent.KEY_TYPED, event -> {
            String ch = event.getCharacter();
            if (!ch.isEmpty() && ch.charAt(0) > 127) {
                event.consume();
            }
        });
    }

    @FXML
    private void carregarFicheiro() throws IOException {
        Window mainStage = Stage.getWindows().get(0);
        FileChooser fl = new FileChooser();

        fl.setTitle("Escolha um ficheiro");
        fl
            .getExtensionFilters()
            .add(new ExtensionFilter("Text Files", "*.txt"));
        File ficheiro = fl.showOpenDialog(mainStage);

        if (ficheiro != null) {
            BufferedReader fileReader = new BufferedReader(
                new FileReader(ficheiro)
            );
            conteudoFicheiro = fileReader
                .lines()
                .collect(Collectors.joining("\n"));

            txt_buildertext.setHtmlText(conteudoFicheiro);
            fileReader.close();
        }
    }

    @FXML
    private void descodificar() {
        if (conteudoFicheiro != null && conteudoFicheiro.contains("§")) {
            String descodificado = Cesar.decode(conteudoFicheiro);
            txt_buildertext.setHtmlText(descodificado);
            conteudoFicheiro = null;
        } else {
            javafx.scene.control.Alert alerta = new javafx.scene.control.Alert(
                javafx.scene.control.Alert.AlertType.WARNING
            );
            alerta.setTitle("Aviso");
            alerta.setHeaderText(null);
            alerta.setContentText(
                "O texto ainda não foi codificado. Guarde o ficheiro primeiro."
            );
            alerta.showAndWait();
        }
    }

    @FXML
    private void guardar() throws IOException {
        Window mainStage = Stage.getWindows().get(0);
        FileChooser fl = new FileChooser();

        fl.setTitle("Guardar ficheiro");
        fl
            .getExtensionFilters()
            .add(new ExtensionFilter("Text Files", "*.txt"));
        File ficheiro = fl.showSaveDialog(mainStage);

        if (ficheiro != null) {
            BufferedWriter fw = new BufferedWriter(new FileWriter(ficheiro));
            String codificado = Cesar.encode(txt_buildertext.getHtmlText());
            fw.write(codificado);
            fw.newLine();
            fw.close();
        }
    }
}
