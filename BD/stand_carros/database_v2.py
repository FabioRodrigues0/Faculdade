"""
database_v2.py — Camada de acesso a dados da versão 2 (interface Motorvia).

Usa as MESMAS tabelas e dados da versão 1 (dbo.Veiculos, dbo.Clientes,
dbo.Vendas, dbo.TestDrives) — não altera o schema.

Diferença em relação a database.py: cada query executada fica registada em
`flask.g.sql_log`, para a interface mostrar na "gaveta SQL" o SQL real que
correu no servidor (com `?` e a lista de parâmetros, tal como o pyodbc envia).
"""

from contextlib import contextmanager
from datetime import date, datetime
from decimal import Decimal
from textwrap import dedent

from flask import g, has_app_context

from database import COMBUSTIVEIS, ESTADOS_TESTDRIVE, get_connection  # noqa: F401

# Estado "visível" de um veículo, derivado das colunas existentes:
#   tem venda          -> Vendido
#   disponivel = 1     -> Disponível
#   disponivel = 0     -> Reservado
ESTADOS_VEICULO = ("Disponível", "Reservado", "Vendido")
ESTADO_SQL = """CASE WHEN EXISTS (SELECT 1 FROM dbo.Vendas AS s WHERE s.veiculo_id = v.id) THEN N'Vendido'
                 WHEN v.disponivel = 1 THEN N'Disponível'
                 ELSE N'Reservado' END"""

# Whitelist de ordenações (o utilizador escolhe a chave, nunca o SQL)
ORDENACOES = {
    "recentes": "v.id DESC",
    "preco_asc": "v.preco ASC",
    "preco_desc": "v.preco DESC",
    "km_asc": "v.quilometragem ASC",
    "ano_desc": "v.ano DESC",
}


E_SQL = "\n   AND "  # separador das condições de WHERE construídos dinamicamente


class ErroNegocio(Exception):
    """Erro de regra de negócio, mostrado ao utilizador tal como está."""

    def __init__(self, mensagem: str, status: int = 400):
        super().__init__(mensagem)
        self.status = status


# ---------------------------------------------------------------------------
# Registo de SQL + helpers
# ---------------------------------------------------------------------------

def _literal(p) -> str:
    if p is None:
        return "NULL"
    if isinstance(p, bool):
        return "1" if p else "0"
    if isinstance(p, (int, float, Decimal)):
        return str(p)
    return "N'" + str(p).replace("'", "''") + "'"


def _registar(sql: str, params: tuple = ()) -> None:
    if not has_app_context():
        return
    texto = dedent(sql).strip()
    if params:
        texto += "\n-- parâmetros: " + ", ".join(_literal(p) for p in params)
    g.setdefault("sql_log", []).append(texto)


def _valor(v):
    """Converte tipos do pyodbc em valores serializáveis em JSON."""
    if isinstance(v, Decimal):
        return float(v)
    if isinstance(v, datetime):
        return v.strftime("%Y-%m-%d %H:%M")
    if isinstance(v, date):
        return v.isoformat()
    return v


def _executar(cur, sql: str, params: tuple = (), registar: bool = True):
    if registar:
        _registar(sql, params)
    cur.execute(sql, params)


def _linhas(cur) -> list[dict]:
    colunas = [c[0] for c in cur.description]
    return [{c: _valor(v) for c, v in zip(colunas, row)} for row in cur.fetchall()]


def fetch_all(sql: str, params: tuple = (), registar: bool = True) -> list[dict]:
    with get_connection() as conn:
        cur = conn.cursor()
        _executar(cur, sql, params, registar)
        return _linhas(cur)


def fetch_one(sql: str, params: tuple = ()) -> dict | None:
    rows = fetch_all(sql, params)
    return rows[0] if rows else None


def execute(sql: str, params: tuple = ()) -> int:
    with get_connection() as conn:
        cur = conn.cursor()
        _executar(cur, sql, params)
        return cur.rowcount


def insert(sql: str, params: tuple = ()) -> int:
    """INSERT com `OUTPUT INSERTED.id`; devolve o id gerado."""
    with get_connection() as conn:
        cur = conn.cursor()
        _executar(cur, sql, params)
        return int(cur.fetchone()[0])


@contextmanager
def transacao():
    """Cursor numa única transação; regista BEGIN/COMMIT/ROLLBACK na gaveta SQL."""
    _registar("BEGIN TRANSACTION;")
    try:
        with get_connection() as conn:
            yield conn.cursor()
    except Exception:
        _registar("ROLLBACK;")
        raise
    _registar("COMMIT;")


