#!/usr/bin/env bash
set -euo pipefail

GAMEDIR="${1:-$HOME/Games/Diablo-Hellfire}"
TMPDIR="$(mktemp -d)"
trap 'rm -rf "$TMPDIR"' EXIT

DEVILUTIONX_URL="https://github.com/diasurgical/DevilutionX/releases/latest/download/devilutionx-linux-aarch64.tar.xz"
DATA_URL="https://github.com/Zaratras-85/Lutris-Installer-Script/releases//latest/download/Diablo-Hellfire-v1.0.0_all.tar.gz"
ICON_URL="https://github.com/Zaratras-85/Lutris-Installer-Script/raw/refs/heads/main/Diablo-Hellfire_arm64/diablo.png"

mkdir -p "$GAMEDIR"

echo "Downloading DevilutionX (arm64)..."
curl -fL "$DEVILUTIONX_URL" -o "$TMPDIR/devilutionx.tar.xz"

echo "Downloading 'Diablo-Hellfire'..."
curl -fL "$DATA_URL" -o "$TMPDIR/Diablo-Hellfire.tar.gz"

echo "Downloading 'Diablo-Hellfire_Icon' to $GAMEDIR ..."
ICON_FILE="$GAMEDIR/diablo.png"
curl -fL "$ICON_URL" -o "$ICON_FILE"

echo "Installing 'Diablo-Hellfire' to $GAMEDIR ..."
tar -xf "$TMPDIR/devilutionx.tar.xz" -C "$GAMEDIR"

if command -v unzip >/dev/null 2>&1; then
  unzip -o -q "$TMPDIR/Diablo-Hellfire.tar.gz" -d "$GAMEDIR"
elif command -v python3 >/dev/null 2>&1; then
  python3 -m zipfile -e "$TMPDIR/Diablo-Hellfire.tar.gz" "$GAMEDIR"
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

ICON_PATH="$ICON_FILE"
if [ ! -s "$ICON_PATH" ]; then
  ICON_PATH="$(find "$GAMEDIR" -type f \( -iname "devilutionx.png" -o -iname "diablo*.png" -o -iname "*.png" \) | head -n 1 || true)"
fi

DESKTOP_DIR="$HOME/.local/share/applications"
DESKTOP_FILE="$DESKTOP_DIR/diablo-hellfire.desktop"
mkdir -p "$DESKTOP_DIR"

{
  cat <<EOF
[Desktop Entry]
Type=Application
Name=Diablo - Hellfire (arm64)
Comment=Play Diablo - Hellfire (DevilutionX engine)
Exec=$BIN_PATH
Path=$BIN_DIR
EOF
  if [ -n "$ICON_PATH" ]; then
    echo "Icon=$ICON_PATH"
  fi
  cat <<EOF
Terminal=false
Categories=Game;RolePlaying;
EOF
} > "$DESKTOP_FILE"

chmod +x "$DESKTOP_FILE"

if command -v update-desktop-database >/dev/null 2>&1; then
  update-desktop-database "$DESKTOP_DIR" 2>/dev/null || true
fi

echo "Done! Start 'Diablo-Hellfire' from your application menu or with:"
echo "  cd \"$BIN_DIR\" && ./$(basename "$BIN_PATH")"
