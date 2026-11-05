"""
app.py — Aplicação Flask do Stand Automóvel.

Rotas públicas:
    GET  /                          Listagem de veículos com filtros
    GET  /veiculo/<id>              Ficha técnica + formulário de test drive
    POST /veiculo/<id>/testdrive    Agendar test drive

Rotas de administração (CRUD):
    GET  /admin                     Painel com veículos, clientes, vendas e test drives
    POST /admin/veiculos[/<id>]     Criar / atualizar veículo
    POST /admin/veiculos/<id>/apagar
    POST /admin/clientes[/<id>]     Criar / atualizar cliente
    POST /admin/clientes/<id>/apagar
    POST /admin/vendas              Registar venda (transação)
    POST /admin/vendas/<id>/anular  Anular venda (transação)
    POST /admin/testdrives/<id>/estado

Versão 2 (interface Motorvia): ver motorvia.py, montada em /v2.
"""

import os
import re
from datetime import datetime
from decimal import Decimal, InvalidOperation

import pyodbc
from dotenv import load_dotenv
from flask import Flask, abort, flash, redirect, render_template, request, url_for

load_dotenv()  # carrega variáveis do ficheiro .env antes de importar a camada de dados

import database as db  # noqa: E402
from motorvia import bp as motorvia_bp  # noqa: E402

app = Flask(__name__)
app.config["SECRET_KEY"] = os.getenv("FLASK_SECRET_KEY", "dev-only-secret")

# Versão 2 da interface (Motorvia) em /v2 — usa as mesmas tabelas
app.register_blueprint(motorvia_bp)


# ---------------------------------------------------------------------------
# Filtros Jinja2 (formatação PT)
# ---------------------------------------------------------------------------


@app.template_filter("euro")
def formatar_euro(valor) -> str:
    """25000.5 -> '25 000,50 €'"""
    if valor is None:
        return "—"
    return f"{valor:,.2f} €".replace(",", " ").replace(".", ",")


@app.template_filter("km")
def formatar_km(valor) -> str:
    """84500 -> '84 500 km'"""
    return f"{valor:,} km".replace(",", " ")


@app.template_filter("data_hora")
def formatar_data_hora(valor) -> str:
    return valor.strftime("%d/%m/%Y %H:%M") if valor else "—"


@app.context_processor
def injetar_constantes():
    """Disponibiliza listas fixas em todos os templates."""
    return {"COMBUSTIVEIS": db.COMBUSTIVEIS, "ESTADOS_TESTDRIVE": db.ESTADOS_TESTDRIVE}


# ---------------------------------------------------------------------------
# Helpers de validação de formulários
# ---------------------------------------------------------------------------


def _int_ou_none(valor: str | None) -> int | None:
    try:
        return int(valor) if valor not in (None, "") else None
    except ValueError:
        return None


def _decimal_ou_none(valor: str | None) -> Decimal | None:
    try:
        return Decimal(valor.replace(",", ".")) if valor else None
    except InvalidOperation:
        return None


def validar_veiculo(form) -> tuple[dict, list[str]]:
    """Lê e valida os campos do formulário de veículo. Devolve (dados, erros)."""
    erros = []
    d = {
        "marca": form.get("marca", "").strip(),
        "modelo": form.get("modelo", "").strip(),
        "ano": _int_ou_none(form.get("ano")),
        "preco": _decimal_ou_none(form.get("preco")),
        "quilometragem": _int_ou_none(form.get("quilometragem")),
        "combustivel": form.get("combustivel", ""),
        "disponivel": 1 if form.get("disponivel") else 0,
        "imagem_url": form.get("imagem_url", "").strip() or None,
    }
    if not d["marca"] or not d["modelo"]:
        erros.append("Marca e modelo são obrigatórios.")
    if d["ano"] is None or not 1950 <= d["ano"] <= datetime.now().year + 1:
        erros.append("Ano inválido.")
    if d["preco"] is None or d["preco"] < 0:
        erros.append("Preço inválido.")
    if d["quilometragem"] is None or d["quilometragem"] < 0:
        erros.append("Quilometragem inválida.")
    if d["combustivel"] not in db.COMBUSTIVEIS:
        erros.append("Combustível inválido.")
    return d, erros