# ---------------------------------------------------------------------------
# Dados de arranque (cache da interface; não aparece na gaveta SQL)
# ---------------------------------------------------------------------------

def carregar_tabelas() -> dict:
    return {
        "veiculos": fetch_all(f"SELECT v.*, {ESTADO_SQL} AS estado FROM dbo.Veiculos AS v ORDER BY v.id", registar=False),
        "clientes": fetch_all("SELECT * FROM dbo.Clientes ORDER BY nome", registar=False),
        "testdrives_pendentes": fetch_all(
            "SELECT COUNT(*) AS n FROM dbo.TestDrives WHERE estado = N'Pendente'", registar=False
        )[0]["n"],
    }


# ---------------------------------------------------------------------------
# Veículos
# ---------------------------------------------------------------------------

def pesquisar_stock(f: dict) -> list[dict]:
    """Montra pública: tudo o que não foi vendido, com filtros opcionais."""
    where = ["NOT EXISTS (SELECT 1 FROM dbo.Vendas AS s WHERE s.veiculo_id = v.id)"]
    params = []
    if f.get("marca"):
        where.append("v.marca = ?")
        params.append(f["marca"])
    if f.get("combustivel"):
        where.append("v.combustivel = ?")
        params.append(f["combustivel"])
    if f.get("preco_max") is not None:
        where.append("v.preco <= ?")
        params.append(f["preco_max"])
    if f.get("ano_min") is not None:
        where.append("v.ano >= ?")
        params.append(f["ano_min"])
    if f.get("texto"):
        where.append("CONCAT(v.marca, N' ', v.modelo) LIKE ?")
        params.append(f"%{f['texto']}%")
    ordem = ORDENACOES.get(f.get("ordem"), ORDENACOES["recentes"])
    sql = (f"SELECT v.*, {ESTADO_SQL} AS estado\n  FROM dbo.Veiculos AS v"
           f"\n WHERE {E_SQL.join(where)}\n ORDER BY {ordem}")
    return fetch_all(sql, tuple(params))


def obter_veiculo(veiculo_id: int) -> dict | None:
    return fetch_one(
        f"SELECT v.*, {ESTADO_SQL} AS estado FROM dbo.Veiculos AS v WHERE v.id = ?",
        (veiculo_id,),
    )


def listar_stock(f: dict) -> list[dict]:
    """Back-office: todos os veículos, com estado derivado e filtros."""
    where, params = [], []
    if f.get("estado"):
        where.append(f"({ESTADO_SQL}) = ?")
        params.append(f["estado"])
    if f.get("texto"):
        where.append("CONCAT(v.marca, N' ', v.modelo) LIKE ?")
        params.append(f"%{f['texto']}%")
    sql = f"SELECT v.*, {ESTADO_SQL} AS estado\n  FROM dbo.Veiculos AS v"
    if where:
        sql += "\n WHERE " + E_SQL.join(where)
    sql += "\n ORDER BY v.id DESC"
    return fetch_all(sql, tuple(params))


def criar_veiculo(d: dict) -> int:
    return insert(
        """
        INSERT INTO dbo.Veiculos
            (marca, modelo, ano, preco, quilometragem, combustivel, disponivel, imagem_url)
        OUTPUT INSERTED.id
        VALUES (?, ?, ?, ?, ?, ?, ?, ?)
        """,
        (d["marca"], d["modelo"], d["ano"], d["preco"], d["quilometragem"],
         d["combustivel"], d["disponivel"], d["imagem_url"]),
    )


def atualizar_veiculo(veiculo_id: int, d: dict) -> None:
    n = execute(
        """
        UPDATE dbo.Veiculos
           SET marca = ?, modelo = ?, ano = ?, preco = ?, quilometragem = ?,
               combustivel = ?, disponivel = ?, imagem_url = ?
         WHERE id = ?
        """,
        (d["marca"], d["modelo"], d["ano"], d["preco"], d["quilometragem"],
         d["combustivel"], d["disponivel"], d["imagem_url"], veiculo_id),
    )
    if n == 0:
        raise ErroNegocio("Veículo inexistente.", 404)


def mudar_disponibilidade(veiculo_id: int, disponivel: bool) -> None:
    """Disponível <-> Reservado. Um veículo vendido não pode mudar de estado."""
    n = execute(
        """
        UPDATE dbo.Veiculos SET disponivel = ?
         WHERE id = ?
           AND NOT EXISTS (SELECT 1 FROM dbo.Vendas WHERE veiculo_id = ?)
        """,
        (disponivel, veiculo_id, veiculo_id),
    )
    if n == 0:
        raise ErroNegocio("Veículo inexistente ou já vendido.")


