#!/usr/bin/env bash
set -euo pipefail

PURGE_SAVES=0
GAMEDIR="$HOME/Games/Diablo-Hellfire"

for arg in "$@"; do
  case "$arg" in
    --purge-saves) PURGE_SAVES=1 ;;
    *) GAMEDIR="$arg" ;;
  esac
done

DESKTOP_DIR="$HOME/.local/share/applications"
DESKTOP_FILE="$DESKTOP_DIR/diablo-hellfire.desktop"
SAVE_DIR="$HOME/.local/share/diasurgical/devilution"

rm -rf "$GAMEDIR" "$DESKTOP_FILE"

if [ -d "$SAVE_DIR" ]; then
  if [ "$PURGE_SAVES" -eq 1 ]; then
    rm -rf "$SAVE_DIR"
  elif [ -t 0 ]; then
    read -r -p "Delete save_game and settings ($SAVE_DIR) as well? [Y/N" REPLY || REPLY=""
    case "$REPLY" in
      [jJyY]*) rm -rf "$SAVE_DIR" ;;
    esac
  else
    echo "Note: Keep game saves under $SAVE_DIR (pass '--purge-saves' for deletion via pipe)."
  fi
fi

if command -v update-desktop-database >/dev/null 2>&1; then
  update-desktop-database -q "$DESKTOP_DIR" 2>/dev/null || update-desktop-database "$DESKTOP_DIR" 2>/dev/null || true
fi

if command -v kbuildsycoca6 >/dev/null 2>&1; then
  kbuildsycoca6 --noincremental >/dev/null 2>&1 || true
elif command -v kbuildsycoca5 >/dev/null 2>&1; then
  kbuildsycoca5 --noincremental >/dev/null 2>&1 || true
fi

if command -v xdg-desktop-menu >/dev/null 2>&1; then
  xdg-desktop-menu forceupdate 2>/dev/null || true
fi

echo "Diablo - Hellfire has been removed."















#!/usr/bin/env bash
set -euo pipefail

GAMEDIR="${1:-$HOME/Games/Diablo-Hellfire}"
DESKTOP_FILE="$HOME/.local/share/applications/diablo-hellfire.desktop"
SAVE_DIR="$HOME/.local/share/diasurgical/devilution"

rm -rf "$GAMEDIR" "$DESKTOP_FILE"

if [ -d "$SAVE_DIR" ]; then
  read -r -p "Delete save_game and settings ($SAVE_DIR) as well? [Y/N] " REPLY
  case "$REPLY" in
    [jJyY]*) rm -rf "$SAVE_DIR" ;;
  esac
fi

if command -v update-desktop-database >/dev/null 2>&1; then
  update-desktop-database "$HOME/.local/share/applications" 2>/dev/null || true
fi

echo "Diablo - Hellfire has been removed."
