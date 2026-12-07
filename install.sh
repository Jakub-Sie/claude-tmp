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

# Desktop folder: xdg-user-dir, else ~/.config/user-dirs.dirs, else ~/Desktop
# (it is localized, e.g. ~/Pulpit, and xdg-user-dir is missing on some systems)
desktop_dir() {
  local d=""
  d="$(xdg-user-dir DESKTOP 2>/dev/null)" || d=""
  if [ -z "$d" ] || [ "$d" = "$HOME" ]; then
    local f="${XDG_CONFIG_HOME:-$HOME/.config}/user-dirs.dirs"
    [ -f "$f" ] && d="$(sed -n 's/^XDG_DESKTOP_DIR="\(.*\)"$/\1/p' "$f")"
    d="${d//\$HOME/$HOME}"
  fi
  if [ -z "$d" ] || [ "$d" = "$HOME" ]; then d="$HOME/Desktop"; fi
  printf '%s' "$d"
}

mkdir -p "$(dirname "$BIN")"
# Copy to a new file and rename it: a session that is running keeps the
# old file, instead of reading a half-overwritten one
cp claude-tmp "$BIN.new.$$"
chmod 755 "$BIN.new.$$"
mv -f "$BIN.new.$$" "$BIN"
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
Exec="$BIN"
Icon=utilities-terminal
Terminal=true
Categories=Development;
Actions=usun;lista;

[Desktop Action usun]
Name=New session – delete right after closing
Name[pl]=Nowa sesja – usuń od razu po zamknięciu
Exec="$BIN" --delete

[Desktop Action lista]
Name=Return to a kept session
Name[pl]=Wróć do zachowanej sesji
Exec="$BIN" --list
DESK
  update-desktop-database "$(dirname "$APP")" 2>/dev/null || true
  msg "✔ Application menu shortcut" "✔ Skrót w menu aplikacji"

  case "${1:-}" in
    --desktop|--pulpit)
      DESKTOP="$(desktop_dir)"
      mkdir -p "$DESKTOP"
      ICON="$DESKTOP/claude-tmp.desktop"
      cp "$APP" "$ICON"
      chmod +x "$ICON"
      # Mark as trusted: GNOME/Cinnamon (metadata::trusted), Xfce (checksum).
      # KDE, MATE and others only need the executable bit.
      if command -v gio >/dev/null; then
        gio set "$ICON" metadata::trusted true 2>/dev/null || true
        if command -v sha256sum >/dev/null; then
          gio set -t string "$ICON" metadata::xfce-exe-checksum \
            "$(sha256sum "$ICON" | cut -d' ' -f1)" 2>/dev/null || true
        fi
      fi
      msg "✔ Desktop icon: $ICON (if it does not start: right-click → \"Allow Launching\")" \
          "✔ Ikona na pulpicie: $ICON (jeśli się nie uruchamia: prawy klik → „Zezwól na uruchamianie”)"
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
