# AI GENERATED (Created with AI assistance)
# 5. Datei RDAP Domain-Check
domcheckfile() {
  if [ $# -lt 1 ]; then
    echo "Verwendung: domcheckfile <pfad/zur/datei.txt> [--all]"
    return 1
  fi
  local infile="$1" show_all=false
  [[ "$2" == "--all" ]] && show_all=true
  [ ! -f "$infile" ] && [ -f "$HOME/_/DomCheck/$infile" ] && infile="$HOME/_/DomCheck/$infile"
  [ ! -f "$infile" ] && echo "❌ Datei nicht gefunden: ${infile}" && return 1
  local domains=()
  local raw_lines=0 dups=0
  while IFS= read -r line || [ -n "$line" ]; do
    ((raw_lines++))
    line=$(echo "$line" | tr -d '\r' | sed 's/^[[:space:]]*//;s/[[:space:]]*$//' | tr '[:upper:]' '[:lower:]')
    if [[ -n "$line" && "$line" != \#* ]]; then
      if [[ " ${domains[*]} " == *" ${line} "* ]]; then
        ((dups++))
      else
        domains+=("$line")
      fi
    fi
    if (( raw_lines % 25 == 0 )); then
      printf "\r\033[K📖 Lese Datei ein: %d Zeilen (%d gültige Domains)..." "$raw_lines" "${#domains[@]}"
    fi
  done < "$infile"
  printf "\r\033[K"
  local count=${#domains[@]}
  [ "$count" -eq 0 ] && echo "⚠️  Keine gültigen Domains in der Datei gefunden." && return 1
  local current=0 found=0
  local timestamp=$(/bin/date +"%Y-%m-%d_%H-%M-%S")
  local outdir="$HOME/_/DomCheck"; mkdir -p "$outdir"
  local outfile="${outdir}/freie_aus_liste_${timestamp}.txt"
  echo "🔍 Starte Prüfung von ${count} Domain(s) (aus ${raw_lines} Zeilen, ${dups} Duplikate entfernt, in '$(basename "$infile")') ..."
  for domain in "${domains[@]}"; do
    ((current++))
    [[ "$domain" != *.* ]] && domain="${domain}.de"
    printf "\r\033[K⏳ [%d/%d] Prüfe %s (Frei bisher: %d)..." "$current" "$count" "$domain" "$found"
    local result=$(domcheckall "$domain")
    if [[ "$result" == *"✅"* ]]; then
      printf "\r\033[K%s\n" "$result"
      echo "$domain" >> "$outfile"
      ((found++))
    elif [[ "$result" == *"⚠️"* || "$result" == *"❓"* || "$show_all" = true ]]; then
      printf "\r\033[K%s\n" "$result"
    fi
    [ "$count" -gt 5 ] && sleep 0.6
  done
  printf "\r\033[K"
  echo "🏁 Fertig (${count} geprüft). ${found} freie Domain(s) gefunden."
  [ "$found" -gt 0 ] && echo "💾 Gespeichert unter: ${outfile}"
}
