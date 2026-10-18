package com.mycompany.pautaalunos.Controllers;

import java.io.IOException;
import java.net.URL;
import java.text.Normalizer;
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
import javafx.scene.control.Label;
import javafx.scene.control.TextField;

public class AlunoController implements Initializable {

    @FXML
    private TextField aluno_nome;

    @FXML
    private TextField aluno_classificacao;

    @FXML
    private ChoiceBox<String> aluno_disciplina;

    @FXML
    private Label erro_classificacao;

    /**
     * Navega para o ecrã de entrada (menu principal).
     */
    @FXML
    private void goToEntrada() throws IOException {
        App.setRoot("entrada");
    }

    // prompt ao Claude code para ver como adicionava os itens ao ChoiceBox,
    // dei-lhe o codigo de um ficheiro meu antigo de outro projeto em que estava a tentar me seguir por ele
    // https://raw.githubusercontent.com/FabioRodrigues0/Lidl_NEW/refs/heads/test/src/main/java/com/example/lidl_new/Controller/AddProduct.java
    // PROMPT: "...(codigo) neste codigo antigo de outro projeto acho que tenho o como inserir dados no ChoiceBoX"
    /**
     * Inicializa o formulário, preenchendo o ChoiceBox com as disciplinas disponíveis.
     */
    @FXML
    @Override
    public void initialize(URL url, ResourceBundle resourceBundle) {
        for (Disciplina d : Disciplina.getDisciplinas()) {
            aluno_disciplina.getItems().add(d.getDescricao());
        }
    }

    /**
     * Valida os dados introduzidos e adiciona ou atualiza o aluno na lista global.
     * Se o aluno já existir (comparação sem acentos e sem distinção de maiúsculas), atualiza a nota da disciplina.
     * Caso contrário, cria um novo aluno.
     */
    @FXML
    private void addAluno() throws IOException {
        String nome = aluno_nome.getText();
        String disciplina = aluno_disciplina.getValue();

        double classificacao;
        // Sinaliza o user a colocar um numero 
        try {
            classificacao = Double.parseDouble(aluno_classificacao.getText());
        } catch (NumberFormatException e) {
            erro_classificacao.setText(
                "Classificação inválida. Introduza um número."
            );
            return;
        }
// Limita o input do user entre 0 e 20. 
        if (classificacao < 0 || classificacao > 20) {
            erro_classificacao.setText(
                "A classificação deve estar entre 0 e 20."
            );
            return;
        }

        erro_classificacao.setText("");

        NotaDisciplina notaDisciplina = new NotaDisciplina(
            disciplina,
            classificacao
        );

        ObservableList<Aluno> alunos = Lista.getAlunos().filtered(a ->
            normalizar(a.getNome()).equals(normalizar(nome))
        );
// Verifica se já existe um aluno com o mesmo nome, se existir adiciona a nota a esse aluno. Se não cria um aluno.
        if (alunos.isEmpty()) {
            Lista.setAlunos(new Aluno(nome, notaDisciplina));
        } else {
            alunos.get(0).setNotas(notaDisciplina);
        }
        clearText();
    }

    /**
     * Remove acentos e converte para minúsculas para permitir comparações insensíveis a acentuação.
     * @param texto Texto a normalizar.
     * @return Texto sem acentos e em minúsculas.
     */
    private String normalizar(String texto) {
        return Normalizer.normalize(texto, Normalizer.Form.NFD)
            .replaceAll("\\p{M}", "")
            .toLowerCase();
    }

    /**
     * Limpa todos os campos do formulário.
     */
    @FXML
    public void clearText() {
        aluno_nome.clear();
        aluno_classificacao.clear();
        aluno_disciplina.setValue(null);
    }
}
