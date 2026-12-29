#!/usr/bin/env bash
set -euo pipefail

GAMEDIR="${1:-$HOME/Games/Diablo-Hellfire}"
TMPDIR="$(mktemp -d)"
trap 'rm -rf "$TMPDIR"' EXIT

DEVILUTIONX_URL="https://github.com/diasurgical/DevilutionX/releases/latest/download/devilutionx-linux-aarch64.tar.xz"
DATA_URL="https://github.com/Zaratras-85/Lutris-Installer-Script/releases/download/v1.0.0/Diablo-Hellfire.zip"

mkdir -p "$GAMEDIR"

echo "Downloading DevilutionX (aarch64)..."
curl -fL "$DEVILUTIONX_URL" -o "$TMPDIR/devilutionx.tar.xz"

echo "Downloading 'Diablo-Hellfire'..."
curl -fL "$DATA_URL" -o "$TMPDIR/Diablo-Hellfire.zip"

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

chmod +x "$GAMEDIR/devilutionx" 2>/dev/null || true
echo "Done! Start 'Diablo-Hellfire' with: cd \"$GAMEDIR\" && ./devilutionx"
