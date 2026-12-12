# AI GENERATED (Created with AI assistance)
# 6. Toolkit-Update aus Quellordner
domcheckupdate() {
  local src="${1:-}"
  if [ -z "$src" ] && [ -f "$HOME/.domcheck/.source_path" ]; then
    local saved_src=$(cat "$HOME/.domcheck/.source_path" 2>/dev/null)
    [ -f "$saved_src/install.sh" ] && src="$saved_src"
  fi
  if [ -z "$src" ]; then
    for candidate in "$HOME/Developer/_M1K3-DomCheck" "$HOME/Desktop/_M1K3-DomCheck" "$HOME/Schreibtisch/_M1K3-DomCheck" "$HOME/Downloads/_M1K3-DomCheck"; do
      if [ -f "$candidate/install.sh" ]; then
        src="$candidate"
        break
      fi
    done
  fi
  if [ -z "$src" ] || [ ! -f "$src/install.sh" ]; then
    echo "❌ Kein Update-Ordner (_M1K3-DomCheck mit install.sh) gefunden."
    echo "Verwendung: domcheckupdate [/pfad/zu/_M1K3-DomCheck]"
    return 1
  fi
  bash "$src/install.sh"
  if [ -n "$ZSH_VERSION" ]; then
    source "$HOME/.zshrc"
  elif [ -f "$HOME/.bashrc" ]; then
    source "$HOME/.bashrc"
  elif [ -f "$HOME/.bash_profile" ]; then
    source "$HOME/.bash_profile"
  fi
  echo "🔄 Toolkit wurde neu geladen und ist sofort einsatzbereit!"
}
