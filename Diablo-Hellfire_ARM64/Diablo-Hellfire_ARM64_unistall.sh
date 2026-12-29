#!/usr/bin/env bash
set -euo pipefail

GAMEDIR="${1:-$HOME/Games/Diablo-Hellfire}"
DESKTOP_FILE="$HOME/.local/share/applications/diablo-hellfire.desktop"
SAVE_DIR="$HOME/.local/share/diasurgical/devilution"

rm -rf "$GAMEDIR" "$DESKTOP_FILE"

if [ -d "$SAVE_DIR" ]; then
  read -r -p "Spielstände und Einstellungen ($SAVE_DIR) ebenfalls löschen? [j/N] " REPLY
  case "$REPLY" in
    [jJyY]*) rm -rf "$SAVE_DIR" ;;
  esac
fi

if command -v update-desktop-database >/dev/null 2>&1; then
  update-desktop-database "$HOME/.local/share/applications" 2>/dev/null || true
fi

echo "Diablo - Hellfire wurde entfernt."
