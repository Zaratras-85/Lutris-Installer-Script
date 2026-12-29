#!/usr/bin/env bash
set -euo pipefail

GAMEDIR="${1:-$HOME/Games/Diablo-Hellfire}"
TMPDIR="$(mktemp -d)"
trap 'rm -rf "$TMPDIR"' EXIT

DEVILUTIONX_URL="https://github.com/diasurgical/DevilutionX/releases/latest/download/devilutionx-linux-aarch64.tar.xz"
DATA_URL="https://github.com/Zaratras-85/Lutris-Installer-Script/releases/download/v1.0.0/Diablo-Hellfire.zip"

run_root() {
  if [ "$(id -u)" -eq 0 ]; then
    "$@"
  elif command -v sudo >/dev/null 2>&1; then
    sudo "$@"
  else
    echo "Error: Root privileges or 'sudo' are required to install packages." >&2
    exit 1
  fi
}

APT_PKGS=()
for pkg in libsdl2-image-2.0-0 curl tar unzip; do
  if ! dpkg -s "$pkg" >/dev/null 2>&1; then
    APT_PKGS+=("$pkg")
  fi
done

if [ "${#APT_PKGS[@]}" -gt 0 ]; then
  echo "Installing missing system packages: ${APT_PKGS[*]}..."
  run_root env DEBIAN_FRONTEND=noninteractive apt-get update -qq
  run_root env DEBIAN_FRONTEND=noninteractive apt-get install -y -qq "${APT_PKGS[@]}"
fi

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

# Binary suchen (auch in Unterordnern) und ausführbar machen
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
$ICON_LINE
Terminal=false
Categories=Game;RolePlaying;
EOF

chmod +x "$DESKTOP_FILE"

if command -v update-desktop-database >/dev/null 2>&1; then
  update-desktop-database "$DESKTOP_DIR" 2>/dev/null || true
fi

echo "Done! Start 'Diablo-Hellfire' from your application menu or with:"
echo "  cd \"$BIN_DIR\" && ./$(basename "$BIN_PATH")"#!/usr/bin/env bash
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
