# AI GENERATED (Created with AI assistance)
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
