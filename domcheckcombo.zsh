# AI GENERATED (Created with AI assistance)
domcheckcombo() {
  if [ $# -lt 3 ]; then
    echo "Verwendung: domcheckcombo \"<wort1,wort2>\" \"<wort3,wort4>\" \"<tld>\" [--all]"
    return 1
  fi
  local list1="$1" list2="$2" tld="${3#.}" show_all=false
  [[ "$4" == "--all" ]] && show_all=true
  local combos_raw=$(python3 -c '
import sys
a = [x.strip().lower() for x in sys.argv[1].split(",") if x.strip()]
b = [x.strip().lower() for x in sys.argv[2].split(",") if x.strip()]
seen = []
for x in a:
    for y in b:
        w = f"{x}{y}"
        if w not in seen: seen.append(w)
for w in seen: print(w)
' "$list1" "$list2")
  local items=()
  while IFS= read -r l; do [ -n "$l" ] && items+=("$l"); done <<< "$combos_raw"
  local count=${#items[@]} current=0 found=0
  local ts=$(/bin/date +"%Y-%m-%d_%H-%M-%S")
  local outdir="$HOME/_/DomCheck"; mkdir -p "$outdir"
  local outfile="${outdir}/freie_combo_${tld}_${ts}.txt"
  echo "🔍 Prüfe ${count} Kombination(en) unter .${tld} ..."
  for w in "${items[@]}"; do
    ((current++))
    local domain="${w}.${tld}"
    printf "\r\033[K⏳ [%d/%d] Prüfe %s (Frei bisher: %d)..." "$current" "$count" "$domain" "$found"
    local res=$(domcheckall "$domain")
    if [[ "$res" == *"✅"* ]]; then
      printf "\r\033[K%s\n" "$res"; echo "$domain" >> "$outfile"; ((found++))
    elif [[ "$res" == *"⚠️"* || "$res" == *"❓"* || "$show_all" = true ]]; then
      printf "\r\033[K%s\n" "$res"
    fi
    [ "$count" -gt 5 ] && sleep 0.6
  done
  printf "\r\033[K"
  echo "🏁 Fertig (${count} geprüft). ${found} freie Domain(s) gefunden."
  [ "$found" -gt 0 ] && echo "💾 Gespeichert unter: ${outfile}"
}
