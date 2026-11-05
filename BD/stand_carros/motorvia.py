"""
motorvia.py — Versão 2 da interface (Motorvia), montada em /v2.

A página é uma única vista HTML; o JavaScript (static/v2/motorvia.js) trata
das animações, modais e desenho, e fala com esta API JSON para ler e gravar.
Toda a validação e todo o SQL ficam do lado do Python (database_v2.py).

Cada resposta JSON tem a forma {"dados": ..., "sql": [...]} ou
{"erro": "...", "sql": [...]}, onde "sql" são as queries executadas.

    GET    /v2/                                 Página
    GET    /v2/api/tabelas                      Cache de veículos/clientes
    GET    /v2/api/stock                        Montra (filtros por query string)
    GET    /v2/api/veiculos/<id>
    POST   /v2/api/veiculos                     Criar veículo
    PUT    /v2/api/veiculos/<id>                Atualizar veículo
    DELETE /v2/api/veiculos/<id>
    PATCH  /v2/api/veiculos/<id>/estado         Disponível <-> Reservado
    GET    /v2/api/gestao/stock                 Stock do back-office
    GET    /v2/api/clientes                     Clientes com resumo
    POST   /v2/api/clientes
    DELETE /v2/api/clientes/<id>
    GET    /v2/api/clientes/<id>/testdrives
    GET    /v2/api/clientes/<id>/compras
    GET    /v2/api/testdrives                   (?estado=)
    POST   /v2/api/testdrives                   Agendar
    PATCH  /v2/api/testdrives/<id>              Mudar estado
    POST   /v2/api/testdrives/<id>/cancelar     Cancelamento pelo cliente
    GET    /v2/api/vendas
    POST   /v2/api/vendas                       Registar venda (transação)
    POST   /v2/api/vendas/<id>/anular           Anular venda (transação)
    GET    /v2/api/painel                       KPIs + gráficos
"""

import re
from datetime import datetime
from decimal import Decimal, InvalidOperation

import pyodbc
from flask import Blueprint, current_app, g, jsonify, render_template, request

import database_v2 as db

bp = Blueprint("v2", __name__, url_prefix="/v2")

# Mensagens amigáveis para as restrições definidas em schema.sql
MENSAGENS_RESTRICAO = {
    "UQ_Clientes_email": "Já existe um cliente com esse email.",
    "UQ_Clientes_nif": "Já existe um cliente com esse NIF.",
    "UQ_Vendas_Veiculo": "Este veículo já foi vendido.",
    "UQ_TestDrives_slot": "Já existe um test drive marcado para esse veículo a essa hora.",
    "FK_Vendas_Veiculo": "Este veículo tem uma venda associada (FK_Vendas_Veiculo). Não pode ser eliminado.",
    "FK_Vendas_Cliente": "Este cliente tem compras associadas (FK_Vendas_Cliente). Não pode ser eliminado.",
}


# ---------------------------------------------------------------------------
# Respostas e erros
# ---------------------------------------------------------------------------

def _ok(dados=None, status: int = 200):
    return jsonify(dados=dados, sql=g.get("sql_log", [])), status


def _erro(mensagem: str, status: int = 400):
    return jsonify(erro=mensagem, sql=g.get("sql_log", [])), status


@bp.errorhandler(db.ErroNegocio)
def erro_negocio(exc: db.ErroNegocio):
    return _erro(str(exc), exc.status)


@bp.errorhandler(pyodbc.IntegrityError)
def erro_integridade(exc):
    texto = str(exc)
    for restricao, mensagem in MENSAGENS_RESTRICAO.items():
        if restricao in texto:
            return _erro(mensagem, 409)
    m = re.search(r"constraint \"?'?(\w+)", texto)
    return _erro(f"Violação da restrição {m.group(1) if m else 'da base de dados'}.", 409)


@bp.errorhandler(pyodbc.Error)
def erro_bd(exc):
    current_app.logger.exception("Erro de base de dados (v2)")
    if request.path.startswith("/v2/api"):
        return _erro("Erro de base de dados: " + str(exc), 500)
    return render_template("erro.html", mensagem=str(exc)), 500


# ---------------------------------------------------------------------------
# Helpers de validação
# ---------------------------------------------------------------------------

def _int(valor) -> int | None:
    try:
        return int(valor) if valor not in (None, "") else None
    except (TypeError, ValueError):
        return None


def _decimal(valor) -> Decimal | None:
    try:
        return Decimal(str(valor).replace(",", ".")) if valor not in (None, "") else None
    except InvalidOperation:
        return None


