# AI GENERATED (Created with AI assistance)
# ==============================================================================
# M1K3-DomCheck – DOMAIN-CHECK TOOLKIT FÜR MACOS (ZSH & BASH)
# ==============================================================================

# 1. DENIC RDAP Domain-Check (nur .de)
domcheckde() {
  if [ $# -eq 0 ]; then
    echo "Verwendung: domcheckde <domain1[.de]> [domain2[.de] ...]"
    return 1
  fi
  for domain in "$@"; do
    domain=$(python3 -c 'import sys; print(sys.argv[1].strip().lower())' "$domain" 2>/dev/null || echo "$domain" | tr '[:upper:]' '[:lower:]')
    [[ "$domain" != *.* ]] && domain="${domain}.de"

    local ace_domain=$(python3 -c '
import sys
d = sys.argv[1]
try:
    print(d.encode("idna").decode("ascii"))
except Exception:
    print("INVALID")
' "$domain" 2>/dev/null)

    if [[ "$ace_domain" == "INVALID" || ! "$ace_domain" =~ ^[a-z0-9]([a-z0-9-]*[a-z0-9])?\.de$ ]]; then
      echo "❓ ${domain} -> Ungültiger Name oder falsche Endung (nur .de erlaubt)"
      continue
    fi

    local target="https://"
    target="${target}rdap.denic.de/domain/${ace_domain}"
    local code=$(/usr/bin/curl -s -o /dev/null -w "%{http_code}" "$target")
    case "$code" in
      404) echo "✅ ${domain} ist FREI" ;;
      200) echo "❌ ${domain} ist BELEGT" ;;
      429) echo "⚠️  ${domain} -> Rate-Limit erreicht (bitte kurz warten)" ;;
      *)   echo "❓ ${domain} -> Fehler/Unbekannt (HTTP-Code: $code)" ;;
    esac
  done
}

# 2. Universal RDAP Domain-Check
domcheckall() {
  if [ $# -eq 0 ]; then
    echo "Verwendung: domcheckall <domain1.tld> [domain2.tld ...]"
    return 1
  fi
  for domain in "$@"; do
    domain=$(python3 -c 'import sys; print(sys.argv[1].strip().lower())' "$domain" 2>/dev/null || echo "$domain" | tr '[:upper:]' '[:lower:]')
    if [[ "$domain" == *.de ]]; then
      domcheckde "$domain"
      continue
    fi

    local ace_domain=$(python3 -c '
import sys
d = sys.argv[1]
try:
    print(d.encode("idna").decode("ascii"))
except Exception:
    print("INVALID")
' "$domain" 2>/dev/null)

    if [[ "$ace_domain" == "INVALID" || ! "$ace_domain" =~ ^[a-z0-9]([a-z0-9-]*[a-z0-9])?(\.[a-z]{2,})+$ ]]; then
      echo "❓ ${domain} -> Ungültiges Domain-Format (bitte Endung wie .com angeben)"
      continue
    fi

    if [[ "$ace_domain" == *.eu ]]; then
      local eu_out=$(/usr/bin/whois -h whois.eu "$ace_domain" 2>/dev/null)
      if echo "$eu_out" | /usr/bin/grep -qiE "Status:[[:space:]]*AVAILABLE"; then
        echo "✅ ${domain} ist FREI"
      elif echo "$eu_out" | /usr/bin/grep -qiE "Status:[[:space:]]*(NOT AVAILABLE|REGISTERED)|Name servers:|Registrar:"; then
        echo "❌ ${domain} ist BELEGT"
      else
        echo "❓ ${domain} -> Fehler/Limit bei EURid-Abfrage"
      fi
      continue
    fi

    local target="https://"
    target="${target}rdap.org/domain/${ace_domain}"
    local code=$(/usr/bin/curl -s -L -o /dev/null -w "%{http_code}" "$target")
    case "$code" in
      404) echo "✅ ${domain} ist FREI" ;;
      200) echo "❌ ${domain} ist BELEGT" ;;
      429) echo "⚠️  ${domain} -> Rate-Limit erreicht (bitte kurz warten)" ;;
      *)   echo "❓ ${domain} -> Fehler/Unbekannt (HTTP-Code: $code)" ;;
    esac
  done
}

