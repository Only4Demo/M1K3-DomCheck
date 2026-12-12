# AI GENERATED (Created with AI assistance)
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
