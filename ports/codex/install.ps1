# Instala as skills no codex. Uso: powershell -ExecutionPolicy Bypass -File install.ps1 [-Destino PASTA]
param([string]$Destino = "")
$py = (Get-Command python -ErrorAction SilentlyContinue)
if (-not $py) { Write-Host "Python nao encontrado. Instale o Python 3.11+."; exit 1 }
$script = Join-Path (Split-Path -Parent $PSScriptRoot) "portar.py"
if ($Destino) { python $script codex --destino $Destino } else { python $script codex }
