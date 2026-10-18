"""
database.py — Camada de acesso a dados do Stand Automóvel.

Responsabilidades:
  * Construir a connection string do SQL Server a partir de variáveis de ambiente.
  * Disponibilizar helpers genéricos (fetch_all, fetch_one, execute, insert).
  * Expor funções de repositório por entidade (Veiculos, Clientes, Vendas, TestDrives).

Todas as queries usam parâmetros (`?`) do pyodbc, nunca concatenação de strings
com valores do utilizador — isto previne SQL Injection.
"""

import os
from contextlib import contextmanager
from decimal import Decimal

import pyodbc

# Valores aceites pela CHECK constraint CK_Veiculos_comb (ver schema.sql)
COMBUSTIVEIS = ("Gasolina", "Gasóleo", "Híbrido", "Elétrico", "GPL")

# Valores aceites pela CHECK constraint CK_TestDrives_estado
ESTADOS_TESTDRIVE = ("Pendente", "Confirmado", "Realizado", "Cancelado")


# ---------------------------------------------------------------------------
# Ligação
# ---------------------------------------------------------------------------

def _connection_string() -> str:
    """Monta a connection string ODBC a partir das variáveis de ambiente."""
    driver = os.getenv("DB_DRIVER", "ODBC Driver 18 for SQL Server")
    server = os.getenv("DB_SERVER", "localhost,1433")
    database = os.getenv("DB_NAME", "StandCarros")
    user = os.getenv("DB_USER")
    password = os.getenv("DB_PASSWORD", "")

    parts = [
        f"DRIVER={{{driver}}}",
        f"SERVER={server}",
        f"DATABASE={database}",
        # Em desenvolvimento local o certificado do servidor é self-signed
        "TrustServerCertificate=yes",
    ]
    if user:
        parts += [f"UID={user}", f"PWD={password}"]
    else:
        parts.append("Trusted_Connection=yes")
    return ";".join(parts) + ";"


@contextmanager
def get_connection():
    """
    Context manager que abre uma ligação, faz COMMIT se tudo correr bem
    e ROLLBACK se for lançada alguma exceção. A ligação é sempre fechada.

    Uso:
        with get_connection() as conn:
            cur = conn.cursor()
            cur.execute(...)
    """
    conn = pyodbc.connect(_connection_string(), autocommit=False)
    try:
        yield conn
        conn.commit()
    except Exception:
        conn.rollback()
        raise
    finally:
        conn.close()


# ---------------------------------------------------------------------------
# Helpers genéricos
# ---------------------------------------------------------------------------

def _rows_to_dicts(cursor) -> list[dict]:
    """Converte as linhas do cursor em dicionários {coluna: valor}."""
    columns = [col[0] for col in cursor.description]
    return [dict(zip(columns, row)) for row in cursor.fetchall()]


def fetch_all(sql: str, params: tuple = ()) -> list[dict]:
    """Executa um SELECT e devolve todas as linhas como lista de dicts."""
    with get_connection() as conn:
        cur = conn.cursor()
        cur.execute(sql, params)
        return _rows_to_dicts(cur)


def fetch_one(sql: str, params: tuple = ()) -> dict | None:
    """Executa um SELECT e devolve a primeira linha (ou None)."""
    rows = fetch_all(sql, params)
    return rows[0] if rows else None


def execute(sql: str, params: tuple = ()) -> int:
    """Executa INSERT/UPDATE/DELETE e devolve o nº de linhas afetadas."""
    with get_connection() as conn:
        cur = conn.cursor()
        cur.execute(sql, params)
        return cur.rowcount


def insert(sql: str, params: tuple = ()) -> int:
    """
    Executa um INSERT que contenha `OUTPUT INSERTED.id` e devolve o id gerado.
    Ex.: INSERT INTO T (a) OUTPUT INSERTED.id VALUES (?)
    """
    with get_connection() as conn:
        cur = conn.cursor()
        cur.execute(sql, params)
        return int(cur.fetchone()[0])


# ---------------------------------------------------------------------------
# Veiculos
# ---------------------------------------------------------------------------

# Whitelist de ordenações: o utilizador escolhe a chave, nunca o SQL.
ORDENACOES = {
    "recentes":   "v.id DESC",
    "preco_asc":  "v.preco ASC",
    "preco_desc": "v.preco DESC",
    "ano_desc":   "v.ano DESC",
    "km_asc":     "v.quilometragem ASC",
}


