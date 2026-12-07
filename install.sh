#!/usr/bin/env bash
# Instaluje claude-tmp dla bieżącego użytkownika (bez sudo).
set -e
cd "$(dirname "$0")"

install -Dm755 claude-tmp "$HOME/.local/bin/claude-tmp"
echo "✔ Polecenie: $HOME/.local/bin/claude-tmp"

APP="$HOME/.local/share/applications/claude-tmp.desktop"
mkdir -p "$(dirname "$APP")"
cat > "$APP" <<DESK
[Desktop Entry]
Type=Application
Name=Claude Code (tymczasowy)
Comment=Claude Code w pustym folderze tymczasowym
Exec=$HOME/.local/bin/claude-tmp
Icon=utilities-terminal
Terminal=true
Categories=Development;
Actions=usun;lista;

[Desktop Action usun]
Name=Nowa sesja – usuń od razu po zamknięciu
Exec=$HOME/.local/bin/claude-tmp --usun

[Desktop Action lista]
Name=Wróć do zachowanej sesji
Exec=$HOME/.local/bin/claude-tmp --lista
DESK
update-desktop-database "$(dirname "$APP")" 2>/dev/null || true
echo "✔ Skrót w menu aplikacji"

if [ "${1:-}" = "--pulpit" ]; then
  DESKTOP="$(xdg-user-dir DESKTOP 2>/dev/null || echo "$HOME/Desktop")"
  mkdir -p "$DESKTOP"
  cp "$APP" "$DESKTOP/"
  chmod +x "$DESKTOP/claude-tmp.desktop"
  gio set "$DESKTOP/claude-tmp.desktop" metadata::trusted true 2>/dev/null || true
  echo "✔ Ikona na pulpicie (w GNOME: prawy klik → „Zezwól na uruchamianie”)"
fi

case ":$PATH:" in
  *":$HOME/.local/bin:"*) ;;
  *) echo "⚠ Dodaj ~/.local/bin do PATH i zaloguj się ponownie." ;;
esac
command -v claude >/dev/null || echo "⚠ Nie znaleziono polecenia 'claude' – zainstaluj najpierw Claude Code."
