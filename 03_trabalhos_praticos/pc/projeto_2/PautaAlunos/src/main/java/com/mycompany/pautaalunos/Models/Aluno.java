package com.mycompany.pautaalunos.Models;

import javafx.collections.FXCollections;
import javafx.collections.ObservableList;

public class Aluno {

    private String nome;
    private ObservableList<NotaDisciplina> notas;
    private double media;

    /**
     * Cria um novo aluno com um nome e uma nota inicial.
     * @param nome Nome do aluno.
     * @param nota Primeira nota do aluno.
     */
    public Aluno(String nome, NotaDisciplina nota) {
        this.nome = nome;
        this.notas = FXCollections.observableArrayList();
        this.notas.add(nota);
        this.media = calcularMedia();
    }

    /**
     * Devolve o nome do aluno.
     * @return Nome do aluno.
     */
    public String getNome() {
        return this.nome;
    }

    /**
     * Define o nome do aluno.
     * @param nome Novo nome do aluno.
     */
    public void setNome(String nome) {
        this.nome = nome;
    }

    /**
     * Devolve a lista de notas do aluno.
     * @return Lista observável de NotaDisciplina.
     */
    public ObservableList<NotaDisciplina> getNotas() {
        return this.notas;
    }

    /**
     * Adiciona ou atualiza uma nota. Se já existir uma nota para a disciplina, atualiza-a; caso contrário, adiciona uma nova.
     * Recalcula a média após a alteração.
     * @param nota NotaDisciplina a adicionar ou atualizar.
     */
    public void setNotas(NotaDisciplina nota) {
        NotaDisciplina existente = this.notas.stream()
            .filter(n -> n.getNomeDisciplina().equals(nota.getNomeDisciplina()))
            .findFirst()
            .orElse(null);

        if (existente != null) {
            existente.setNota(nota.getNota());
        } else {
            this.notas.add(nota);
        }

        this.media = calcularMedia();
    }

    /**
     * Devolve a média das notas do aluno.
     * @return Média calculada.
     */
    public double getMedia() {
        return this.media;
    }

    /**
     * Calcula a média aritmética de todas as notas do aluno.
     * @return Média das notas, ou 0 se não existirem notas.
     */
    private double calcularMedia() {
        double soma = 0;
        for (NotaDisciplina nota : notas) {
            soma += nota.getNota();
        }
        return this.notas.isEmpty() ? 0 : soma / notas.size();
    }
}
