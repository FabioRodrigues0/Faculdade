package com.mycompany.pautaalunos.Models;

public class NotaDisciplina {
    private String nomeDisciplina;
    private double nota;
    
    public NotaDisciplina(String nomeDisciplina, double nota) {
        this.nomeDisciplina = nomeDisciplina;
        this.nota = nota;
    }

    public String getNomeDisciplina() {
        return nomeDisciplina;
    }

    public void setNomeDisciplina(String nomeDisciplina) {
        this.nomeDisciplina = nomeDisciplina;
    }

    public double getNota() {
        return nota;
    }

    public void setNota(double nota) {
        this.nota = nota;
    }
    
}