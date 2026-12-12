# AI GENERATED (Created with AI assistance)
# 6. Toolkit-Update aus Quellordner
domcheckupdate() {
  local src="${1:-}"
  if [ "$src" = "--github" ]; then
    echo "🐙 Lade neuestes Release von GitHub (Only4Demo/M1K3-DomCheck)..."
    local tmp_zip="/tmp/m1k3_domcheck_gh.zip"
    local tmp_dir="/tmp/m1k3_domcheck_gh_extract"
    rm -rf "$tmp_zip" "$tmp_dir"
    /usr/bin/curl -sL "https://github.com" -o "$tmp_zip"
    /usr/bin/unzip -q "$tmp_zip" -d "$tmp_dir"
    local extracted=$(find "$tmp_dir" -maxdepth 1 -type d -name "M1K3-DomCheck-*" | head -n 1)
    if [ -n "$extracted" ] && [ -f "$extracted/install.sh" ]; then
      bash "$extracted/install.sh"
      rm -rf "$tmp_zip" "$tmp_dir"
      [ -n "$ZSH_VERSION" ] && source "$HOME/.zshrc" || source "$HOME/.bashrc"
      echo "🔄 GitHub-Update erfolgreich eingespielt!"
      return 0
    fi
    echo "❌ GitHub-Download fehlgeschlagen."; return 1
  fi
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
