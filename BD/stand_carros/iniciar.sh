#!/usr/bin/env bash
#
# iniciar.sh — Liga tudo o que o site precisa e arranca o Flask.
# Ao sair (Ctrl+C ou fechar o terminal) desliga o que foi ligado aqui.
#
#   ./iniciar.sh
#
set -uo pipefail

cd "$(dirname "$0")"

CONTENTOR="bd-sqlserver"
PORTA_BD=1433
COLIMA_LIGADO_AQUI=0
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
    docker stop "$CONTENTOR" >/dev/null 2>&1 && info "Contentor $CONTENTOR parado."
    # O Colima só é desligado se foi este script a ligá-lo
    if [[ $COLIMA_LIGADO_AQUI -eq 1 ]]; then
        colima stop >/dev/null 2>&1 && info "Colima parado."
    fi
    info "Tudo desligado."
    exit 0
}
trap desligar EXIT INT TERM HUP

# --- Colima (Docker) --------------------------------------------------------
if ! colima status >/dev/null 2>&1; then
    info "A ligar o Colima..."
    colima start || { erro "não foi possível ligar o Colima."; exit 1; }
    COLIMA_LIGADO_AQUI=1
fi

# O docker usa /var/run/docker.sock por omissão, mas o Colima expõe o seu
# próprio socket. Se o docker não falar com o daemon, apontamo-lo para lá.
if ! docker info >/dev/null 2>&1; then
    SOCK=$(colima status 2>&1 | sed -n 's#.*docker socket: unix://\([^"]*\).*#\1#p')
    if [[ -n "$SOCK" && -S "$SOCK" ]]; then
        export DOCKER_HOST="unix://$SOCK"
    fi
    docker info >/dev/null 2>&1 || { erro "o docker não consegue falar com o Colima."; exit 1; }
fi

# --- OpenSSL ----------------------------------------------------------------
# O driver ODBC 18 procura o OpenSSL em /opt/homebrew/opt/openssl e não suporta
# o OpenSSL 4; um brew upgrade pode mudar esse link.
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

# --- SQL Server -------------------------------------------------------------
info "A ligar o contentor $CONTENTOR..."
docker start "$CONTENTOR" >/dev/null || { erro "não foi possível ligar $CONTENTOR."; exit 1; }

info "À espera que o SQL Server aceite ligações..."
for _ in $(seq 1 60); do
    if .venv/bin/python - <<'PY' 2>/dev/null
import pyodbc
from dotenv import load_dotenv
load_dotenv(".env")
import database
pyodbc.connect(database._connection_string(), timeout=3).close()
PY
    then
        PRONTO=1
        break
    fi
    sleep 2
done
if [[ -z "${PRONTO:-}" ]]; then
    erro "o SQL Server não respondeu na porta $PORTA_BD."
    exit 1
fi

# --- Flask ------------------------------------------------------------------
info "Site em http://127.0.0.1:5000  (v2 em /v2/) — Ctrl+C para desligar tudo"
.venv/bin/python app.py &
FLASK_PID=$!
wait "$FLASK_PID"