def apagar_veiculo(veiculo_id: int) -> None:
    """Test drives apagados em cascata; venda associada -> IntegrityError (FK_Vendas_Veiculo)."""
    execute("DELETE FROM dbo.Veiculos WHERE id = ?", (veiculo_id,))


# ---------------------------------------------------------------------------
# Clientes
# ---------------------------------------------------------------------------

def listar_clientes() -> list[dict]:
    return fetch_all(
        """
        SELECT c.*,
               (SELECT COUNT(*) FROM dbo.TestDrives AS t WHERE t.cliente_id = c.id) AS n_testdrives,
               (SELECT COUNT(*) FROM dbo.Vendas AS s WHERE s.cliente_id = c.id) AS n_compras,
               (SELECT COALESCE(SUM(s.preco_final), 0) FROM dbo.Vendas AS s WHERE s.cliente_id = c.id) AS total_gasto
          FROM dbo.Clientes AS c
         ORDER BY c.nome
        """
    )


def criar_cliente(d: dict) -> int:
    return insert(
        """
        INSERT INTO dbo.Clientes (nome, email, telefone, nif)
        OUTPUT INSERTED.id
        VALUES (?, ?, ?, ?)
        """,
        (d["nome"], d["email"], d["telefone"], d["nif"]),
    )


def apagar_cliente(cliente_id: int) -> None:
    """Falha com IntegrityError (FK_Vendas_Cliente) se o cliente tiver compras."""
    execute("DELETE FROM dbo.Clientes WHERE id = ?", (cliente_id,))


def compras_cliente(cliente_id: int) -> list[dict]:
    return fetch_all(
        """
        SELECT s.id, s.data_venda, s.preco_final,
               v.id AS veiculo_id, v.marca, v.modelo, v.ano, v.quilometragem,
               v.combustivel, v.imagem_url
          FROM dbo.Vendas   AS s
          JOIN dbo.Veiculos AS v ON v.id = s.veiculo_id
         WHERE s.cliente_id = ?
         ORDER BY s.data_venda DESC
        """,
        (cliente_id,),
    )


# ---------------------------------------------------------------------------
# Test drives
# ---------------------------------------------------------------------------

_SELECT_TESTDRIVES = """
        SELECT t.id, t.cliente_id, t.veiculo_id, t.data_hora, t.estado, t.observacoes,
               c.nome AS cliente_nome, c.telefone AS cliente_telefone,
               v.marca, v.modelo
          FROM dbo.TestDrives AS t
          JOIN dbo.Clientes   AS c ON c.id = t.cliente_id
          JOIN dbo.Veiculos   AS v ON v.id = t.veiculo_id
"""


def listar_testdrives(estado: str | None = None) -> list[dict]:
    if estado:
        return fetch_all(_SELECT_TESTDRIVES + " WHERE t.estado = ?\n ORDER BY t.data_hora", (estado,))
    return fetch_all(_SELECT_TESTDRIVES + " ORDER BY t.data_hora DESC")


def testdrives_cliente(cliente_id: int) -> list[dict]:
    return fetch_all(_SELECT_TESTDRIVES + " WHERE t.cliente_id = ?\n ORDER BY t.data_hora DESC", (cliente_id,))


def criar_testdrive(cliente_id: int, veiculo_id: int, data_hora: datetime, observacoes: str | None) -> int:
    """UQ_TestDrives_slot impede duas marcações do mesmo carro à mesma hora."""
    return insert(
        """
        INSERT INTO dbo.TestDrives (cliente_id, veiculo_id, data_hora, observacoes)
        OUTPUT INSERTED.id
        VALUES (?, ?, ?, ?)
        """,
        (cliente_id, veiculo_id, data_hora, observacoes),
    )


def atualizar_estado_testdrive(testdrive_id: int, estado: str) -> None:
    execute("UPDATE dbo.TestDrives SET estado = ? WHERE id = ?", (estado, testdrive_id))


def cancelar_testdrive_cliente(testdrive_id: int, cliente_id: int) -> None:
    """O cliente só pode cancelar os seus próprios test drives ainda pendentes."""
    n = execute(
        """
        UPDATE dbo.TestDrives SET estado = N'Cancelado'
         WHERE id = ? AND cliente_id = ? AND estado = N'Pendente'
        """,
        (testdrive_id, cliente_id),
    )
    if n == 0:
        raise ErroNegocio("Só é possível cancelar test drives pendentes.")


