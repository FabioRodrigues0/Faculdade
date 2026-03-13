package com.mycompany.pautaalunos.Models;

import javafx.collections.FXCollections;
import javafx.collections.ObservableList;;

public class Aluno {

    private String nome;
    private ObservableList<NotaDisciplina> notas;
    private double media;

    public Aluno(String nome, NotaDisciplina nota) {
        this.nome = nome;
        this.notas = FXCollections.observableArrayList();
        this.notas.add(nota);
        this.media = calcularMedia();
    }

    public String getNome() {
        return this.nome;
    }

    public void setNome(String nome) {
        this.nome = nome;
    }

    public ObservableList<NotaDisciplina> getNotas() {
        return this.notas;
    }

    public void setNotas(NotaDisciplina nota) {
        // verifica se já existe uma nota para a disciplina
        NotaDisciplina existente = this.notas.stream()
                .filter(n -> n.getNomeDisciplina().equals(nota.getNomeDisciplina()))
                .findFirst()
                .orElse(null);
        //se sim atualiza a nota, senão adiciona uma nova nota
        if (existente != null) {
            existente.setNota(nota.getNota());
        } else {
            this.notas.add(nota);
        }

        this.media = calcularMedia();
    }

    public double getMedia() {
        return this.media;
    }

    private double calcularMedia() {
        double soma = 0;
        for (NotaDisciplina nota : notas) {
            soma += nota.getNota();
        }
        return this.notas.isEmpty() ? 0 : soma / notas.size();
    }
}
