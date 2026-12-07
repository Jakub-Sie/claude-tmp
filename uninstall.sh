#!/usr/bin/env bash
# Usuwa claude-tmp (foldery w /tmp znikną przy restarcie).
DESKTOP="$(xdg-user-dir DESKTOP 2>/dev/null || echo "$HOME/Desktop")"
rm -f "$HOME/.local/bin/claude-tmp" \
      "$HOME/.local/share/applications/claude-tmp.desktop" \
      "$DESKTOP/claude-tmp.desktop"
echo "✔ Odinstalowano claude-tmp"