def _texto(d: dict, chave: str) -> str:
    return str(d.get(chave) or "").strip()


def _corpo() -> dict:
    return request.get_json(silent=True) or {}


def validar_veiculo(d: dict) -> dict:
    """Mesmas regras de app.validar_veiculo, mas para JSON. Lança ErroNegocio."""
    erros = []
    v = {
        "marca": _texto(d, "marca"),
        "modelo": _texto(d, "modelo"),
        "ano": _int(d.get("ano")),
        "preco": _decimal(d.get("preco")),
        "quilometragem": _int(d.get("quilometragem")),
        "combustivel": _texto(d, "combustivel"),
        "disponivel": bool(d.get("disponivel")),
        "imagem_url": _texto(d, "imagem_url") or None,
    }
    if not v["marca"] or not v["modelo"]:
        erros.append("Marca e modelo são obrigatórios.")
    if v["ano"] is None or not 1950 <= v["ano"] <= datetime.now().year + 1:
        erros.append("Ano inválido.")
    if v["preco"] is None or v["preco"] < 0:
        erros.append("Preço inválido.")
    if v["quilometragem"] is None or v["quilometragem"] < 0:
        erros.append("Quilometragem inválida.")
    if v["combustivel"] not in db.COMBUSTIVEIS:
        erros.append("Combustível inválido.")
    if erros:
        raise db.ErroNegocio(" ".join(erros))
    return v


def validar_cliente(d: dict) -> dict:
    """Mesmas regras de app.validar_cliente, mas para JSON. Lança ErroNegocio."""
    erros = []
    c = {
        "nome": _texto(d, "nome"),
        "email": _texto(d, "email").lower(),
        "telefone": _texto(d, "telefone").replace(" ", "") or None,
        "nif": _texto(d, "nif"),
    }
    if not c["nome"]:
        erros.append("Nome é obrigatório.")
    if not re.fullmatch(r"[^@\s]+@[^@\s]+\.[^@\s]+", c["email"]):
        erros.append("Email inválido.")
    if not re.fullmatch(r"\d{9}", c["nif"]):
        erros.append("NIF deve ter 9 dígitos.")
    if c["telefone"] and not re.fullmatch(r"\+?\d{9,15}", c["telefone"]):
        erros.append("Telefone inválido.")
    if erros:
        raise db.ErroNegocio(" ".join(erros))
    return c


# ---------------------------------------------------------------------------
# Página
# ---------------------------------------------------------------------------

@bp.route("/")
def index():
    return render_template(
        "v2/index.html",
        arranque={
            "tabelas": db.carregar_tabelas(),
            "enum": {
                "combustivel": db.COMBUSTIVEIS,
                "estadoVeiculo": db.ESTADOS_VEICULO,
                "estadoTestdrive": db.ESTADOS_TESTDRIVE,
            },
        },
    )


@bp.get("/api/tabelas")
def tabelas():
    return _ok(db.carregar_tabelas())


# ---------------------------------------------------------------------------
# Veículos
# ---------------------------------------------------------------------------

@bp.get("/api/stock")
def stock():
    a = request.args
    return _ok(db.pesquisar_stock({
        "marca": a.get("marca", ""),
        "combustivel": a.get("combustivel", ""),
        "preco_max": _decimal(a.get("preco_max")),
        "ano_min": _int(a.get("ano_min")),
        "texto": a.get("texto", "").strip(),
        "ordem": a.get("ordem", "recentes"),
    }))


@bp.get("/api/veiculos/<int:veiculo_id>")
def veiculo(veiculo_id: int):
    v = db.obter_veiculo(veiculo_id)
    if v is None:
        return _erro("Veículo inexistente.", 404)
    return _ok(v)


@bp.post("/api/veiculos")
def criar_veiculo():
    return _ok({"id": db.criar_veiculo(validar_veiculo(_corpo()))}, 201)


@bp.put("/api/veiculos/<int:veiculo_id>")
def atualizar_veiculo(veiculo_id: int):
    db.atualizar_veiculo(veiculo_id, validar_veiculo(_corpo()))
    return _ok()


@bp.delete("/api/veiculos/<int:veiculo_id>")
def apagar_veiculo(veiculo_id: int):
    db.apagar_veiculo(veiculo_id)
    return _ok()


@bp.patch("/api/veiculos/<int:veiculo_id>/estado")
def mudar_estado_veiculo(veiculo_id: int):
    estado = _corpo().get("estado")
    if estado not in ("Disponível", "Reservado"):
        return _erro("Estado inválido. Para marcar como vendido registe uma venda.")
    db.mudar_disponibilidade(veiculo_id, estado == "Disponível")
    return _ok()


