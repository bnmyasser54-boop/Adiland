#!/usr/bin/env bash
set -euo pipefail

echo "==> Menghentikan proses Adiland yang sedang berjalan..."
pkill -x adiland 2>/dev/null || true

echo "==> Menghapus instalasi Adiland dari ~/.local..."
rm -f "$HOME/.local/bin/adiland"
rm -f "$HOME/.local/share/applications/adiland.desktop"
rm -f "$HOME/.local/share/icons/hicolor/scalable/apps/adiland.svg"
rm -f "$HOME/.config/autostart/adiland.desktop"

GNOME_EXT_UUID="adiland-window-watcher@adiland.id"
if command -v gnome-extensions >/dev/null 2>&1; then
    gnome-extensions disable "$GNOME_EXT_UUID" 2>/dev/null || true
fi
rm -rf "$HOME/.local/share/gnome-shell/extensions/$GNOME_EXT_UUID"

echo "==> Adiland berhasil dihapus dari sistem pengguna."