# ---------------------------------------------------------------------------
# Vendas
# ---------------------------------------------------------------------------

def listar_vendas() -> list[dict]:
    return fetch_all(
        """
        SELECT s.id, s.data_venda, s.preco_final,
               c.nome AS cliente_nome, c.nif AS cliente_nif,
               v.id AS veiculo_id, v.marca, v.modelo, v.ano, v.preco AS preco_anunciado
          FROM dbo.Vendas   AS s
          JOIN dbo.Clientes AS c ON c.id = s.cliente_id
          JOIN dbo.Veiculos AS v ON v.id = s.veiculo_id
         ORDER BY s.data_venda DESC
        """
    )


def registar_venda(cliente_id: int, veiculo_id: int, preco_final: Decimal | None) -> int:
    """
    Numa única transação:
      1. bloqueia o veículo (UPDLOCK) e confirma que não foi vendido;
      2. marca-o como indisponível;
      3. insere a venda (preço de tabela se preco_final for None).
    """
    with transacao() as cur:
        _executar(
            cur,
            """
            SELECT v.preco FROM dbo.Veiculos AS v WITH (UPDLOCK)
             WHERE v.id = ?
               AND NOT EXISTS (SELECT 1 FROM dbo.Vendas AS s WHERE s.veiculo_id = v.id)
            """,
            (veiculo_id,),
        )
        row = cur.fetchone()
        if row is None:
            raise ErroNegocio("O veículo não existe ou já foi vendido.")
        _executar(cur, "UPDATE dbo.Veiculos SET disponivel = 0 WHERE id = ?", (veiculo_id,))
        _executar(
            cur,
            """
            INSERT INTO dbo.Vendas (cliente_id, veiculo_id, preco_final)
            OUTPUT INSERTED.id
            VALUES (?, ?, ?)
            """,
            (cliente_id, veiculo_id, preco_final if preco_final is not None else row.preco),
        )
        return int(cur.fetchone()[0])


def anular_venda(venda_id: int) -> None:
    """Remove a venda e volta a pôr o veículo disponível (transação)."""
    with transacao() as cur:
        _executar(cur, "SELECT veiculo_id FROM dbo.Vendas WHERE id = ?", (venda_id,))
        row = cur.fetchone()
        if row is None:
            raise ErroNegocio("Venda inexistente.", 404)
        _executar(cur, "DELETE FROM dbo.Vendas WHERE id = ?", (venda_id,))
        _executar(cur, "UPDATE dbo.Veiculos SET disponivel = 1 WHERE id = ?", (row.veiculo_id,))


# ---------------------------------------------------------------------------
# Painel
# ---------------------------------------------------------------------------

def kpis() -> dict:
    return fetch_one(
        """
        SELECT
          (SELECT COUNT(*) FROM dbo.Veiculos AS v
            WHERE NOT EXISTS (SELECT 1 FROM dbo.Vendas AS s WHERE s.veiculo_id = v.id)) AS em_stock,
          (SELECT COALESCE(SUM(v.preco), 0) FROM dbo.Veiculos AS v
            WHERE NOT EXISTS (SELECT 1 FROM dbo.Vendas AS s WHERE s.veiculo_id = v.id)) AS valor_stock,
          (SELECT COUNT(*) FROM dbo.TestDrives WHERE estado = N'Pendente') AS pendentes,
          (SELECT COUNT(*) FROM dbo.Vendas
            WHERE YEAR(data_venda) = YEAR(GETDATE())
              AND MONTH(data_venda) = MONTH(GETDATE())) AS vendas_mes
        """
    )


def vendas_por_marca() -> list[dict]:
    return fetch_all(
        """
        SELECT v.marca, COUNT(*) AS n_vendas, SUM(s.preco_final) AS total_vendido
          FROM dbo.Vendas   AS s
          JOIN dbo.Veiculos AS v ON v.id = s.veiculo_id
         GROUP BY v.marca
         ORDER BY total_vendido DESC
        """
    )


def stock_por_combustivel() -> list[dict]:
    return fetch_all(
        """
        SELECT v.combustivel, COUNT(*) AS n
          FROM dbo.Veiculos AS v
         WHERE NOT EXISTS (SELECT 1 FROM dbo.Vendas AS s WHERE s.veiculo_id = v.id)
         GROUP BY v.combustivel
         ORDER BY n DESC
        """
    )
