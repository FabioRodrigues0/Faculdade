package com.mycompany.pautaalunos.Models;

public enum Disciplina {
    MATEMATICA("Matemática"),
    PORTUGUES("Português"),
    INFORMATICA("Informática");

    private String descricao;

    Disciplina(String descricao) {
        this.descricao = descricao;
    }

    /**
     * Devolve o nome legível da disciplina.
     * @return Descrição da disciplina.
     */
    public String getDescricao() {
        return descricao;
    }

    private static final Disciplina[] VALUES = values();

    /**
     * Devolve todos os valores do enum como array.
     * @return Array de Disciplina.
     */
    public static Disciplina[] getDisciplinas() {
        return VALUES;
    }
}
