# 🌐 M1K3-DomCheck

> > **🤖 Transparenzhinweis gemäß EU AI Act (Verordnung (EU) 2024/1689, Art. 50):**  
> Dieses Software-Toolkit, die zugehörigen Installationsskripte sowie die Dokumentation wurden unter Einsatz von Künstlicher Intelligenz (**AI GENERATED**) entwickelt, strukturiert und dokumentiert.

Plattformübergreifendes Terminal-Toolkit zur schnellen Domain-Verfügbarkeitsprüfung über offizielle **RDAP-Schnittstellen** (sowie WHOIS/TCP-Fallback für `.eu`) – inklusive **vollem Umlaut-/IDN-Support** (`ä`, `ö`, `ü`, `ß` via Punycode `xn--...`).

Zentrale Installation unter `~/.domcheck/` (bzw. `%USERPROFILE%\.domcheck\`) mit automatischer Bereinigung alter Versionen und merkbarem Quellpfad (`.source_path`) für Updates direkt vom NAS oder lokalen Ordnern.

Kompatibel mit:
* **macOS:** Zsh (`/bin/zsh`), Apple-Bash 3.2 (`/bin/bash`), Homebrew (`brew`) & MacPorts (`port`)
* **Linux:** Ubuntu, Debian, Linux Mint, Mageia & Kali Linux
* **Windows:** PowerShell 5.1 & PowerShell 7+ (nativ ohne Zusatztools)

---

## 🚀 Erstinstallation & Bereinigung

### Option A: Direkt über GitHub (ohne NAS)
**macOS & Linux:**
```bash
git clone https://github.com/Only4Demo/M1K3-DomCheck.git /tmp/M1K3-DomCheck && bash /tmp/M1K3-DomCheck/install.sh && rm -rf /tmp/M1K3-DomCheck
```
**Windows (PowerShell):**
```powershell
git clone https://github.com/Only4Demo/M1K3-DomCheck.git "\$env:TEMP\M1K3-DomCheck"; & "\(env:TEMP\M1K3-DomCheck\install.ps1"; Remove-Item "\)env:TEMP\M1K3-DomCheck" -Recurse -Force
```

### Option B: Vom NAS oder lokalen Ordner

### macOS & Linux
1. Im Terminal einmalig `install.sh` direkt aus dem Ordner `_M1K3-DomCheck` (z. B. vom eingehängten NAS) starten:
   ```bash
   bash /pfad/zu/_M1K3-DomCheck/install.sh
   ```
2. Danach einmalig `source ~/.zshrc` (bzw. `source ~/.bashrc` unter Linux) ausführen oder ein neues Terminal öffnen.

### Windows (PowerShell 5.1 & 7+)
1. Im Ordner `_M1K3-DomCheck` (auch direkt über UNC-Netzwerkpfade wie `\\NAS\...\_M1K3-DomCheck`) **`install.bat` per Doppelklick** starten.
2. Danach PowerShell / Windows Terminal neu öffnen *(bei Erstinstallation über UNC-Pfad einmalig `domchk-update "\\NAS\...\_M1K3-DomCheck"` ausführen, damit der dauerhafte UNC-Pfad in `.source_path` gespeichert wird)*.

---

## 🔄 Updates einspielen (`domchk-update`)

Sobald der Ordner `_M1K3-DomCheck` auf dem NAS (oder im Entwicklungsordner) aktualisiert wurde, genügt auf jedem Rechner im Terminal bzw. in PowerShell:
```bash
domchk-update
```

---

## 🛠️ Befehlsübersicht

1. **`domchk-de <name1[.de]> [name2 ...]`** – Prüft `.de`-Domains via DENIC RDAP (inkl. Umlauten).
   * *Beispiel:* `domchk-de meinefirma beispiel.de`
2. **`domchk-all <domain1.tld> [domain2.tld ...]`** – Prüft beliebige Endungen (`.de`, `.eu`, `.com`, `.bayern` etc., inkl. internationalem IDN/Punycode).
   * *Beispiel:* `domchk-all meinefirma.com meinefirma.eu meinefirma.ai`
3. **`domchk-set <name1> [name2 ...]`** – Prüft `.de`, `.com`, `.net`, `.org`, `.info`, `.eu`, `.bayern`, `.io` und `.ai`.
   * *Beispiel:* `domchk-set meinefirma`
4. **`domchk-info <domain1.tld> [domain2 ...]`** – Zeigt RDAP-Details (Status, Registrierungs-/Ablaufdatum, Nameserver) einer Domain.
   * *Beispiel:* `domchk-info google.com denic.de`
5. **`domchk-combo "<w1,w2>" "<w3,w4>" "<tld>" [--all | -All]`** – Kombiniert zwei Wortlisten und prüft alle Varianten.
   * *Beispiel:* `domchk-combo "smart,cloud,pro" "app,hub,lab" "de"`
6. **`domchk-th "<präfix>" "<suffix>" "<tld>" [--all | -All]`** – Serienabfrage mit Fortschrittsanzeige & Export nach `~/_/DomCheck`.
   * *Beispiele:* `domchk-th "{{a..z},{0..9}}" "th" "de"` oder `domchk-th "{{a..z},{0..9}}{{a..z},{0..9},-}" "th" "de"`
7. **`domchk-file <datei.txt> [--all | -All]`** – Prüft Domain-Listen aus Textdateien inkl. Live-Zeilenzähler beim Einlesen & Export nach `~/_/DomCheck`.
   * *Beispiel:* `domchk-file ~/Desktop/ideen.txt --all`
8. **`domchk-gen <länge> [anzahl=20] [tld=de] [--check | -Check] [--hack <tld> | -Hack <tld>] [--real | -Real] [--all | -All]`** – Generiert aussprechbare deutsche Kunstwörter mit exakt n Zeichen (inkl. `ä`, `ö`, `ü`, `ß` sowie Domain-Hack-Ableitung `xxx.de`), speichert die Liste als `.txt` (`generierte_<tag>_<länge>z_<anzahl>x_<zeit>.txt`) und prüft sie optional direkt (`freie_gen_<tag>_<länge>z_<anzahl>x_<zeit>.txt`).
   * *Beispiele:* `domchk-gen 5 20 de --check` oder `domchk-gen 6 15 --hack de --real --check`
9. **`domchk-update [/pfad | --github | -Github]`** – Aktualisiert `~/.domcheck/` vom gemerkten Quellpfad (NAS/Lokal) oder von GitHub und lädt neu.
   * *Beispiel:* `domchk-update --github`
10. **`domchk-release <version> [nachricht]`** – *(Nur Entwicklungs-Mac)* Erstellt ein Release (`VERSION`), pusht zu GitHub, synchronisiert `/Volumes/_M1K3/_M1K3-DomCheck/` und erstellt ein versioniertes ZIP unter `/Volumes/_M1K3/_M1K3-DomCheck_Releases/`.
    * *Beispiel:* `domchk-release v1.5.0 "Beispiele in domchk-help und README ergänzt"`
11. **`domchk-help`** – Zeigt die Befehlsübersicht (inkl. `AI GENERATED`-Hinweis und separater macOS/Linux- sowie Windows-Syntax) im Terminal.
    * *Beispiel:* `domchk-help`
