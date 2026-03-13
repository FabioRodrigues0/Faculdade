package com.mycompany.pautaalunos.Controllers;

import java.io.IOException;
import java.net.URL;
import java.util.ResourceBundle;

import com.mycompany.pautaalunos.App;
import com.mycompany.pautaalunos.Models.Aluno;
import com.mycompany.pautaalunos.Models.Disciplina;
import com.mycompany.pautaalunos.Models.Lista;
import com.mycompany.pautaalunos.Models.NotaDisciplina;

import javafx.collections.ObservableList;
import javafx.fxml.FXML;
import javafx.fxml.Initializable;
import javafx.scene.control.ChoiceBox;
import javafx.scene.control.TextField;

public class AlunoController implements Initializable {

    @FXML
    private TextField aluno_nome;

    @FXML
    private TextField aluno_classificacao;

    @FXML
    private ChoiceBox<String> aluno_disciplina;

    @FXML
    private void goToEntrada() throws IOException {
        App.setRoot("entrada");
    }

    // prompt ao Claude code para ver como adicionava os itens ao ChoiceBox,
    // dei-lhe o codigo de um ficheiro meu antigo de outro projeto em que estava a tentar me seguir por ele
    // https://raw.githubusercontent.com/FabioRodrigues0/Lidl_NEW/refs/heads/test/src/main/java/com/example/lidl_new/Controller/AddProduct.java
    // PROMPT: "...(codigo) neste codigo antigo de outro projeto acho que tenho o como inserir dados no ChoiceBoX"
    @FXML
    @Override
    public void initialize(URL url, ResourceBundle resourceBundle) {
        for (Disciplina d : Disciplina.getDisciplinas()) {
            aluno_disciplina.getItems().add(d.getDescricao());
        }
    }

    @FXML
    private void addAluno() throws IOException {
        String nome = aluno_nome.getText();
        String disciplina = aluno_disciplina.getValue();
        // cria uma nova NotaDisciplina
        NotaDisciplina notaDisciplina = new NotaDisciplina(
            disciplina,
            Double.parseDouble(aluno_classificacao.getText())
        );
        // filtra a lista de alunos para confirmar se o aluno já existe
        ObservableList<Aluno> alunos = Lista.getAlunos().filtered(a ->
            a.getNome().equalsIgnoreCase(nome)
        );
        // se não existir cria um novo aluno senão adiciona a nota à lista de notas do aluno que já existe
        if (alunos.isEmpty()) {
            Lista.setAlunos(new Aluno(nome, notaDisciplina));
        } else {
            alunos.get(0).setNotas(notaDisciplina);
        }
        clearText();
    }

    @FXML
    public void clearText() {
        aluno_nome.clear();
        aluno_classificacao.clear();
        aluno_disciplina.setValue(null);
    }
}
