# AI GENERATED (Created with AI assistance)
# 7. Domain-Check Hilfe
domcheckhelp() {
  local ver=$(cat "$HOME/.domcheck/VERSION" 2>/dev/null || echo 'v1.1.0')
  cat << HELP

🌐 M1K3-DomCheck ($ver) – BEFEHLE (AI GENERATED)
Plattformen: macOS, Linux & Windows PowerShell | Ausgabe: ~/_/DomCheck/
======================================================================
1.  domcheckde <name1[.de]> [name2 ...]
2.  domcheckall <domain1.tld> [domain2.tld ...]
3.  domcheckset <name1> [name2 ...]
4.  domcheckinfo <domain1.tld> [domain2 ...]   (RDAP-Details: Status, Ablauf, NS)
5.  domcheckcombo "<w1,w2>" "<w3,w4>" "<tld>" [--all]
6.  domcheckth "<präfix>" "<suffix>" "<tld>" [--all]
    Beispiele: domcheckth "{{a..z},{0..9}}" "th" "de"
               domcheckth "{{a..z},{0..9}}{{a..z},{0..9},-}" "th" "de"
7.  domcheckfile <pfad/zur/datei.txt> [--all]  (inkl. Duplikat-Filter)
8.  domcheckgen <länge> [anzahl] [tld] [--check] [--hack <tld>] [--real] [--all]
    Windows PS: domcheckgen <länge> [anzahl] [tld] [-Check] [-Hack <tld>] [-Real] [-All]
9.  domcheckupdate [/pfad | --github]          (NAS-Quellpfad oder GitHub)
10. domcheckrelease <version> [nachricht]      (Nur Dev-Mac: GitHub + NAS Release)
11. domcheckhelp
======================================================================
HELP
}
