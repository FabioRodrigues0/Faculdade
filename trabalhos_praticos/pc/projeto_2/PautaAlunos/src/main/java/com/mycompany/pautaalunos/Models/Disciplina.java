package com.mycompany.pautaalunos.Models;

public enum Disciplina {
    MATEMATICA("Matemática"),
    PORTUGUES("Português"),
    INFORMATICA("Informática");
    
    private String descricao;
    
    Disciplina(String descricao) {
        this.descricao = descricao;
    }
    
    public String getDescricao() {
        return descricao;
    }
    
    private static final Disciplina[] VALUES = values();
    
    public static Disciplina[] getDisciplinas() {
        return VALUES;
    }
}