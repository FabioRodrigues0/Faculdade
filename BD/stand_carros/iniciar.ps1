# iniciar.ps1 — Verifica pré-requisitos e arranca o Flask (Windows).
#
#   Abrir PowerShell na pasta do projeto e correr:
#       .\iniciar.ps1
#
#   Se o PowerShell bloquear a execução de scripts, correr uma vez:
#       Set-ExecutionPolicy -Scope CurrentUser RemoteSigned
#
# A base de dados está online — as credenciais vêm do ficheiro .env.
# Equivalente ao iniciar.sh (macOS/Linux).

$ErrorActionPreference = "Stop"
Set-Location -Path $PSScriptRoot

$FlaskProc = $null

function Info($msg) { Write-Host "==> $msg" -ForegroundColor Cyan }
function Erro($msg) { Write-Host "ERRO: $msg" -ForegroundColor Red }

# Caminho do Python do ambiente virtual (Windows usa .venv\Scripts).
$VENV_PY = Join-Path $PSScriptRoot ".venv\Scripts\python.exe"

function Desligar {
    Write-Host ""
    Info "A desligar..."
    if ($FlaskProc -and -not $FlaskProc.HasExited) {
        try { $FlaskProc.Kill() } catch {}
    }
    Info "Tudo desligado."
}

# --- Pré-requisitos ---------------------------------------------------------
if (-not (Test-Path ".env")) {
    Erro "falta o ficheiro .env (copia o .env.example: Copy-Item .env.example .env)."
    exit 1
}
if (-not (Test-Path $VENV_PY)) {
    Erro "falta o ambiente virtual .venv."
    Erro "cria-o com: python -m venv .venv ; .venv\Scripts\pip install -r requirements.txt"
    exit 1
}

try {
    # --- Ligação à base de dados (online) -----------------------------------
    Info "A verificar ligação à base de dados..."
    $teste = @"
import sys
try:
    import pyodbc
    from dotenv import load_dotenv
except ImportError as e:
    print(f'falta pacote Python: {e.name}. Corre: .venv\\Scripts\\pip install -r requirements.txt', file=sys.stderr)
    sys.exit(1)
load_dotenv('.env')
import database
try:
    pyodbc.connect(database._connection_string(), timeout=10).close()
except Exception as e:
    print(e, file=sys.stderr)
    sys.exit(1)
"@
    $teste | & $VENV_PY -
    if ($LASTEXITCODE -ne 0) {
        Erro "não foi possível ligar à base de dados (confirma o .env e as dependências)."
        exit 1
    }

    # --- Flask --------------------------------------------------------------
    Info "Site em http://127.0.0.1:5000  (v2 em /v2/) — Ctrl+C para desligar"
    $FlaskProc = Start-Process -FilePath $VENV_PY -ArgumentList "app.py" -NoNewWindow -PassThru
    Wait-Process -Id $FlaskProc.Id
}
finally {
    Desligar
}