# 3. Set RDAP Domain-Check
domcheckset() {
  if [ $# -eq 0 ]; then
    echo "Verwendung: domcheckset <name1> [name2 ...]"
    return 1
  fi
  local default_tlds=("de" "com" "net" "org" "info" "eu" "bayern")
  for name in "$@"; do
    local base="${name%%.*}"
    for tld in "${default_tlds[@]}"; do
      domcheckall "${base}.${tld}"
    done
  done
}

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
  local raw_lines=0
  while IFS= read -r line || [ -n "$line" ]; do
    ((raw_lines++))
    line=$(echo "$line" | tr -d '\r' | sed 's/^[[:space:]]*//;s/[[:space:]]*$//')
    if [[ -n "$line" && "$line" != \#* ]]; then
      domains+=("$line")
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
  echo "🔍 Starte Prüfung von ${count} Domain(s) (aus ${raw_lines} Zeilen in '$(basename "$infile")') ..."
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

# 7. Domain-Check Hilfe
domcheckhelp() {
  local ver=$(cat "$HOME/.domcheck/VERSION" 2>/dev/null || echo 'v1.0.0')
  cat << HELP

🌐 M1K3-DomCheck ($ver) – BEFEHLE (AI GENERATED)
Plattformen: macOS, Linux & Windows PowerShell | Ausgabe: ~/_/DomCheck/
======================================================================
1. domcheckde <name1[.de]> [name2 ...]
2. domcheckall <domain1.tld> [domain2.tld ...]
3. domcheckset <name1> [name2 ...]
4. domcheckth "<präfix>" "<suffix>" "<tld>" [--all]
   Beispiele: domcheckth "{{a..z},{0..9}}" "th" "de"
              domcheckth "{{a..z},{0..9}}{{a..z},{0..9},-}" "th" "de"
5. domcheckfile <pfad/zur/datei.txt> [--all]   (sucht auch in ~/_/DomCheck)
6. domcheckgen <länge> [anzahl=20] [tld=de] [--check] [--dehack] [--real] [--all]
   Windows PS: domcheckgen <länge> [anzahl] [tld] [-Check] [-Dehack] [-Real] [-All]
7. domcheckupdate [/pfad/zu/_M1K3-DomCheck]   (nutzt gespeicherten NAS-/Quellpfad)
8. domcheckrelease <version> [nachricht]   (Nur Dev-Mac: GitHub + NAS Release)
9. domcheckhelp
======================================================================
HELP
}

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
  if [ "$do_dehack" = true ] && [ "$len" -lt 3 ]; then
    echo "❓ Für --dehack muss die Gesamtlänge mindestens 3 Zeichen betragen."; return 1
  fi

  local words_raw=$(python3 -c '
import sys, os, random
t_len, t_cnt, dehack, only_real = int(sys.argv[1]), int(sys.argv[2]), (sys.argv[3] == "true"), (sys.argv[4] == "true")
words = set()
for dp in [os.path.expanduser("~/.domcheck/de_words.txt"), "/usr/share/dict/ngerman", "/usr/share/dict/german"]:
    if os.path.exists(dp):
        try:
            with open(dp, "r", encoding="utf-8", errors="ignore") as f:
                for line in f:
                    for w in line.strip().lower().split():
                        if len(w) == t_len and w.isalpha(): words.add(w)
        except Exception: pass

matched = sorted({f"{w[:-2]}.de" if dehack else w for w in words if (not dehack or w.endswith("de"))})
random.shuffle(matched)
sel = set(matched[:t_cnt])

if len(sel) < t_cnt and not only_real:
    eff = (t_len - 2) if dehack else t_len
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
            sel.add(f"{w}.de" if dehack else w)
for x in sorted(sel): print(x)
' "$len" "$count" "$do_dehack" "$do_real" 2>/dev/null)

  local items=()
  while IFS= read -r line; do [ -n "$line" ] && items+=("$line"); done <<< "$words_raw"
  local actual=${#items[@]}
  [ "$actual" -eq 0 ] && echo "⚠️  Keine Wörter erzeugt." && return 1

  local timestamp=$(/bin/date +"%Y-%m-%d_%H-%M-%S")
  local tag="woerter"; [ "$do_dehack" = true ] && tag="dehack"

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
