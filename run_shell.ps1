# Script PowerShell per avviare facilmente la console seriale
# Compatibile con PowerShell 7+ (cross-platform)

param(
    [string]$port,
    [int]$baud = 9600,
    [bool]$jit = $true
)

# Vai nella directory dello script
Set-Location $PSScriptRoot

# Controlla se l'ambiente virtuale esiste
if (-not (Test-Path ".venv\Scripts\Activate.ps1")) {
    Write-Host "Ambiente virtuale non trovato. Esegui prima: python -m venv .venv" -ForegroundColor Red
    Read-Host "Premi Enter per continuare"
    exit 1
}

# Attiva l'ambiente virtuale
& ".venv\Scripts\Activate.ps1"

# Costruzione sicura degli argomenti
$argsList = @()

if ($port) {
    $argsList += "-port"
    $argsList += $port
}

if ($baud) {
    $argsList += "-baud"
    $argsList += $baud
}

if ($jit) {
    $argsList += "-jit"
    $argsList += $jit
}

# Debug (opzionale)
Write-Host "Avvio con args:" $argsList

# Avvia la console direttamente come modulo
try {
    python .\src\main.py @argsList
} catch {
    Write-Host "Errore nell'avvio della console: $_" -ForegroundColor Red
}

# Pausa per vedere eventuali errori (solo su Windows)
if ($IsWindows -or $null -eq $IsWindows) {
    Read-Host "Premi Enter per continuare"
}