package pt.project;

public class Tarefa {
  static int _proximo_id = 1;

  int _id;
  String _descricao;
  int _prioridade;
  String _estado;

  public Tarefa(String descricao, int prioridade) {
    _id = _proximo_id++;
    _descricao = descricao;
    _prioridade = prioridade;
    _estado = "Pendente";
  }

  public int get_id() {
    return _id;
  }

  public void set_id(int _id) {
    this._id = _id;
  }

  public String get_descricao() {
    return _descricao;
  }

  public void set_descricao(String _descricao) {
    this._descricao = _descricao;
  }

  public int get_prioridade() {
    return _prioridade;
  }

  public void set_prioridade(int _prioridade) {
    this._prioridade = _prioridade;
  }

  public String get_prioridade_nome() {
    return switch (_prioridade) {
      case 1 -> "Baixa";
      case 2 -> "Média";
      default -> "Alta";
    };
  }

  public String get_estado() {
    return _estado;
  }

  public void set_estado(String _estado) {
    this._estado = _estado;
  }
}
