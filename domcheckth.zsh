# AI GENERATED (Created with AI assistance)
# 4. Serien RDAP Domain-Check
domcheckth() {
  if [ $# -lt 3 ]; then
    echo "Verwendung: domcheckth \"<präfix>\" \"<suffix>\" \"<tld>\" [--all]"
    return 1
  fi
  local prefix="$1" suffix="$2" tld="${3#.}" show_all=false
  [[ "$4" == "--all" ]] && show_all=true
  local prefixes=()
  eval "prefixes=(${prefix})"
  local count=${#prefixes[@]} current=0 found=0
  local timestamp=$(/bin/date +"%Y-%m-%d_%H-%M-%S")
  local outdir="$HOME/_/DomCheck"; mkdir -p "$outdir"
  local outfile="${outdir}/freie_domains_${suffix:-nosuffix}_${tld}_${timestamp}.txt"
  echo "🔍 Starte Prüfung von ${count} Kombination(en) für *${suffix}.${tld} ..."
  for p in "${prefixes[@]}"; do
    ((current++))
    local domain="${p}${suffix}.${tld}"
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
