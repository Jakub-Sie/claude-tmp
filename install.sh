#!/usr/bin/env bash
# Installs claude-tmp for the current user (no sudo). Linux and macOS.
# Instaluje claude-tmp dla bieżącego użytkownika (bez sudo). Linux i macOS.
#
# Usage / Użycie:  ./install.sh [--desktop|--pulpit]
set -e
cd "$(dirname "$0")"

# Language: Polish if the system locale is Polish, otherwise English
case "${LC_ALL:-${LC_MESSAGES:-${LANG:-}}}" in pl*) PL=1 ;; *) PL=0 ;; esac
msg() { if [ "$PL" -eq 1 ]; then echo "$2"; else echo "$1"; fi; }

OS="$(uname -s)"
BIN="$HOME/.local/bin/claude-tmp"

mkdir -p "$(dirname "$BIN")"
cp claude-tmp "$BIN"
chmod 755 "$BIN"
msg "✔ Command: $BIN" "✔ Polecenie: $BIN"

if [ "$OS" = "Darwin" ]; then
  # macOS: a double-clickable .command file on the Desktop
  case "${1:-}" in
    --desktop|--pulpit)
      mkdir -p "$HOME/Desktop"
      CMD="$HOME/Desktop/$(msg "Claude Code (temporary)" "Claude Code (tymczasowy)").command"
      printf '#!/bin/bash\nexec "%s"\n' "$BIN" > "$CMD"
      chmod 755 "$CMD"
      msg "✔ Desktop icon: $CMD" "✔ Ikona na pulpicie: $CMD"
      ;;
  esac
else
  # Linux: application menu entry (+ optional desktop icon)
  APP="$HOME/.local/share/applications/claude-tmp.desktop"
  mkdir -p "$(dirname "$APP")"
  cat > "$APP" <<DESK
[Desktop Entry]
Type=Application
Name=Claude Code (temporary)
Name[pl]=Claude Code (tymczasowy)
Comment=Claude Code in an empty temporary folder
Comment[pl]=Claude Code w pustym folderze tymczasowym
Exec=$BIN
Icon=utilities-terminal
Terminal=true
Categories=Development;
Actions=usun;lista;

[Desktop Action usun]
Name=New session – delete right after closing
Name[pl]=Nowa sesja – usuń od razu po zamknięciu
Exec=$BIN --delete

[Desktop Action lista]
Name=Return to a kept session
Name[pl]=Wróć do zachowanej sesji
Exec=$BIN --list
DESK
  update-desktop-database "$(dirname "$APP")" 2>/dev/null || true
  msg "✔ Application menu shortcut" "✔ Skrót w menu aplikacji"

  case "${1:-}" in
    --desktop|--pulpit)
      DESKTOP="$(xdg-user-dir DESKTOP 2>/dev/null || echo "$HOME/Desktop")"
      mkdir -p "$DESKTOP"
      cp "$APP" "$DESKTOP/"
      chmod +x "$DESKTOP/claude-tmp.desktop"
      gio set "$DESKTOP/claude-tmp.desktop" metadata::trusted true 2>/dev/null || true
      msg "✔ Desktop icon (GNOME: right-click → \"Allow Launching\")" \
          "✔ Ikona na pulpicie (GNOME: prawy klik → „Zezwól na uruchamianie”)"
      ;;
  esac
fi

case ":$PATH:" in
  *":$HOME/.local/bin:"*) ;;
  *)
    if [ "$OS" = "Darwin" ]; then
      msg "⚠ ~/.local/bin is not in PATH. Run:" "⚠ ~/.local/bin nie jest w PATH. Wpisz:"
      echo "    echo 'export PATH=\"\$HOME/.local/bin:\$PATH\"' >> ~/.zshrc && source ~/.zshrc"
    else
      msg "⚠ Add ~/.local/bin to your PATH and log in again." \
          "⚠ Dodaj ~/.local/bin do PATH i zaloguj się ponownie."
    fi
    ;;
esac
command -v claude >/dev/null || msg "⚠ 'claude' not found – install Claude Code first." \
                                    "⚠ Nie znaleziono polecenia 'claude' – zainstaluj najpierw Claude Code."
