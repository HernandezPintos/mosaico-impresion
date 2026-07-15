#!/usr/bin/env bash
set -euo pipefail

APP_DIR="$HOME/.local/share/mosaico-impresion"
BIN_DIR="$HOME/.local/bin"
DESKTOP_DIR="$HOME/.local/share/applications"
ICON_DIR="$HOME/.local/share/icons/hicolor/scalable/apps"
SOURCE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

printf '\nInstalando Mosaico de Impresión...\n\n'

if ! python3 -c 'from PyQt5.QtWidgets import QApplication' >/dev/null 2>&1; then
    printf 'Falta PyQt5. Se instalará mediante APT.\n'
    sudo apt update
    sudo apt install -y python3-pyqt5 qt5-image-formats-plugins
fi

mkdir -p "$APP_DIR/fuente" "$BIN_DIR" "$DESKTOP_DIR" "$ICON_DIR"
install -m 755 "$SOURCE_DIR/mosaico_impresion.py" "$APP_DIR/mosaico_impresion.py"
install -m 644 "$SOURCE_DIR"/fuente/*.pyfrag "$APP_DIR/fuente/"
install -m 644 "$SOURCE_DIR/mosaico-impresion.svg" "$ICON_DIR/mosaico-impresion.svg"

cat > "$BIN_DIR/mosaico-impresion" <<EOF
#!/usr/bin/env bash
exec python3 "$APP_DIR/mosaico_impresion.py" "\$@"
EOF
chmod +x "$BIN_DIR/mosaico-impresion"

cat > "$DESKTOP_DIR/mosaico-impresion.desktop" <<EOF
[Desktop Entry]
Type=Application
Name=Mosaico de Impresión
Comment=Compone, exporta e imprime mosaicos de imágenes
Exec=$BIN_DIR/mosaico-impresion
Icon=mosaico-impresion
Terminal=false
Categories=Graphics;Utility;
StartupNotify=true
EOF
chmod +x "$DESKTOP_DIR/mosaico-impresion.desktop"

update-desktop-database "$DESKTOP_DIR" >/dev/null 2>&1 || true
gtk-update-icon-cache "$HOME/.local/share/icons/hicolor" >/dev/null 2>&1 || true

printf '\nInstalación terminada.\n'
printf 'Buscá “Mosaico de Impresión” en el menú de aplicaciones.\n'
printf 'También podés ejecutarlo con: mosaico-impresion\n\n'
