# Diablo-Hellfire_ARM64 Abhängikeiten:
# Diablo-Hellfire_ARM64 dependencies:


Deutsch:

- Für Orange Pi 5/5B/5 Plus (RK3588 + Mali-G610):

   + **[Armbian KDE resolute vendor+mainline](https://armbian.com/boards/orangepi5-plus)** (OS Verbugt)
   + **[Plaid Pi Plus KDE resolute vendor](https://defcom5-rockchip.github.io/pi-desktop/download.html)** (Empfohlen)

     * DevolutionX erfordert 'libsdl2-image-2.0-0'.
       ```
       sudo apt update && sudo apt install libsdl2-image-2.0-0 -y#!/usr/bin/env bash
set -euo pipefail

GAMEDIR="${1:-$HOME/Games/Diablo-Hellfire}"
TMPDIR="$(mktemp -d)"
trap 'rm -rf "$TMPDIR"' EXIT

DEVILUTIONX_URL="https://github.com/diasurgical/DevilutionX/releases/latest/download/devilutionx-linux-aarch64.tar.xz"
DATA_URL="https://github.com/Zaratras-85/Lutris-Installer-Script/releases/download/v1.0.0/Diablo-Hellfire.zip"
ICON_URL="https://github.com/Zaratras-85/Lutris-Installer-Script/raw/refs/heads/main/Diablo-Hellfire_ARM64/diablo.png"

mkdir -p "$GAMEDIR"

echo "Downloading DevilutionX (aarch64)..."
curl -fL "$DEVILUTIONX_URL" -o "$TMPDIR/devilutionx.tar.xz"

echo "Downloading 'Diablo-Hellfire'..."
curl -fL "$DATA_URL" -o "$TMPDIR/Diablo-Hellfire.zip"

echo "Downloading 'Diablo-Hellfire_Icon' to $GAMEDIR ..."
curl -fL "$ICON_URL" -o "$$GAMEDIR"

echo "Installing 'Diablo-Hellfire' to $GAMEDIR ..."
tar -xf "$TMPDIR/devilutionx.tar.xz" -C "$GAMEDIR"

if command -v unzip >/dev/null 2>&1; then
  unzip -o -q "$TMPDIR/Diablo-Hellfire.zip" -d "$GAMEDIR"
elif command -v python3 >/dev/null 2>&1; then
  python3 -m zipfile -e "$TMPDIR/Diablo-Hellfire.zip" "$GAMEDIR"
else
  echo "Error: Neither 'unzip' nor 'python3' is installed." >&2
  exit 1
fi

BIN_PATH="$(find "$GAMEDIR" -type f -iname "devilutionx" | head -n 1 || true)"
if [ -z "$BIN_PATH" ]; then
  echo "Error: 'devilutionx' binary not found in $GAMEDIR." >&2
  exit 1
fi
chmod +x "$BIN_PATH"
BIN_DIR="$(dirname "$BIN_PATH")"

ICON_PATH="$(find "$GAMEDIR" -type f \( -iname "devilutionx.png" -o -iname "diablo*.png" -o -iname "*.png" \) | head -n 1 || true)"
ICON_LINE=""
if [ -n "$ICON_PATH" ]; then
  ICON_LINE="Icon=$ICON_PATH"
fi

DESKTOP_DIR="$HOME/.local/share/applications"
DESKTOP_FILE="$DESKTOP_DIR/diablo-hellfire.desktop"
mkdir -p "$DESKTOP_DIR"

cat > "$DESKTOP_FILE" <<EOF
[Desktop Entry]
Type=Application
Name=Diablo - Hellfire
Comment=Play Diablo - Hellfire (DevilutionX)
Exec=$BIN_PATH
Path=$BIN_DIR
ICON=$BIN_PATH
Terminal=false
Categories=Game;RolePlaying;

       ```
     * Starte entweder den bash-installer...
       ```
       curl -fsSL https://raw.githubusercontent.com/Zaratras-85/Lutris-Installer-Script/main/Diablo-Hellfire_ARM64/Diablo-Hellfire_ARM64_Ready2Play.sh | bash -s -- "$HOME/Games/Diablo-Hellfire"
       ```
     * ...oder mit Lutris 0.5.22 intallieren.
       ```
       sudo apt install lutris -y && ln -s /usr/bin/7z /home/DeinName/.local/share/lutris/runtime/p7zip/7z
       ```
     * Downloade **[Diablo-Hellfire_ARM64.yaml](https://github.com/Zaratras-85/Lutris-Installer-Script/blob/main/Diablo-Hellfire_ARM64/Diablo-Hellfire_ARM64_Ready2Play_Lutris-Installer-Script_Multi5.yaml)** & in Lutris ausführen.
     * Genieße 'Diablo-Hellfire_ARM64'.


English:

- For Orange Pi 5/5B/5 Plus (RK3588 + Mali-G610):

   + **[Armbian KDE resolute vendor+mainline](https://armbian.com/boards/orangepi5-plus)** (OS Buggy)
   + **[Plaid Pi Plus KDE resolute vendor](https://defcom5-rockchip.github.io/pi-desktop/download.html)** (Recommended)

     * DevolutionX requires 'libsdl2-image-2.0-0'.
       ```
       sudo apt update && sudo apt install libsdl2-image-2.0-0 -y
       ```
     * Either start the bash-installer...
       ```
       curl -fsSL https://raw.githubusercontent.com/Zaratras-85/Lutris-Installer-Script/main/Diablo-Hellfire_ARM64/Diablo-Hellfire_ARM64_Ready2Play.sh | bash -s -- "$HOME/Games/Diablo-Hellfire"
       ```
     * ...or install it with Lutris 0.5.22.
       ```
       sudo apt install lutris -y && ln -s /usr/bin/7z /home/YourName/.local/share/lutris/runtime/p7zip/7z
       ```
     * Download & run **[Diablo-Hellfire_ARM64.yaml](https://github.com/Zaratras-85/Lutris-Installer-Script/blob/main/Diablo-Hellfire_ARM64/Diablo-Hellfire_ARM64_Ready2Play_Lutris-Installer-Script_Multi5.yaml)** in Lutris.
     * Enjoy 'Diablo-Hellfire_ARM64'.