def listar_veiculos(filtros: dict | None = None) -> list[dict]:
    """
    Lista veículos aplicando filtros opcionais.

    Filtros suportados (chaves do dict):
        marca, combustivel, preco_max, ano_min, km_max, apenas_disponiveis, ordem
    O WHERE é construído dinamicamente, mas os valores vão sempre como parâmetros.
    """
    filtros = filtros or {}
    where, params = [], []

    if filtros.get("marca"):
        where.append("v.marca = ?")
        params.append(filtros["marca"])
    if filtros.get("combustivel"):
        where.append("v.combustivel = ?")
        params.append(filtros["combustivel"])
    if filtros.get("preco_max") is not None:
        where.append("v.preco <= ?")
        params.append(filtros["preco_max"])
    if filtros.get("ano_min") is not None:
        where.append("v.ano >= ?")
        params.append(filtros["ano_min"])
    if filtros.get("km_max") is not None:
        where.append("v.quilometragem <= ?")
        params.append(filtros["km_max"])
    if filtros.get("apenas_disponiveis"):
        where.append("v.disponivel = 1")

    sql = "SELECT v.* FROM dbo.Veiculos AS v"
    if where:
        sql += " WHERE " + " AND ".join(where)
    sql += " ORDER BY " + ORDENACOES.get(filtros.get("ordem"), ORDENACOES["recentes"])

    return fetch_all(sql, tuple(params))


def listar_marcas() -> list[str]:
    """Devolve as marcas distintas existentes (para o <select> de filtros)."""
    rows = fetch_all("SELECT DISTINCT marca FROM dbo.Veiculos ORDER BY marca")
    return [r["marca"] for r in rows]


def obter_veiculo(veiculo_id: int) -> dict | None:
    return fetch_one("SELECT * FROM dbo.Veiculos WHERE id = ?", (veiculo_id,))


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


def atualizar_veiculo(veiculo_id: int, d: dict) -> int:
    return execute(
        """
        UPDATE dbo.Veiculos
           SET marca = ?, modelo = ?, ano = ?, preco = ?, quilometragem = ?,
               combustivel = ?, disponivel = ?, imagem_url = ?
         WHERE id = ?
        """,
        (d["marca"], d["modelo"], d["ano"], d["preco"], d["quilometragem"],
         d["combustivel"], d["disponivel"], d["imagem_url"], veiculo_id),
    )


def apagar_veiculo(veiculo_id: int) -> int:
    """
    Apaga um veículo. Os test drives associados são removidos em cascata;
    se existir uma venda, a FK FK_Vendas_Veiculo impede a remoção
    (pyodbc.IntegrityError, tratado na rota).
    """
    return execute("DELETE FROM dbo.Veiculos WHERE id = ?", (veiculo_id,))


# ---------------------------------------------------------------------------
# Clientes
# ---------------------------------------------------------------------------

def listar_clientes() -> list[dict]:
    return fetch_all("SELECT * FROM dbo.Clientes ORDER BY nome")


def obter_cliente(cliente_id: int) -> dict | None:
    return fetch_one("SELECT * FROM dbo.Clientes WHERE id = ?", (cliente_id,))


def criar_cliente(d: dict) -> int:
    return insert(
        """
        INSERT INTO dbo.Clientes (nome, email, telefone, nif)
        OUTPUT INSERTED.id
        VALUES (?, ?, ?, ?)
        """,
        (d["nome"], d["email"], d["telefone"], d["nif"]),
    )


def atualizar_cliente(cliente_id: int, d: dict) -> int:
    return execute(
        "UPDATE dbo.Clientes SET nome = ?, email = ?, telefone = ?, nif = ? WHERE id = ?",
        (d["nome"], d["email"], d["telefone"], d["nif"], cliente_id),
    )


def apagar_cliente(cliente_id: int) -> int:
    """Falha com IntegrityError se o cliente tiver vendas (FK sem cascade)."""
    return execute("DELETE FROM dbo.Clientes WHERE id = ?", (cliente_id,))


