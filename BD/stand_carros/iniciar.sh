#!/usr/bin/env bash
#
# iniciar.sh — Verifica pré-requisitos e arranca o Flask.
# Ao sair (Ctrl+C ou fechar o terminal) desliga o Flask.
#
#   ./iniciar.sh
#
# A base de dados está online — as credenciais vêm do ficheiro .env.
# No macOS, repara o link do OpenSSL 3 se necessário (driver ODBC).
#
set -uo pipefail

cd "$(dirname "$0")"

FLASK_PID=""

info() { printf '\033[1;34m==>\033[0m %s\n' "$*"; }
erro() { printf '\033[1;31mERRO:\033[0m %s\n' "$*" >&2; }

desligar() {
    trap - EXIT INT TERM HUP
    echo
    info "A desligar..."
    if [[ -n "$FLASK_PID" ]] && kill -0 "$FLASK_PID" 2>/dev/null; then
        # O reloader do modo debug corre num processo filho
        pkill -TERM -P "$FLASK_PID" 2>/dev/null
        kill "$FLASK_PID" 2>/dev/null
        wait "$FLASK_PID" 2>/dev/null
    fi
    info "Tudo desligado."
    exit 0
}
trap desligar EXIT INT TERM HUP

# --- OpenSSL (só macOS) -----------------------------------------------------
# O driver ODBC 18 procura o OpenSSL em /opt/homebrew/opt/openssl e não
# suporta o OpenSSL 4; um brew upgrade pode mudar esse link.
if [[ "$(uname -s)" == "Darwin" ]]; then
    LINK_SSL=/opt/homebrew/opt/openssl
    if [[ "$(readlink "$LINK_SSL")" != *openssl@3* ]]; then
        SSL3=$(ls -d /opt/homebrew/Cellar/openssl@3/* 2>/dev/null | sort -V | tail -1)
        if [[ -n "$SSL3" ]]; then
            info "A repor $LINK_SSL para $(basename "$SSL3") (OpenSSL 3)..."
            ln -sfn "../Cellar/openssl@3/$(basename "$SSL3")" "$LINK_SSL"
        else
            erro "openssl@3 não está instalado (brew install openssl@3)."
            exit 1
        fi
    fi
fi

# --- Pré-requisitos ---------------------------------------------------------
if [[ ! -f .env ]]; then
    erro "falta o ficheiro .env (copia o .env.example: cp .env.example .env)."
    exit 1
fi
if [[ ! -x .venv/bin/python ]]; then
    erro "falta o ambiente virtual .venv."
    erro "cria-o com: python3 -m venv .venv && .venv/bin/pip install -r requirements.txt"
    exit 1
fi

# --- Ligação à base de dados (online) ---------------------------------------
info "A verificar ligação à base de dados..."
if ! .venv/bin/python - <<'PY'
import sys
try:
    import pyodbc
    from dotenv import load_dotenv
except ImportError as e:
    print(f"falta pacote Python: {e.name}. Corre: .venv/bin/pip install -r requirements.txt", file=sys.stderr)
    sys.exit(1)
load_dotenv(".env")
import database
try:
    pyodbc.connect(database._connection_string(), timeout=10).close()
except Exception as e:
    print(e, file=sys.stderr)
    sys.exit(1)
PY
then
    erro "não foi possível ligar à base de dados (confirma o .env e as dependências)."
    exit 1
fi

# --- Flask ------------------------------------------------------------------
info "Site em http://127.0.0.1:5000  (v2 em /v2/) — Ctrl+C para desligar"
.venv/bin/python app.py &
FLASK_PID=$!
wait "$FLASK_PID"
