#!/bin/bash
set -euo pipefail

# Obtiene la ruta de la carpeta "hashes" donde se está ejecutando
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Rutas relativas (No importa en qué PC estén)
ARCHIVO_HASHES="$DIR/hashes_profe.txt"
DICCIONARIO="$DIR/../diccionarios/diccionario_final.txt"
HASHES_LIMPIOS="$DIR/hashes_limpios.txt"
RESULTADOS="$DIR/exitos_encontrados.txt"

CORES=$(nproc)
JOHN_BIN="$HOME/john/run/john"

echo "============================================================="
echo " INICIANDO NODO DE ATAQUE YESCRYPT ($CORES Cores) "
echo "============================================================="

if [ ! -f "$JOHN_BIN" ]; then
    echo "[-] Error: John the Ripper no está instalado."
    echo "    Ejecuta primero el script 'instalar_ambiente.sh' que está en la carpeta anterior."
    exit 1
fi

echo "[*] Preparando hashes..."
awk -F: '{ if (NF>=2 && $2!="") print $1 ":" $2 }' "$ARCHIVO_HASHES" > "$HASHES_LIMPIOS"

echo "[🚀] Iniciando John the Ripper (Formato: crypt)..."
$JOHN_BIN --format=sha512crypt --wordlist="$DICCIONARIO" --fork="$CORES" "$HASHES_LIMPIOS"

echo "============================================================="
echo " ATAQUE FINALIZADO. Guardando resultados..."
echo "============================================================="
$JOHN_BIN --show --format=sha512crypt "$HASHES_LIMPIOS" > "$RESULTADOS"
cat "$RESULTADOS"
