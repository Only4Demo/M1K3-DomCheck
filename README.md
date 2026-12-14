# 🌐 M1K3-DomCheck

> > **🤖 Transparenzhinweis gemäß EU AI Act (Verordnung (EU) 2024/1689, Art. 50):**  
> Dieses Software-Toolkit, die zugehörigen Installationsskripte sowie die Dokumentation wurden unter Einsatz von Künstlicher Intelligenz (**AI GENERATED**) entwickelt, strukturiert und dokumentiert. **Verwende Code mit Vorsicht.**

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

## 🛠 Befehlsübersicht

1. **domchk-all <domain1.tld> [domain2.tld ...]** – Prüft beliebige Endungen über direkte Registry-RDAP- & WHOIS-Schnittstellen.
2. **domchk-combo "<w1,w2>" "<w3,w4>" "<tld>" [--all | -All]** – Kombiniert Wortlisten und prüft alle Varianten.
3. **domchk-de <name1[.de]> [name2 ...]** – Prüft `.de`-Domains via DENIC RDAP (inkl. Umlauten, automatischer `redemptionPeriod`-Erkennung & Auto-Favoriten-Vormerkung).
4. **domchk-dns <domain1.tld> [domain2 ...]** – Prüft DNS-Records (`A`, `AAAA`, `MX`, `NS`) sowie SSL/TLS-Zertifikat und Restlaufzeit.
5. **domchk-dpma <marke1> [marke2 ...] [--open | -Open]** – Erzeugt direkte Markenrecherche-Links für DPMA (DE), EUIPO (EU) & WIPO (Int.) und öffnet sie optional im Browser.
7. **domchk-export <csv|json> <befehl>** – Speichert Prüfergebnisse als CSV oder JSON nach `~/_/DomCheck`.
7. **domchk-fav <add|list|check|del|clear> [domain ...]** – Verwaltet deine dauerhafte Domain-Merkliste (`~/.domcheck/favorites.txt`) und prüft sie auf Wunsch erneut.
8. **domchk-file <datei.txt> [--all | -All]** – Prüft Domain-Listen aus Textdateien inkl. Export.
9. **domchk-gen <länge> [anzahl] [tld] [--check] [--hack <tld>] [--word <stamm>] [--real] [--all]** – Generiert deutsche Kunstwörter und prüft sie optional.
10. **domchk-help** – Zeigt die farbige Befehlsübersicht im Terminal.
11. **domchk-info <domain1[.de|.tld]> [domain2 ...]** – Zeigt RDAP-Status, Zeitstempel und Nameserver an.
12. **domchk-price [--dach | --tech | --biz | --short | --all] <tld|domain> [tld2 ...]** – Vergleicht DE/EU-Marktpreise (EUR) und US-Richtwerte (USD).
13. **domchk-release <version> [nachricht]** – *(Entwicklungs-Mac)* Aktualisiert Version/Doku, pusht zu GitHub und archiviert auf dem NAS.
14. **domchk-set [--dach | --tech | --biz | --short | --all] <name1> [name2 ...]** – Prüft TLD-Sets (Standard, DACH, Tech, Business, Short 2-Buchstaben-ccTLDs, All = alle 35 TLDs).
15. **domchk-test [basisname]** – Führt einen automatisierten Selbsttest aller Befehle durch (inkl. direkter Fehler-Detailausgabe im Terminal) und speichert das Ergebnis in `~/_/DomCheck/testlauf_test_YYYY-MM-DD_HH-MM-SS.log`.
16. **domchk-th "<präfix>" "<suffix>" "<tld>" [--all | -All]** – Serienabfrage mit Fortschritt und Export nach `~/_/DomCheck`.
17. **domchk-update [/pfad | --github | -Github]** – Aktualisiert `~/.domcheck/` lokal/vom NAS oder von GitHub.
18. **domchk-version** – Zeigt die installierte Toolkit-Version an.

> **Globale Parameter & Auto-Protokollierung:** Alle Domain-Meldungen (`✅ FREI`, `❌ BELEGT`, `⚠️`, `❓`) werden automatisch in `~/_/DomCheck/verlauf_<befehl>_YYYY-MM-DD_HH-MM-SS.log` protokolliert. Mit **`--belegt`** (`-Belegt`) werden `BELEGT`-Meldungen nur in der Protokolldatei ausgeblendet (im Terminal bleiben alle Meldungen sichtbar), mit **`--nolog`** (`-NoLog`) wird die Datei-Protokollierung deaktiviert. Jeder Befehlsaufruf beginnt zudem mit einem optischen Prompt-Header (`▶ domchk-...`) samt Trennlinie (ideal bei verketteten Befehlen) und endet – ebenso wie jede Logdatei – mit einem kompakten Vorbehalts- und Rechtshinweis auf diese Bestimmungen.

> **⚖️ Hinweis zum Marken- & Namensrecht (Haftungsausschluss):** Dieses Toolkit prüft ausschließlich die **technische Verfügbarkeit** von Domains über RDAP-, WHOIS- und DNS-Schnittstellen. Eine als `✅ FREI` gemeldete Domain kann dennoch gegen bestehende **Marken-, Unternehmens-, Namens- oder Titelrechte** verstoßen. Vor einer Registrierung oder geschäftlichen Nutzung sollte stets eine eigenständige Recherche in einschlägigen Registern (z. B. **DPMA**, **EUIPO**, **WIPO** sowie Handelsregister) erfolgen. Alle Angaben und Abfrageergebnisse erfolgen ohne Gewähr.

> **📡 Hinweis zu Registry-Schnittstellen, Preisen & Datenschutz:** Alle Abfragen erfolgen direkt vom lokalen Endgerät an die offiziellen RDAP-, WHOIS- und DNS-Server; es werden keinerlei Daten an den Entwickler übertragen (Protokolle verbleiben lokal unter `~/_/DomCheck/`). Bei Serienabfragen (`domchk-combo`, `domchk-th`, `domchk-file`, `domchk-gen`) sind die jeweiligen **Nutzungsbedingungen und Rate-Limits der Registries** eigenverantwortlich einzuhalten. Alle Preisangaben in `domchk-price` sind **unverbindliche Markt-Richtwerte** ohne Gewähr.

---

## 📄 Lizenz

Dieses Projekt steht unter der **MIT-Lizenz** (siehe Datei [`LICENSE`](LICENSE)).
