/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.mycompany.pautaalunos;

import java.io.IOException;
import javafx.fxml.FXML;

/**
 *
 * @author Tiago
 */
public class ListaController {
    @FXML
    private void switchToPrimary() throws IOException {
        App.setRoot("primary");
    }
}
