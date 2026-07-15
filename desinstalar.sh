#!/usr/bin/env bash
set -euo pipefail

rm -rf "$HOME/.local/share/mosaico-impresion"
rm -f "$HOME/.local/bin/mosaico-impresion"
rm -f "$HOME/.local/share/applications/mosaico-impresion.desktop"
rm -f "$HOME/.local/share/icons/hicolor/scalable/apps/mosaico-impresion.svg"
update-desktop-database "$HOME/.local/share/applications" >/dev/null 2>&1 || true
gtk-update-icon-cache "$HOME/.local/share/icons/hicolor" >/dev/null 2>&1 || true
printf 'Mosaico de Impresión fue desinstalado.\n'