@bp.get("/api/gestao/stock")
def gestao_stock():
    estado = request.args.get("estado", "")
    if estado and estado not in db.ESTADOS_VEICULO:
        return _erro("Estado inválido.")
    return _ok(db.listar_stock({"estado": estado, "texto": request.args.get("texto", "").strip()}))


# ---------------------------------------------------------------------------
# Clientes
# ---------------------------------------------------------------------------

@bp.get("/api/clientes")
def clientes():
    return _ok(db.listar_clientes())


@bp.post("/api/clientes")
def criar_cliente():
    return _ok({"id": db.criar_cliente(validar_cliente(_corpo()))}, 201)


@bp.delete("/api/clientes/<int:cliente_id>")
def apagar_cliente(cliente_id: int):
    db.apagar_cliente(cliente_id)
    return _ok()


@bp.get("/api/clientes/<int:cliente_id>/testdrives")
def testdrives_cliente(cliente_id: int):
    return _ok(db.testdrives_cliente(cliente_id))


@bp.get("/api/clientes/<int:cliente_id>/compras")
def compras_cliente(cliente_id: int):
    return _ok(db.compras_cliente(cliente_id))


# ---------------------------------------------------------------------------
# Test drives
# ---------------------------------------------------------------------------

@bp.get("/api/testdrives")
def testdrives():
    estado = request.args.get("estado", "")
    if estado and estado not in db.ESTADOS_TESTDRIVE:
        return _erro("Estado inválido.")
    return _ok(db.listar_testdrives(estado or None))


@bp.post("/api/testdrives")
def agendar_testdrive():
    d = _corpo()
    cliente_id, veiculo_id = _int(d.get("cliente_id")), _int(d.get("veiculo_id"))
    if not cliente_id or not veiculo_id:
        return _erro("Cliente e veículo são obrigatórios.")

    # input type="datetime-local" → 'YYYY-MM-DDTHH:MM'
    try:
        data_hora = datetime.fromisoformat(_texto(d, "data_hora"))
    except ValueError:
        return _erro("Data/hora inválida.")
    if data_hora <= datetime.now():
        return _erro("A data do test drive tem de ser no futuro.")

    v = db.obter_veiculo(veiculo_id)
    if v is None:
        return _erro("Veículo inexistente.", 404)
    if v["estado"] != "Disponível":
        return _erro("Este veículo já não está disponível para test drive.")

    novo = db.criar_testdrive(cliente_id, veiculo_id, data_hora, _texto(d, "observacoes") or None)
    return _ok({"id": novo}, 201)


@bp.patch("/api/testdrives/<int:testdrive_id>")
def mudar_estado_testdrive(testdrive_id: int):
    estado = _corpo().get("estado")
    if estado not in db.ESTADOS_TESTDRIVE:
        return _erro("Estado inválido.")
    db.atualizar_estado_testdrive(testdrive_id, estado)
    return _ok()


@bp.post("/api/testdrives/<int:testdrive_id>/cancelar")
def cancelar_testdrive(testdrive_id: int):
    cliente_id = _int(_corpo().get("cliente_id"))
    if not cliente_id:
        return _erro("Cliente em falta.")
    db.cancelar_testdrive_cliente(testdrive_id, cliente_id)
    return _ok()


# ---------------------------------------------------------------------------
# Vendas
# ---------------------------------------------------------------------------

@bp.get("/api/vendas")
def vendas():
    return _ok(db.listar_vendas())


@bp.post("/api/vendas")
def registar_venda():
    d = _corpo()
    cliente_id, veiculo_id = _int(d.get("cliente_id")), _int(d.get("veiculo_id"))
    preco_final = _decimal(d.get("preco_final"))
    if not cliente_id or not veiculo_id:
        return _erro("Selecione cliente e veículo.")
    if preco_final is not None and preco_final < 0:
        return _erro("Preço final inválido.")
    return _ok({"id": db.registar_venda(cliente_id, veiculo_id, preco_final)}, 201)


@bp.post("/api/vendas/<int:venda_id>/anular")
def anular_venda(venda_id: int):
    db.anular_venda(venda_id)
    return _ok()


# ---------------------------------------------------------------------------
# Painel
# ---------------------------------------------------------------------------

@bp.get("/api/painel")
def painel():
    return _ok({
        "kpis": db.kpis(),
        "por_marca": db.vendas_por_marca(),
        "por_combustivel": db.stock_por_combustivel(),
        "pendentes": db.listar_testdrives("Pendente"),
    })