def obter_ou_criar_cliente(d: dict) -> int:
    """
    Usado no formulário público de test drive: se já existir um cliente com
    o mesmo NIF ou email, reutiliza-o; caso contrário cria um novo.
    """
    existente = fetch_one(
        "SELECT id FROM dbo.Clientes WHERE nif = ? OR email = ?",
        (d["nif"], d["email"]),
    )
    if existente:
        return existente["id"]
    return criar_cliente(d)


# ---------------------------------------------------------------------------
# TestDrives
# ---------------------------------------------------------------------------

def listar_testdrives() -> list[dict]:
    """Lista test drives com JOIN para mostrar nomes em vez de ids."""
    return fetch_all(
        """
        SELECT t.id, t.data_hora, t.estado, t.observacoes,
               c.nome  AS cliente_nome, c.telefone AS cliente_telefone,
               v.marca, v.modelo
          FROM dbo.TestDrives AS t
          JOIN dbo.Clientes   AS c ON c.id = t.cliente_id
          JOIN dbo.Veiculos   AS v ON v.id = t.veiculo_id
         ORDER BY t.data_hora DESC
        """
    )


def criar_testdrive(cliente_id: int, veiculo_id: int, data_hora, observacoes: str | None) -> int:
    """UQ_TestDrives_slot impede duas marcações do mesmo carro à mesma hora."""
    return insert(
        """
        INSERT INTO dbo.TestDrives (cliente_id, veiculo_id, data_hora, observacoes)
        OUTPUT INSERTED.id
        VALUES (?, ?, ?, ?)
        """,
        (cliente_id, veiculo_id, data_hora, observacoes),
    )


def atualizar_estado_testdrive(testdrive_id: int, estado: str) -> int:
    return execute("UPDATE dbo.TestDrives SET estado = ? WHERE id = ?", (estado, testdrive_id))


# ---------------------------------------------------------------------------
# Vendas (operações transacionais)
# ---------------------------------------------------------------------------

def listar_vendas() -> list[dict]:
    return fetch_all(
        """
        SELECT s.id, s.data_venda, s.preco_final,
               c.nome AS cliente_nome, c.nif AS cliente_nif,
               v.id AS veiculo_id, v.marca, v.modelo, v.ano
          FROM dbo.Vendas   AS s
          JOIN dbo.Clientes AS c ON c.id = s.cliente_id
          JOIN dbo.Veiculos AS v ON v.id = s.veiculo_id
         ORDER BY s.data_venda DESC
        """
    )


def registar_venda(cliente_id: int, veiculo_id: int, preco_final: Decimal | None) -> int:
    """
    Regista uma venda numa única transação:
      1. Marca o veículo como indisponível (apenas se ainda estiver disponível);
      2. Insere a venda (usa o preço de tabela se preco_final for None).
    Se o passo 1 não afetar nenhuma linha, o veículo já foi vendido → ROLLBACK.
    """
    with get_connection() as conn:
        cur = conn.cursor()

        # UPDLOCK evita que duas vendas concorrentes leiam o mesmo estado
        cur.execute(
            "SELECT preco FROM dbo.Veiculos WITH (UPDLOCK) WHERE id = ? AND disponivel = 1",
            (veiculo_id,),
        )
        row = cur.fetchone()
        if row is None:
            raise ValueError("O veículo não existe ou já não está disponível.")

        cur.execute("UPDATE dbo.Veiculos SET disponivel = 0 WHERE id = ?", (veiculo_id,))
        cur.execute(
            """
            INSERT INTO dbo.Vendas (cliente_id, veiculo_id, preco_final)
            OUTPUT INSERTED.id
            VALUES (?, ?, ?)
            """,
            (cliente_id, veiculo_id, preco_final if preco_final is not None else row.preco),
        )
        return int(cur.fetchone()[0])
        # COMMIT automático à saída do context manager


def anular_venda(venda_id: int) -> None:
    """Remove a venda e volta a colocar o veículo como disponível (transação)."""
    with get_connection() as conn:
        cur = conn.cursor()
        cur.execute("SELECT veiculo_id FROM dbo.Vendas WHERE id = ?", (venda_id,))
        row = cur.fetchone()
        if row is None:
            raise ValueError("Venda inexistente.")
        cur.execute("DELETE FROM dbo.Vendas WHERE id = ?", (venda_id,))
        cur.execute("UPDATE dbo.Veiculos SET disponivel = 1 WHERE id = ?", (row.veiculo_id,))
