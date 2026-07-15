#!/usr/bin/env bash
set -euo pipefail
SOURCE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

if ! python3 -c 'from PyQt5.QtWidgets import QApplication' >/dev/null 2>&1; then
    printf 'Falta PyQt5. Ejecutá primero ./instalar.sh o instalá python3-pyqt5.\n' >&2
    exit 1
fi

exec python3 "$SOURCE_DIR/mosaico_impresion.py" "$@"
