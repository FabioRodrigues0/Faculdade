package pt.project;

public class Produto {
  String _codigo;
  String _nome;
  float _preco;
  int _quantidade;

  public Produto(String codigo, String nome, float preco, int quantidade) {
    _codigo = codigo;
    _nome = nome;
    _preco = preco;
    _quantidade = quantidade;
  }

  public String get_codigo() {
    return _codigo;
  }

  public void set_codigo(String _codigo) {
    this._codigo = _codigo;
  }

  public String get_nome() {
    return _nome;
  }

  public void set_nome(String _nome) {
    this._nome = _nome;
  }

  public float get_preco() {
    return _preco;
  }

  public void set_preco(float _preco) {
    this._preco = _preco;
  }

  public int get_quantidade() {
    return _quantidade;
  }

  public void set_quantidade(int _quantidade) {
    this._quantidade = _quantidade;
  }
}
