#!/usr/bin/env bash
# AI GENERATED (Created with AI assistance)
set -e

PURGE=false
[[ "$1" == "--purge" || "$1" == "-p" ]] && PURGE=true

echo "🧹 Starte Deinstallation von MKIT-DomQuery..."
rm -rf "$HOME/.domquery" "$HOME/.domcheck"

for rc in "$HOME/.zshrc" "$HOME/.bashrc" "$HOME/.bash_profile"; do
  if [ -f "$rc" ]; then
    sed -i.bak '/MKIT-DomQuery/d;/M1K3-DomCheck/d;/\.domquery/d;/\.domcheck/d;/domquery\./d;/domain_check_toolkit\./d' "$rc" 2>/dev/null || true
    rm -f "${rc}.bak"
  fi
done

if [ "$PURGE" = true ] && [ -d "$HOME/_/DomQuery" ]; then
  rm -rf "$HOME/_/DomQuery"
  echo "🗑️  Verlaufs- & Export-Ordner (~/_/DomQuery) entfernt."
else
  [ -d "$HOME/_/DomQuery" ] && echo "ℹ️  Deine Protokolle & Exports unter ~/_/DomQuery blieben erhalten (für Komplett-Löschung: --purge)."
fi

echo "✅ MKIT-DomQuery wurde vollständig entfernt. Bitte öffne ein neues Terminal (oder führe 'exec \$SHELL' aus)."
