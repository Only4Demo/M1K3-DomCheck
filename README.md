# 🌐 M1K3-DomQuery (`DomQuery.de`)

> > **🤖 Transparenzhinweis gemäß EU AI Act (Verordnung (EU) 2024/1689, Art. 50):**  
> Dieses Software-Toolkit, die zugehörigen Installationsskripte sowie die Dokumentation wurden unter Einsatz von Künstlicher Intelligenz (**AI GENERATED**) entwickelt, strukturiert und dokumentiert. **Verwende Code mit Vorsicht.**

Plattformübergreifendes Terminal-Toolkit zur schnellen Domain-Verfügbarkeitsprüfung über offizielle **RDAP-Schnittstellen** (sowie WHOIS/TCP-Fallback für `.eu`) – inklusive **vollem Umlaut-/IDN-Support** (`ä`, `ö`, `ü`, `ß` via Punycode `xn--...`).

Zentrale Installation unter `~/.domquery/` (bzw. `%USERPROFILE%\.domquery\`) mit automatischer Bereinigung alter Versionen und merkbarem Quellpfad (`.source_path`) für Updates direkt vom NAS oder lokalen Ordnern.

Kompatibel mit:
* **macOS:** Zsh (`/bin/zsh`), Apple-Bash 3.2 (`/bin/bash`), Homebrew (`brew`) & MacPorts (`port`)
* **Linux:** Ubuntu, Debian, Linux Mint, Mageia & Kali Linux
* **Windows:** PowerShell 5.1 & PowerShell 7+ (nativ ohne Zusatztools)

---

## 🚀 Erstinstallation & Bereinigung

### Option A: Direkt über GitHub (ohne NAS)
**macOS & Linux:**
```bash
git clone https://github.com/Only4Demo/M1K3-DomQuery.git /tmp/M1K3-DomQuery && bash /tmp/M1K3-DomQuery/install.sh && rm -rf /tmp/M1K3-DomQuery
```
**Windows (PowerShell):**
```powershell
git clone https://github.com/Only4Demo/M1K3-DomQuery.git "\$env:TEMP\M1K3-DomQuery"; & "\(env:TEMP\M1K3-DomQuery\install.ps1"; Remove-Item "\)env:TEMP\M1K3-DomQuery" -Recurse -Force
```

### Option B: Vom NAS oder lokalen Ordner

### macOS & Linux
1. Im Terminal einmalig `install.sh` direkt aus dem Ordner `_M1K3-DomQuery` (z. B. vom eingehängten NAS) starten:
   ```bash
   bash /pfad/zu/_M1K3-DomQuery/install.sh
   ```
2. Danach einmalig `source ~/.zshrc` (bzw. `source ~/.bashrc` unter Linux) ausführen oder ein neues Terminal öffnen.

### Windows (PowerShell 5.1 & 7+)
1. Im Ordner `_M1K3-DomQuery` (auch direkt über UNC-Netzwerkpfade wie `\\NAS\...\_M1K3-DomQuery`) **`install.bat` per Doppelklick** starten.
2. Danach PowerShell / Windows Terminal neu öffnen *(bei Erstinstallation über UNC-Pfad einmalig `domq-update "\\NAS\...\_M1K3-DomQuery"` ausführen, damit der dauerhafte UNC-Pfad in `.source_path` gespeichert wird)*.

---

## 🔄 Updates einspielen (`domq-update`)

Sobald der Ordner `_M1K3-DomQuery` auf dem NAS (oder im Entwicklungsordner) aktualisiert wurde, genügt auf jedem Rechner im Terminal bzw. in PowerShell:
```bash
domq-update
```

---

## 🛠 Befehlsübersicht

1. **domq-all <domain1.tld> [domain2.tld ...]** – Prüft beliebige Endungen über direkte Registry-RDAP- & WHOIS-Schnittstellen.
2. **domq-combo "<w1,w2>" "<w3,w4>" "<tld>" [--all | -All]** – Kombiniert Wortlisten und prüft alle Varianten.
3. **domq-de <name1[.de]> [name2 ...]** – Prüft `.de`-Domains via DENIC RDAP (inkl. Umlauten, automatischer `redemptionPeriod`-Erkennung & Auto-Favoriten-Vormerkung).
4. **domq-dns <domain1.tld> [domain2 ...]** – Prüft DNS-Records (`A`, `AAAA`, `MX`, `NS`) sowie SSL/TLS-Zertifikat und Restlaufzeit.
5. **domq-dpma <marke1> [marke2 ...] [--open | -Open]** – Erzeugt direkte Markenrecherche-Links für DPMA (DE), EUIPO (EU) & WIPO (Int.) und öffnet sie optional im Browser.
7. **domq-export <csv|json> <befehl>** – Speichert Prüfergebnisse als CSV oder JSON nach `~/_/DomQuery`.
7. **domq-fav <add|list|check|del|clear> [domain ...]** – Verwaltet deine dauerhafte Domain-Merkliste (`~/.domquery/favorites.txt`) und prüft sie auf Wunsch erneut.
8. **domq-file <datei.txt> [--all | -All]** – Prüft Domain-Listen aus Textdateien inkl. Export.
9. **domq-gen <länge> [anzahl] [tld] [--check] [--hack <tld>] [--word <stamm>] [--real] [--all]** – Generiert deutsche Kunstwörter und prüft sie optional.
10. **domq-help** – Zeigt die farbige Befehlsübersicht im Terminal.
11. **domq-info <domain1[.de|.tld]> [domain2 ...]** – Zeigt RDAP-Status, Zeitstempel und Nameserver an.
12. **domq-price [--dach | --tech | --biz | --short | --all] <tld|domain> [tld2 ...]** – Vergleicht DE/EU-Marktpreise (EUR) und US-Richtwerte (USD).
13. **domq-release <version> [nachricht]** – *(Entwicklungs-Mac)* Aktualisiert Version/Doku, pusht zu GitHub und archiviert auf dem NAS.
14. **domq-set [--dach | --tech | --biz | --short | --all] <name1> [name2 ...]** – Prüft TLD-Sets (Standard, DACH, Tech, Business, Short 2-Buchstaben-ccTLDs, All = alle 35 TLDs).
15. **domq-test [basisname]** – Führt einen automatisierten Selbsttest aller Befehle durch (inkl. direkter Fehler-Detailausgabe im Terminal) und speichert das Ergebnis in `~/_/DomQuery/testlauf_test_YYYY-MM-DD_HH-MM-SS.log`.
16. **domq-th "<präfix>" "<suffix>" "<tld>" [--all | -All]** – Serienabfrage mit Fortschritt und Export nach `~/_/DomQuery`.
17. **domq-update [/pfad | --github | -Github]** – Aktualisiert `~/.domquery/` lokal/vom NAS oder von GitHub.
18. **domq-version** – Zeigt die installierte Toolkit-Version an.

> **Globale Parameter & Auto-Protokollierung:** Alle Domain-Meldungen (`✅ FREI`, `❌ BELEGT`, `⚠️`, `❓`) werden automatisch in `~/_/DomQuery/verlauf_<befehl>_YYYY-MM-DD_HH-MM-SS.log` protokolliert. Mit **`--belegt`** (`-Belegt`) werden `BELEGT`-Meldungen nur in der Protokolldatei ausgeblendet (im Terminal bleiben alle Meldungen sichtbar), mit **`--nolog`** (`-NoLog`) wird die Datei-Protokollierung deaktiviert. Jeder Befehlsaufruf beginnt zudem mit einem optischen Prompt-Header (`▶ domq-...`) samt Trennlinie (ideal bei verketteten Befehlen) und endet – ebenso wie jede Logdatei – mit einem kompakten Vorbehalts- und Rechtshinweis auf diese Bestimmungen.

> **⚖️ Hinweis zum Marken- & Namensrecht (Haftungsausschluss):** Dieses Toolkit prüft ausschließlich die **technische Verfügbarkeit** von Domains über RDAP-, WHOIS- und DNS-Schnittstellen. Eine als `✅ FREI` gemeldete Domain kann dennoch gegen bestehende **Marken-, Unternehmens-, Namens- oder Titelrechte** verstoßen. Vor einer Registrierung oder geschäftlichen Nutzung sollte stets eine eigenständige Recherche in einschlägigen Registern (z. B. **DPMA**, **EUIPO**, **WIPO** sowie Handelsregister) erfolgen. Alle Angaben und Abfrageergebnisse erfolgen ohne Gewähr.

> **📡 Hinweis zu Registry-Schnittstellen, Preisen & Datenschutz:** Alle Abfragen erfolgen direkt vom lokalen Endgerät an die offiziellen RDAP-, WHOIS- und DNS-Server; es werden keinerlei Daten an den Entwickler übertragen (Protokolle verbleiben lokal unter `~/_/DomQuery/`). Bei Serienabfragen (`domq-combo`, `domq-th`, `domq-file`, `domq-gen`) sind die jeweiligen **Nutzungsbedingungen und Rate-Limits der Registries** eigenverantwortlich einzuhalten. Alle Preisangaben in `domq-price` sind **unverbindliche Markt-Richtwerte** ohne Gewähr.

---

## 📄 Lizenz

Dieses Projekt steht unter der **MIT-Lizenz** (siehe Datei [`LICENSE`](LICENSE)).
