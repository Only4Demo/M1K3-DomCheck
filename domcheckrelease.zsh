# AI GENERATED (Created with AI assistance)
domcheckrelease() {
  if [ $# -lt 1 ]; then
    echo "Verwendung: domcheckrelease <version> [commit-nachricht]"
    return 1
  fi
  local ver="$1"
  local msg="${2:-Release $ver}"
  local proj="$HOME/Developer/_M1K3-DomCheck"
  local nas_base="/Volumes/_M1K3"
  local nas_live="${nas_base}/_M1K3-DomCheck"
  local nas_rel="${nas_base}/_M1K3-DomCheck_Releases"
  local today=$(/bin/date +"%Y-%m-%d")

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
    echo "🗄️  Synchronisiere NAS ($nas_live)..."
    mkdir -p "$nas_live" "$nas_rel"
    /usr/bin/rsync -a --delete --exclude='.git' --exclude='.DS_Store' "$proj/" "$nas_live/"
    local zip_file="${nas_rel}/M1K3-DomCheck_${ver}_${today}.zip"
    rm -f "$zip_file"
    ( cd "$nas_base" && /usr/bin/zip -rq "$zip_file" "_M1K3-DomCheck" -x "*.DS_Store" )
    echo "📦 NAS-Archiv erstellt: $zip_file"
  else
    echo "⚠️  NAS ($nas_base) nicht gemountet (NAS-Sync übersprungen)."
  fi
  echo "✅ Release $ver abgeschlossen!"
}
