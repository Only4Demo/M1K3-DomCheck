# AI GENERATED (Created with AI assistance)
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
