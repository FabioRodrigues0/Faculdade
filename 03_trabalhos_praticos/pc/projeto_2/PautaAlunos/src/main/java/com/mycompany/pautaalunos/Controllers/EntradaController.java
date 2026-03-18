package com.mycompany.pautaalunos.Controllers;

import java.io.IOException;

import com.mycompany.pautaalunos.App;

import javafx.application.Platform;
import javafx.fxml.FXML;
import javafx.scene.control.Button;

public class EntradaController {

    @FXML
    public Button fechar;

    @FXML
    public Button show_pauta;

    @FXML
    public Button add_aluno;

    @FXML
    private void goToAluno() throws IOException {
        App.setRoot("aluno");
    }

    @FXML
    private void goToList() throws IOException {
        App.setRoot("lista");
    }

    @FXML
    private void exit() {
        Platform.exit();
    }
}
