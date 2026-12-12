# AI GENERATED (Created with AI assistance)
domcheckinfo() {
  if [ $# -eq 0 ]; then
    echo "Verwendung: domcheckinfo <domain.tld>"
    return 1
  fi
  for raw in "$@"; do
    local domain=$(python3 -c 'import sys; print(sys.argv[1].strip().lower())' "$raw" 2>/dev/null || echo "$raw" | tr '[:upper:]' '[:lower:]')
    [[ "$domain" != *.* ]] && domain="${domain}.de"
    local ace=$(python3 -c 'import sys; print(sys.argv[1].encode("idna").decode("ascii"))' "$domain" 2>/dev/null)
    local url="https://"
    if [[ "$ace" == *.de ]]; then
      url="${url}rdap.denic.de/domain/${ace}"
    else
      url="${url}rdap.org/domain/${ace}"
    fi
    echo "🔎 RDAP-Details für ${domain}:"
    local json=$(/usr/bin/curl -sL "$url")
    python3 -c '
import sys, json
try:
    data = json.loads(sys.argv[1])
except Exception:
    print("   ❓ Keine RDAP-JSON-Antwort erhalten."); sys.exit(0)
if data.get("errorCode") == 404 or "not found" in str(data.get("title", "")).lower():
    print("   ✅ Domain ist FREI (nicht registriert)."); sys.exit(0)
status = ", ".join(data.get("status", [])) or "unbekannt"
events = {e.get("eventAction"): e.get("eventDate", "")[:10] for e in data.get("events", [])}
ns = [n.get("ldhName", "").lower() for n in data.get("nameservers", []) if n.get("ldhName")]
print(f"   Status:       {status}")
if events.get("registration"): print(f"   Registriert:  {events[\"registration\"]}")
if events.get("last changed"): print(f"   Geändert:     {events[\"last changed\"]}")
if events.get("expiration"):   print(f"   Ablaufdatum:  {events[\"expiration\"]}")
print(f"   Nameserver:   {\", \".join(ns) if ns else \"keine hinterlegt\"}")
' "$json"
  done
}
