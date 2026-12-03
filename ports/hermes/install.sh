#!/bin/sh
# Instala as skills no hermes. Uso: sh install.sh [PASTA]
command -v python3 >/dev/null || { echo "python3 nao encontrado (3.11+)."; exit 1; }
DIR=$(cd "$(dirname "$0")/.." && pwd)
if [ -n "$1" ]; then python3 "$DIR/portar.py" hermes --destino "$1"; else python3 "$DIR/portar.py" hermes; fi
