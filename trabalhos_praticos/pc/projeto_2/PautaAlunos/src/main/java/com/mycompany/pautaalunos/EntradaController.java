package com.mycompany.pautaalunos;

import java.io.IOException;
import javafx.fxml.FXML;

public class EntradaController {

    @FXML
    private void switchToSecondary() throws IOException {
        App.setRoot("secondary");
    }
}
