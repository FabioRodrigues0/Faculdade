package com.mycompany.projeto3;

import java.io.BufferedReader;
import java.io.File;
import java.io.FileReader;
import java.io.IOException;
import java.util.stream.Collectors;

import javafx.fxml.FXML;
import javafx.scene.control.Button;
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
            // prompt para corrigir erro "Local variable texto defined in an enclosing scope must be final or effectively final"
            String linhas = fileReader.lines().collect(Collectors.joining("<br>"));
            
            txt_buildertext.setHtmlText(linhas);
            fileReader.close();
        }
    }
    
    @FXML
    private void descodificar() throws IOException {
        App.setRoot("secondary");
    }
    
    @FXML
    private void guardar() throws IOException {
        App.setRoot("secondary");
    }
}
