#!/usr/bin/env bash
# Removes claude-tmp. Temporary folders disappear on reboot.
# Usuwa claude-tmp. Foldery tymczasowe znikną przy restarcie.
case "${LC_ALL:-${LC_MESSAGES:-${LANG:-}}}" in pl*) PL=1 ;; *) PL=0 ;; esac

rm -f "$HOME/.local/bin/claude-tmp"
if [ "$(uname -s)" = "Darwin" ]; then
  rm -f "$HOME/Desktop/Claude Code (temporary).command" \
        "$HOME/Desktop/Claude Code (tymczasowy).command"
else
  DESKTOP="$(xdg-user-dir DESKTOP 2>/dev/null || echo "$HOME/Desktop")"
  rm -f "$HOME/.local/share/applications/claude-tmp.desktop" "$DESKTOP/claude-tmp.desktop"
  update-desktop-database "$HOME/.local/share/applications" 2>/dev/null || true
fi

if [ "$PL" -eq 1 ]; then echo "✔ Odinstalowano claude-tmp"; else echo "✔ claude-tmp uninstalled"; fi