def validar_cliente(form) -> tuple[dict, list[str]]:
    """Lê e valida os campos de cliente (usado no admin e no test drive)."""
    erros = []
    d = {
        "nome": form.get("nome", "").strip(),
        "email": form.get("email", "").strip().lower(),
        "telefone": form.get("telefone", "").strip() or None,
        "nif": form.get("nif", "").strip(),
    }
    if not d["nome"]:
        erros.append("Nome é obrigatório.")
    if not re.fullmatch(r"[^@\s]+@[^@\s]+\.[^@\s]+", d["email"]):
        erros.append("Email inválido.")
    if not re.fullmatch(r"\d{9}", d["nif"]):
        erros.append("NIF deve ter 9 dígitos.")
    if d["telefone"] and not re.fullmatch(r"\+?\d{9,15}", d["telefone"]):
        erros.append("Telefone inválido.")
    return d, erros


def _flash_erros(erros: list[str]) -> None:
    for e in erros:
        flash(e, "erro")


# ---------------------------------------------------------------------------
# Tratamento global de erros de base de dados
# ---------------------------------------------------------------------------


@app.errorhandler(pyodbc.Error)
def erro_bd(exc):
    """Qualquer erro pyodbc não tratado (ex.: servidor em baixo) mostra página amigável."""
    app.logger.exception("Erro de base de dados")
    return render_template("erro.html", mensagem=str(exc)), 500


# ---------------------------------------------------------------------------
# Rotas públicas
# ---------------------------------------------------------------------------


@app.route("/")
def index():
    """Listagem de veículos com filtros via query string (GET)."""
    filtros = {
        "marca": request.args.get("marca", ""),
        "combustivel": request.args.get("combustivel", ""),
        "preco_max": _decimal_ou_none(request.args.get("preco_max")),
        "ano_min": _int_ou_none(request.args.get("ano_min")),
        "km_max": _int_ou_none(request.args.get("km_max")),
        "apenas_disponiveis": request.args.get("apenas_disponiveis") == "1",
        "ordem": request.args.get("ordem", "recentes"),
    }
    return render_template(
        "index.html",
        veiculos=db.listar_veiculos(filtros),
        marcas=db.listar_marcas(),
        filtros=filtros,
    )


@app.route("/veiculo/<int:veiculo_id>")
def detalhe(veiculo_id: int):
    veiculo = db.obter_veiculo(veiculo_id)
    if veiculo is None:
        abort(404)
    return render_template("detalhe.html", veiculo=veiculo, form={})


@app.route("/veiculo/<int:veiculo_id>/testdrive", methods=["POST"])
def agendar_testdrive(veiculo_id: int):
    veiculo = db.obter_veiculo(veiculo_id)
    if veiculo is None:
        abort(404)

    cliente, erros = validar_cliente(request.form)

    # Validação da data/hora (input type="datetime-local" → 'YYYY-MM-DDTHH:MM')
    try:
        data_hora = datetime.fromisoformat(request.form.get("data_hora", ""))
        if data_hora <= datetime.now():
            erros.append("A data do test drive tem de ser no futuro.")
    except ValueError:
        erros.append("Data/hora inválida.")

    if not veiculo["disponivel"]:
        erros.append("Este veículo já não está disponível.")

    if erros:
        _flash_erros(erros)
        # Volta a mostrar o formulário com os valores preenchidos
        return render_template("detalhe.html", veiculo=veiculo, form=request.form), 400

    try:
        cliente_id = db.obter_ou_criar_cliente(cliente)
        db.criar_testdrive(
            cliente_id,
            veiculo_id,
            data_hora,
            request.form.get("observacoes", "").strip() or None,
        )
    except pyodbc.IntegrityError:
        flash(
            "Já existe um test drive marcado para esse horário. Escolha outro.", "erro"
        )
        return render_template("detalhe.html", veiculo=veiculo, form=request.form), 409

    flash(
        "Test drive agendado com sucesso! Entraremos em contacto para confirmar.",
        "sucesso",
    )
    return redirect(url_for("detalhe", veiculo_id=veiculo_id))


# ---------------------------------------------------------------------------
# Administração
# ---------------------------------------------------------------------------


@app.route("/admin")
def admin():
    """
    Painel de administração. Os parâmetros ?editar_veiculo=<id> e
    ?editar_cliente=<id> pré-preenchem os formulários para edição.
    """
    editar_veiculo = _int_ou_none(request.args.get("editar_veiculo"))
    editar_cliente = _int_ou_none(request.args.get("editar_cliente"))
    return render_template(
        "admin.html",
        veiculos=db.listar_veiculos(),
        clientes=db.listar_clientes(),
        vendas=db.listar_vendas(),
        testdrives=db.listar_testdrives(),
        veiculos_disponiveis=db.listar_veiculos({"apenas_disponiveis": True}),
        veiculo_edit=db.obter_veiculo(editar_veiculo) if editar_veiculo else None,
        cliente_edit=db.obter_cliente(editar_cliente) if editar_cliente else None,
    )


