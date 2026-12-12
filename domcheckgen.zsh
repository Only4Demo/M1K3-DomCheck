# AI GENERATED (Created with AI assistance)
# 8. Deutscher Kunstwort- & Markennamen-Generator (Länge n)
domcheckgen() {
  if [ $# -lt 1 ]; then
    echo "Verwendung: domcheckgen <länge> [anzahl=20] [tld=de] [--check] [--dehack] [--all]"
    return 1
  fi
  local len="$1" count="20" tld="de" do_check=false do_dehack=false show_all=false
  shift
  for arg in "$@"; do
    case "$arg" in
      --check)  do_check=true ;;
      --dehack) do_dehack=true ;;
      --real)   do_real=true ;;
      --all)    show_all=true ;;
      *) [[ "$arg" =~ ^[0-9]+$ ]] && count="$arg" || tld="${arg#.}" ;;
    esac
  done
  if [[ ! "$len" =~ ^[0-9]+$ ]] || [ "$len" -lt 2 ] || [ "$len" -gt 20 ]; then
    echo "❓ Bitte eine gültige Zeichenlänge zwischen 2 und 20 angeben."; return 1
  fi
  if [ -n "$hack_tld" ] && [ "$len" -le "${#hack_tld}" ]; then
    echo "❓ Für --dehack muss die Gesamtlänge mindestens 3 Zeichen betragen."; return 1
  fi

  local words_raw=$(python3 -c '
import sys, os, random
t_len, t_cnt, hack_tld, only_real = int(sys.argv[1]), int(sys.argv[2]), sys.argv[3], (sys.argv[4] == "true")
words = set()
for dp in [os.path.expanduser("~/.domcheck/de_words.txt"), "/usr/share/dict/ngerman", "/usr/share/dict/german"]:
    if os.path.exists(dp):
        try:
            with open(dp, "r", encoding="utf-8", errors="ignore") as f:
                for line in f:
                    for w in line.strip().lower().split():
                        if len(w) == t_len and w.isalpha(): words.add(w)
        except Exception: pass

hlen = len(hack_tld)
matched = sorted({f"{w[:-hlen]}.{hack_tld}" if hack_tld else w for w in words if (not hack_tld or (w.endswith(hack_tld) and len(w) > hlen))})
random.shuffle(matched)
sel = set(matched[:t_cnt])

if len(sel) < t_cnt and not only_real:
    eff = (t_len - len(hack_tld)) if hack_tld else t_len
    onsets = ["b","d","f","g","h","j","k","l","m","n","p","r","s","t","v","w","z","br","dr","fl","fr","gl","gr","kl","kr","pl","pr","sch","sp","st","tr"]
    nuclei = ["a","e","i","o","u","ä","ö","ü","au","ei","eu"]
    codas  = ["l","m","n","r","s","ß","t","x","el","en","er","es","ik","in","io","is","it","ix","on","or","os","um","us"]
    att = 0
    while len(sel) < t_cnt and att < t_cnt * 500:
        att += 1; w = ""
        while len(w) < eff:
            rem = eff - len(w)
            pool = [x for x in ((onsets+nuclei) if not w else ((onsets+codas) if w[-1] in "aeiouäöü" else nuclei)) if len(x) <= rem]
            if not pool: break
            w += random.choice(pool)
        if len(w) == eff and not any(b in w for b in ["aa","ee","ii","oo","uu","yy","ää","öö","üü","ßß"]):
            sel.add(f"{w}.{hack_tld}" if hack_tld else w)
for x in sorted(sel): print(x)
' "$len" "$count" "$hack_tld" "$do_real" 2>/dev/null)

  local items=()
  while IFS= read -r line; do [ -n "$line" ] && items+=("$line"); done <<< "$words_raw"
  local actual=${#items[@]}
  [ "$actual" -eq 0 ] && echo "⚠️  Keine Wörter erzeugt." && return 1

  local timestamp=$(/bin/date +"%Y-%m-%d_%H-%M-%S")
  local tag="woerter"; [ -n "$hack_tld" ] && tag="hack_${hack_tld}"

  if [ "$do_check" = false ]; then
    local outdir="$HOME/_/DomCheck"; mkdir -p "$outdir"
    local listfile="${outdir}/generierte_${tag}_${len}z_${actual}x_${timestamp}.txt"
    echo "🇩🇪 ${actual} generierte Einträge (${len} Zeichen):"
    for item in "${items[@]}"; do echo "   $item"; echo "$item" >> "$listfile"; done
    echo "💾 Wortliste gespeichert unter: ${listfile}"; return 0
  fi

  local current=0 found=0
  local outdir="$HOME/_/DomCheck"; mkdir -p "$outdir"
  local outfile="${outdir}/freie_gen_${tag}_${len}z_${actual}x_${timestamp}.txt"
  echo "🔍 Prüfe ${actual} generierte Einträge (${len} Zeichen) ..."
  for item in "${items[@]}"; do
    ((current++))
    local domain="$item"; [[ "$domain" != *.* ]] && domain="${item}.${tld}"
    printf "\r\033[K⏳ [%d/%d] Prüfe %s (Frei bisher: %d)..." "$current" "$actual" "$domain" "$found"
    local result=$(domcheckall "$domain")
    if [[ "$result" == *"✅"* ]]; then
      printf "\r\033[K%s\n" "$result"; echo "$domain" >> "$outfile"; ((found++))
    elif [[ "$result" == *"⚠️"* || "$result" == *"❓"* || "$show_all" = true ]]; then
      printf "\r\033[K%s\n" "$result"
    fi
    [ "$actual" -gt 5 ] && sleep 0.6
  done
  printf "\r\033[K"
  echo "🏁 Fertig (${actual} geprüft). ${found} freie Domain(s) gefunden."
  [ "$found" -gt 0 ] && echo "💾 Gespeichert unter: ${outfile}"
}
