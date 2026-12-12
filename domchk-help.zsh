# AI GENERATED (Created with AI assistance)
# 7. Domain-Check Hilfe
domchk-help() {
  local ver=$(cat "$HOME/.domcheck/VERSION" 2>/dev/null || echo 'v1.1.0')
  cat << HELP

🌐 M1K3-DomCheck ($ver) – BEFEHLE (AI GENERATED)
Plattformen: macOS, Linux & Windows PowerShell | Ausgabe: ~/_/DomCheck/
======================================================================
1.  domchk-de <name1[.de]> [name2 ...]
2.  domchk-all <domain1.tld> [domain2.tld ...]
3.  domchk-set <name1> [name2 ...]
4.  domchk-info <domain1.tld> [domain2 ...]   (RDAP-Details: Status, Ablauf, NS)
5.  domchk-combo "<w1,w2>" "<w3,w4>" "<tld>" [--all]
6.  domchk-th "<präfix>" "<suffix>" "<tld>" [--all]
    Beispiele: domchk-th "{{a..z},{0..9}}" "th" "de"
               domchk-th "{{a..z},{0..9}}{{a..z},{0..9},-}" "th" "de"
7.  domchk-file <pfad/zur/datei.txt> [--all]  (inkl. Duplikat-Filter)
8.  domchk-gen <länge> [anzahl] [tld] [--check] [--hack <tld>] [--real] [--all]
    Windows PS: domchk-gen <länge> [anzahl] [tld] [-Check] [-Hack <tld>] [-Real] [-All]
9.  domchk-update [/pfad | --github]          (NAS-Quellpfad oder GitHub)
10. domchk-release <version> [nachricht]      (Nur Dev-Mac: GitHub + NAS Release)
11. domchk-help
======================================================================
HELP
}
