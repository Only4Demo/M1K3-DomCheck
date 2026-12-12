# 🌐 M1K3-DomCheck

> **Hinweis:** AI GENERATED (Mit KI-Unterstützung erstellt)

Plattformübergreifendes Terminal-Toolkit zur schnellen Domain-Verfügbarkeitsprüfung über offizielle **RDAP-Schnittstellen** (sowie WHOIS/TCP-Fallback für `.eu`) – inklusive **vollem Umlaut-/IDN-Support** (`ä`, `ö`, `ü`, `ß` via Punycode `xn--...`).

Zentrale Installation unter `~/.domcheck/` (bzw. `%USERPROFILE%\.domcheck\`) mit automatischer Bereinigung alter Versionen und merkbarem Quellpfad (`.source_path`) für Updates direkt vom NAS oder lokalen Ordnern.

Kompatibel mit:
* **macOS:** Zsh (`/bin/zsh`), Apple-Bash 3.2 (`/bin/bash`), Homebrew (`brew`) & MacPorts (`port`)
* **Linux:** Ubuntu, Debian, Linux Mint, Mageia & Kali Linux
* **Windows:** PowerShell 5.1 & PowerShell 7+ (nativ ohne Zusatztools)

---

## 🚀 Erstinstallation & Bereinigung (vom NAS oder lokal)

### macOS & Linux
1. Im Terminal einmalig `install.sh` direkt aus dem Ordner `_M1K3-DomCheck` (z. B. vom eingehängten NAS) starten:
   ```bash
   bash /pfad/zu/_M1K3-DomCheck/install.sh
   ```
2. Danach einmalig `source ~/.zshrc` (bzw. `source ~/.bashrc` unter Linux) ausführen oder ein neues Terminal öffnen.

### Windows (PowerShell 5.1 & 7+)
1. Im Ordner `_M1K3-DomCheck` (auch direkt über UNC-Netzwerkpfade wie `\\NAS\...\_M1K3-DomCheck`) **`install.bat` per Doppelklick** starten.
2. Danach PowerShell / Windows Terminal neu öffnen *(bei Erstinstallation über UNC-Pfad einmalig `domcheckupdate "\\NAS\...\_M1K3-DomCheck"` ausführen, damit der dauerhafte UNC-Pfad in `.source_path` gespeichert wird)*.

---

## 🔄 Updates einspielen (`domcheckupdate`)

Sobald der Ordner `_M1K3-DomCheck` auf dem NAS (oder im Entwicklungsordner) aktualisiert wurde, genügt auf jedem Rechner im Terminal bzw. in PowerShell:
```bash
domcheckupdate
```

---

## 🛠️ Befehlsübersicht

1. **`domcheckde <name1[.de]> [name2 ...]`** – Prüft `.de`-Domains via DENIC RDAP (inkl. Umlauten).
2. **`domcheckall <domain1.tld> [domain2.tld ...]`** – Prüft beliebige Endungen (`.de`, `.eu`, `.com`, `.bayern` etc., inkl. internationalem IDN/Punycode).
3. **`domcheckset <name1> [name2 ...]`** – Prüft `.de`, `.com`, `.net`, `.org`, `.info`, `.eu` und `.bayern`.
4. **`domcheckinfo <domain.tld>`** – Zeigt RDAP-Details (Status, Registrierungs-/Ablaufdatum, Nameserver) einer Domain.
5. **`domcheckcombo "<w1,w2>" "<w3,w4>" "<tld>" [--all | -All]`** – Kombiniert zwei Wortlisten und prüft alle Varianten.
6. **`domcheckth "<präfix>" "<suffix>" "<tld>" [--all | -All]`** – Serienabfrage mit Fortschrittsanzeige & Export nach `~/_/DomCheck` (z. B. `domcheckth "{{a..z},{0..9}}" "th" "de"`).
7. **`domcheckfile <datei.txt> [--all | -All]`** – Prüft Domain-Listen aus Textdateien inkl. Live-Zeilenzähler beim Einlesen & Export nach `~/_/DomCheck`.
8. **`domcheckgen <länge> [anzahl=20] [tld=de] [--check | -Check] [--dehack | -Dehack] [--real | -Real]`** – Generiert aussprechbare deutsche Kunstwörter mit exakt n Zeichen (inkl. `ä`, `ö`, `ü`, `ß` sowie Domain-Hack-Ableitung `xxx.de`), speichert die Liste als `.txt` (`generierte_<tag>_<länge>z_<anzahl>x_<zeit>.txt`) und prüft sie optional direkt (`freie_gen_<tag>_<länge>z_<anzahl>x_<zeit>.txt`).
9. **`domcheckupdate [/pfad | --github | -Github]`** – Aktualisiert `~/.domcheck/` vom gemerkten Quellpfad (NAS/Lokal) und lädt neu.
10. **`domcheckrelease <version> [nachricht]`** – *(Nur Entwicklungs-Mac)* Erstellt ein Release (`VERSION`), pusht zu GitHub, synchronisiert `/Volumes/_M1K3/_M1K3-DomCheck/` und erstellt ein versioniertes ZIP unter `/Volumes/_M1K3/_M1K3-DomCheck_Releases/`.
11. **`domcheckhelp`** – Zeigt die Befehlsübersicht (inkl. `AI GENERATED`-Hinweis und separater macOS/Linux- sowie Windows-Syntax) im Terminal.
