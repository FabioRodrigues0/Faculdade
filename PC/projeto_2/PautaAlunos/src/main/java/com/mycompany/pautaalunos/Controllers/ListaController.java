package com.mycompany.pautaalunos.Controllers;

import java.io.IOException;
import java.net.URL;
import java.text.Normalizer;
import java.util.Comparator;
import java.util.ResourceBundle;

import com.mycompany.pautaalunos.App;
import com.mycompany.pautaalunos.Models.Aluno;
import com.mycompany.pautaalunos.Models.Lista;
import com.mycompany.pautaalunos.Models.NotaDisciplina;

import javafx.beans.property.ReadOnlyStringWrapper;
import javafx.fxml.FXML;
import javafx.fxml.Initializable;
import javafx.scene.control.Button;
import javafx.scene.control.Label;
import javafx.scene.control.TextField;
import javafx.scene.control.TreeItem;
import javafx.scene.control.TreeTableColumn;
import javafx.scene.control.TreeTableView;

public class ListaController implements Initializable {

    @FXML
    public Label turma_media;

    @FXML
    public TextField search_text;

    @FXML
    public Button search_button;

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

    /**
     * Inicializa as colunas da tabela com os respetivos valores e configura o Enter no campo de pesquisa.
     */
    @FXML
    @Override
    public void initialize(URL url, ResourceBundle resourceBundle) {
        coluna_aluno_nome.setCellValueFactory(param -> {
            Object val = param.getValue().getValue();
            if (val instanceof Aluno) {
                return new ReadOnlyStringWrapper(((Aluno) val).getNome());
            }
            return new ReadOnlyStringWrapper("");
        });

        coluna_aluno_disciplina.setCellValueFactory(param -> {
            Object val = param.getValue().getValue();
            if (val instanceof NotaDisciplina) {
                return new ReadOnlyStringWrapper(
                    ((NotaDisciplina) val).getNomeDisciplina()
                );
            }
            return new ReadOnlyStringWrapper("");
        });

        coluna_aluno_classificacao.setCellValueFactory(param -> {
            Object val = param.getValue().getValue();
            if (val instanceof NotaDisciplina) {
                return new ReadOnlyStringWrapper(
                    String.valueOf(((NotaDisciplina) val).getNota())
                );
            }
            return new ReadOnlyStringWrapper("");
        });

        coluna_aluno_media.setCellValueFactory(param -> {
            Object val = param.getValue().getValue();
            if (val instanceof Aluno) {
                return new ReadOnlyStringWrapper(
                    String.format("%.2f", ((Aluno) val).getMedia())
                );
            }
            return new ReadOnlyStringWrapper("");
        });

        search_text.setOnAction(e -> pesquisar());

        carregarTabela();
    }

    // https://pt.stackoverflow.com/questions/42/como-remover-acentos-e-outros-sinais-gr%C3%A1ficos-de-uma-string-em-java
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
     * Carrega todos os alunos na tabela, ordenados alfabeticamente, e atualiza a média da turma.
     */
    private void carregarTabela() {
        TreeItem<Object> root = new TreeItem<>();
        root.setExpanded(true);

        // https://www.baeldung.com/java-sort-list-alphabetically
        for (Aluno aluno : Lista.getAlunos().sorted(
            Comparator.comparing(Aluno::getNome)
        )) {
            TreeItem<Object> alunoItem = new TreeItem<>(aluno);
            alunoItem.setExpanded(true);
            for (NotaDisciplina nota : aluno.getNotas()) {
                alunoItem.getChildren().add(new TreeItem<>(nota));
            }
            root.getChildren().add(alunoItem);
        }

        lista_alunos.setRoot(root);
        lista_alunos.setShowRoot(false);

        double media = Lista.getAlunos()
            .stream()
            .mapToDouble(Aluno::getMedia)
            .average()
            .orElse(0.0);
        turma_media.setText(String.format("%.2f", media));
    }

    /**
     * Navega para o ecrã de entrada (menu principal).
     */
    @FXML
    private void goToEntrada() throws IOException {
        App.setRoot("entrada");
    }

    /**
     * Filtra a tabela mostrando apenas os alunos cuja média individual é igual ou superior à média da turma.
     */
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

    /**
     * Pesquisa alunos pelo nome. Se o campo estiver vazio, restaura a lista completa.
     * A comparação ignora acentos e distinção entre maiúsculas e minúsculas.
     */
    @FXML
    private void pesquisar() {
        String termo = normalizar(search_text.getText().trim());

        if (termo.isEmpty()) {
            carregarTabela();
            return;
        }

        TreeItem<Object> root = new TreeItem<>();
        root.setExpanded(true);

        for (Aluno aluno : Lista.getAlunos().sorted(
            Comparator.comparing(Aluno::getNome)
        )) {
            if (normalizar(aluno.getNome()).contains(termo)) {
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

    /**
     * Navega para o ecrã de adição de aluno.
     */
    @FXML
    private void goToAluno() throws IOException {
        App.setRoot("aluno");
    }
}