# --- Veículos ---------------------------------------------------------------


@app.route("/admin/veiculos", methods=["POST"])
@app.route("/admin/veiculos/<int:veiculo_id>", methods=["POST"])
def guardar_veiculo(veiculo_id: int | None = None):
    """Cria (sem id) ou atualiza (com id) um veículo."""
    dados, erros = validar_veiculo(request.form)
    if erros:
        _flash_erros(erros)
        return redirect(url_for("admin", editar_veiculo=veiculo_id, _anchor="veiculos"))

    if veiculo_id:
        db.atualizar_veiculo(veiculo_id, dados)
        flash("Veículo atualizado.", "sucesso")
    else:
        db.criar_veiculo(dados)
        flash("Veículo criado.", "sucesso")
    return redirect(url_for("admin", _anchor="veiculos"))


@app.route("/admin/veiculos/<int:veiculo_id>/apagar", methods=["POST"])
def remover_veiculo(veiculo_id: int):
    try:
        db.apagar_veiculo(veiculo_id)
        flash("Veículo removido.", "sucesso")
    except pyodbc.IntegrityError:
        flash("Não é possível remover: o veículo tem uma venda associada.", "erro")
    return redirect(url_for("admin", _anchor="veiculos"))


# --- Clientes ---------------------------------------------------------------


@app.route("/admin/clientes", methods=["POST"])
@app.route("/admin/clientes/<int:cliente_id>", methods=["POST"])
def guardar_cliente(cliente_id: int | None = None):
    dados, erros = validar_cliente(request.form)
    if erros:
        _flash_erros(erros)
        return redirect(url_for("admin", editar_cliente=cliente_id, _anchor="clientes"))

    try:
        if cliente_id:
            db.atualizar_cliente(cliente_id, dados)
            flash("Cliente atualizado.", "sucesso")
        else:
            db.criar_cliente(dados)
            flash("Cliente criado.", "sucesso")
    except pyodbc.IntegrityError:
        # Violação de UQ_Clientes_email ou UQ_Clientes_nif
        flash("Já existe um cliente com esse email ou NIF.", "erro")
    return redirect(url_for("admin", _anchor="clientes"))


@app.route("/admin/clientes/<int:cliente_id>/apagar", methods=["POST"])
def remover_cliente(cliente_id: int):
    try:
        db.apagar_cliente(cliente_id)
        flash("Cliente removido.", "sucesso")
    except pyodbc.IntegrityError:
        flash("Não é possível remover: o cliente tem vendas associadas.", "erro")
    return redirect(url_for("admin", _anchor="clientes"))


# --- Vendas -----------------------------------------------------------------


@app.route("/admin/vendas", methods=["POST"])
def nova_venda():
    cliente_id = _int_ou_none(request.form.get("cliente_id"))
    veiculo_id = _int_ou_none(request.form.get("veiculo_id"))
    preco_final = _decimal_ou_none(request.form.get("preco_final"))

    if not cliente_id or not veiculo_id:
        flash("Selecione cliente e veículo.", "erro")
    else:
        try:
            db.registar_venda(cliente_id, veiculo_id, preco_final)
            flash("Venda registada.", "sucesso")
        except (ValueError, pyodbc.IntegrityError) as exc:
            flash(f"Não foi possível registar a venda: {exc}", "erro")
    return redirect(url_for("admin", _anchor="vendas"))


@app.route("/admin/vendas/<int:venda_id>/anular", methods=["POST"])
def cancelar_venda(venda_id: int):
    try:
        db.anular_venda(venda_id)
        flash("Venda anulada; veículo novamente disponível.", "sucesso")
    except ValueError as exc:
        flash(str(exc), "erro")
    return redirect(url_for("admin", _anchor="vendas"))


# --- Test drives ------------------------------------------------------------


@app.route("/admin/testdrives/<int:testdrive_id>/estado", methods=["POST"])
def mudar_estado_testdrive(testdrive_id: int):
    estado = request.form.get("estado")
    if estado not in db.ESTADOS_TESTDRIVE:
        flash("Estado inválido.", "erro")
    else:
        db.atualizar_estado_testdrive(testdrive_id, estado)
        flash("Estado do test drive atualizado.", "sucesso")
    return redirect(url_for("admin", _anchor="testdrives"))


if __name__ == "__main__":
    app.run(debug=True)
