package pt.project;

public class Aluno {
  int _numero;
  String _nome;
  float _nota;

  public Aluno(int numero, String nome, float nota) {
    _numero = numero;
    _nome = nome;
    _nota = nota;
  }

  public int get_numero() {
    return _numero;
  }

  public void set_numero(int _numero) {
    this._numero = _numero;
  }

  public String get_nome() {
    return _nome;
  }

  public void set_nome(String _nome) {
    this._nome = _nome;
  }

  public float get_nota() {
    return _nota;
  }

  public void set_nota(float _nota) {
    this._nota = _nota;
  }
}
