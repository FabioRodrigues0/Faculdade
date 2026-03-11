package com.mycompany.pautaalunos.Models;

import javafx.collections.FXCollections;
import javafx.collections.ObservableList;

public class Lista {
    private static ObservableList<Aluno> alunos = FXCollections.observableArrayList();

    public static ObservableList<Aluno> getAlunos() {
        return Lista.alunos;
    }

    public static void setAlunos(Aluno aluno) {
        Lista.alunos.add(aluno);
    }
}