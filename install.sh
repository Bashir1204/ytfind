#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
sudo pacman -S --needed python-gobject gtk4 yt-dlp
install -Dm755 ytfind "$HOME/.local/bin/ytfind"
mkdir -p "$HOME/.local/share/applications"
cat > "$HOME/.local/share/applications/io.bashir.ytfind.desktop" <<DESKTOP
[Desktop Entry]
Type=Application
Name=ytfind
Comment=Search YouTube from a popup
Exec=$HOME/.local/bin/ytfind
Icon=system-search
Categories=AudioVideo;Network;
DESKTOP
echo "Installed. See README.md for the shortcut and floating window rule."
