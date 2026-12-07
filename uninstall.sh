#!/usr/bin/env bash
# Removes claude-tmp. Folders in /tmp disappear on reboot.
# Usuwa claude-tmp. Foldery w /tmp znikną przy restarcie.
case "${LC_ALL:-${LC_MESSAGES:-${LANG:-}}}" in pl*) PL=1 ;; *) PL=0 ;; esac

DESKTOP="$(xdg-user-dir DESKTOP 2>/dev/null || echo "$HOME/Desktop")"
rm -f "$HOME/.local/bin/claude-tmp" \
      "$HOME/.local/share/applications/claude-tmp.desktop" \
      "$DESKTOP/claude-tmp.desktop"
update-desktop-database "$HOME/.local/share/applications" 2>/dev/null || true

if [ "$PL" -eq 1 ]; then echo "✔ Odinstalowano claude-tmp"; else echo "✔ claude-tmp uninstalled"; fi
