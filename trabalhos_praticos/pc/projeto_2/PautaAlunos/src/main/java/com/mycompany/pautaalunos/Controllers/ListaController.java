package com.mycompany.pautaalunos.Controllers;

import java.io.IOException;
import java.net.URL;
import java.util.ResourceBundle;

import com.mycompany.pautaalunos.App;
import com.mycompany.pautaalunos.Models.Aluno;
import com.mycompany.pautaalunos.Models.Lista;
import com.mycompany.pautaalunos.Models.NotaDisciplina;

import javafx.beans.property.ReadOnlyStringWrapper;
import javafx.fxml.FXML;
import javafx.fxml.Initializable;
import javafx.scene.control.Button;
import javafx.scene.control.TreeItem;
import javafx.scene.control.TreeTableColumn;
import javafx.scene.control.TreeTableView;

public class ListaController implements Initializable {

    @FXML
    public Button voltar_entrada;

    @FXML
    public Button filter_por_media;

    @FXML
    public Button add_aluno;

    @FXML
    public TreeTableView<Object> lista_alunos;

    @FXML
    public TreeTableColumn<Object, String> coluna_aluno_nome;

    @FXML
    public TreeTableColumn<Object, String> coluna_aluno_disciplina;

    @FXML
    public TreeTableColumn<Object, String> coluna_aluno_classificacao;

    @FXML
    public TreeTableColumn<Object, String> coluna_aluno_media;

    @FXML
    @Override
    public void initialize(URL url, ResourceBundle resourceBundle) {
        // coluna Nome: mostra nome do aluno, vazio para filhos
        coluna_aluno_nome.setCellValueFactory(param -> {
            Object val = param.getValue().getValue();
            if (val instanceof Aluno) {
                return new ReadOnlyStringWrapper(((Aluno) val).getNome());
            }
            return new ReadOnlyStringWrapper("");
        });

        // coluna Disciplina: vazio para aluno, nome da disciplina para filho
        coluna_aluno_disciplina.setCellValueFactory(param -> {
            Object val = param.getValue().getValue();
            if (val instanceof NotaDisciplina) {
                return new ReadOnlyStringWrapper(((NotaDisciplina) val).getNomeDisciplina());
            }
            return new ReadOnlyStringWrapper("");
        });

        // coluna Classificação: vazio para aluno, nota para filho
        coluna_aluno_classificacao.setCellValueFactory(param -> {
            Object val = param.getValue().getValue();
            if (val instanceof NotaDisciplina) {
                return new ReadOnlyStringWrapper(
                    String.valueOf(((NotaDisciplina) val).getNota())
                );
            }
            return new ReadOnlyStringWrapper("");
        });

        // coluna Média: média do aluno, vazio para filhos
        coluna_aluno_media.setCellValueFactory(param -> {
            Object val = param.getValue().getValue();
            if (val instanceof Aluno) {
                return new ReadOnlyStringWrapper(
                    String.format("%.2f", ((Aluno) val).getMedia())
                );
            }
            return new ReadOnlyStringWrapper("");
        });

        carregarTabela();
    }

    private void carregarTabela() {
        TreeItem<Object> root = new TreeItem<>();
        root.setExpanded(true);

        for (Aluno aluno : Lista.getAlunos()) {
            TreeItem<Object> alunoItem = new TreeItem<>(aluno);
            alunoItem.setExpanded(true);
            for (NotaDisciplina nota : aluno.getNotas()) {
                alunoItem.getChildren().add(new TreeItem<>(nota));
            }
            root.getChildren().add(alunoItem);
        }

        lista_alunos.setRoot(root);
        lista_alunos.setShowRoot(false);
    }

    @FXML
    private void goToEntrada() throws IOException {
        App.setRoot("entrada");
    }

    @FXML
    private void filtrar_por_media() {
        double media = Lista.getAlunos()
            .stream()
            .mapToDouble(Aluno::getMedia)
            .average()
            .orElse(0.0);

        TreeItem<Object> root = new TreeItem<>();
        root.setExpanded(true);

        for (Aluno aluno : Lista.getAlunos()) {
            if (aluno.getMedia() >= media) {
                TreeItem<Object> alunoItem = new TreeItem<>(aluno);
                alunoItem.setExpanded(true);
                for (NotaDisciplina nota : aluno.getNotas()) {
                    alunoItem.getChildren().add(new TreeItem<>(nota));
                }
                root.getChildren().add(alunoItem);
            }
        }

        lista_alunos.setRoot(root);
        lista_alunos.setShowRoot(false);
    }

    @FXML
    private void goToAluno() throws IOException {
        App.setRoot("aluno");
    }
}
