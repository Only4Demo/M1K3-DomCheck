# AI GENERATED (Created with AI assistance)
# 9. Release-Automatisierung (GitHub + NAS Live-Sync + NAS ZIP-Archiv)
domcheckrelease() {
  if [ $# -lt 1 ]; then
    echo "Verwendung: domcheckrelease <version> [commit-nachricht]"
    echo "Beispiel:   domcheckrelease v1.0.1 \"Neues Feature ergänzt\""
    return 1
  fi

  local ver="$1"
  local msg="${2:-Release $ver}"
  local proj="$HOME/Developer/_M1K3-DomCheck"
  local nas_base="/Volumes/_M1K3"
  local nas_live="${nas_base}/_M1K3-DomCheck"
  local nas_rel="${nas_base}/_M1K3-DomCheck_Releases"
  local today=$(/bin/date +"%Y-%m-%d")

  if [ ! -d "$proj/.git" ]; then
    echo "❌ Kein Git-Repository unter $proj gefunden."
    return 1
  fi

  echo "$ver" > "$proj/VERSION"
  domcheckupdate "$proj"

  echo "🐙 Pushe Release $ver zu GitHub..."
  (
    cd "$proj" || exit 1
    git add -A
    git commit -m "$ver: $msg" || true
    git tag -f "$ver"
    git push origin main
    git push -f origin "$ver"
  )

  if [ -d "$nas_base" ]; then
    echo "🗄️  Synchronisiere NAS-Live-Ordner ($nas_live)..."
    mkdir -p "$nas_live" "$nas_rel"
    /usr/bin/rsync -a --delete --exclude='.git' --exclude='.DS_Store' "$proj/" "$nas_live/"

    local zip_file="${nas_rel}/M1K3-DomCheck_${ver}_${today}.zip"
    rm -f "$zip_file"
    (
      cd "$nas_base" || exit 1
      /usr/bin/zip -rq "$zip_file" "_M1K3-DomCheck" -x "*.DS_Store"
    )
    echo "📦 Versioniertes NAS-Archiv erstellt: $zip_file"
  else
    echo "⚠️  NAS unter $nas_base ist aktuell nicht gemountet (NAS-Sync übersprungen)."
  fi

  echo "✅ Release $ver erfolgreich abgeschlossen!"
}
