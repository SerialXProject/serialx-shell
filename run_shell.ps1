#!/usr/bin/env pwsh

param(
    [string]$port,
    [int]$baud = 9600,
    [bool]$jit = $true,
    [Alias("f")]
    [string]$filename
)

# Imposta la directory di lavoro sulla cartella in cui risiede lo script
Set-Location $PSScriptRoot

# Determina il percorso dell'eseguibile Python nell'ambiente virtuale
$pythonBin = if ($IsWindows) {
    Join-Path $PSScriptRoot ".venv\Scripts\python.exe"
} else {
    Join-Path $PSScriptRoot ".venv/bin/python"
}

# Verifica se l'ambiente virtuale esiste
if (-not (Test-Path $pythonBin)) {
    Write-Host "Ambiente virtuale non trovato in: $pythonBin" -ForegroundColor Red
    Write-Host "Esegui prima: python -m venv .venv" -ForegroundColor Yellow
    Read-Host "Premi Enter per uscire..."
    exit 1
}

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
    $argsList += ($jit ? "true" : "false")
}

if ($filename) {
    $argsList += "-f"
    $argsList += $filename
}

# Determina il percorso dello script principale usando Join-Path
$mainScript = Join-Path $PSScriptRoot "src" "main.py"

Write-Host "Avvio Python venv:" $pythonBin -ForegroundColor Cyan
Write-Host "Argomenti:" ($argsList -join " ") -ForegroundColor Cyan

# Avvio del processo mediante l'eseguibile Python dell'ambiente virtuale
try {
    & $pythonBin $mainScript @argsList
} catch {
    Write-Host "Errore nell'avvio della console: $_" -ForegroundColor Red
}

# Pausa finale solo se eseguito su ambiente Windows interattivo
if ($IsWindows) {
    Read-Host "Premi Enter per uscire..."
}