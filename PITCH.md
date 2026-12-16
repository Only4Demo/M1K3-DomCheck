# 🌐 M1K3-DomQuery (`DomQuery.de`) — Projekt-Vorstellung & Pitch Deck

---

## Folie 1: Das Problem
* **Fragmentierte Recherche:** Domain-Verfügbarkeit, Preise, DNS/SSL, Markenregister (DPMA/EUIPO/WIPO) und Social-Media-Handles erfordern heute 6–8 verschiedene Websites.
* **Zeitverlust & Medienbrüche:** Jeder Namenskandidat kostet 15–20 Minuten manuelles Copy & Paste – ohne vergleichbare Gesamtsicht für Kunden oder Teams.
* **Datenschutz-Risiko:** Viele Online-Domain-Checker loggen Suchanfragen oder verkaufen Leads weiter.

---

## Folie 2: Die Lösung — M1K3-DomQuery (`v4.17.0`)
* **Ein Terminal-Toolkit für alles:** 28 spezialisierte Befehle für macOS (Zsh/Bash), Linux und Windows (PowerShell 5.1 & 7+).
* **Echtzeit & offiziell:** Direkte Abfragen gegen offizielle RDAP-, WHOIS- und DNS-Server – voller Umlaut-/IDN-Support (`ä, ö, ü, ß`).
* **Zero-Tracking:** 100 % lokale Ausführung, keinerlei Telemetrie oder Datenabfluss.

---

## Folie 3: Kern-Highlights in der Praxis
* **`domq-matrix`:** Vergleicht beliebig viele Namenskandidaten nebeneinander inkl. Paketpreis-Summierung & Social-Check.
* **`domq-check --full`:** All-in-One Audit für DACH-TLDs, Preise, DNS/E-Mail-Security (SPF/DMARC/DKIM/CAA/MTA-STS/BIMI), Marken & Typosquatting.
* **`domq-export html`:** Erzeugt auf Knopfdruck präsentationsfertige **HTML-Pitch-Reports** inkl. EU-AI-Act-Transparenzhinweis.

---

## Folie 4: Sicherheit, Integrität & Betrieb
* **Kryptografisch verifiziert:** Jedes Release wird per `SHA256SUMS` signiert und beim Update (`domq-update`) automatisch geprüft.
* **Selbsttest integriert:** `domq-test` prüft alle 25 Kernfunktionen vollautomatisch.
* **Nahtlose Updates:** Funktioniert sowohl aus GitHub als auch aus lokalen/NAS-Ordnern (inkl. Windows-UNC-Pfaden).

---

## Folie 5: Schnellstart & Links
* **Website & Live-Konfigurator:** [https://domquery.de](https://domquery.de)
* **GitHub Repository:** [https://github.com/Only4Demo/M1K3-DomQuery](https://github.com/Only4Demo/M1K3-DomQuery)
* **Installation (macOS / Linux):**
  ```bash
  git clone https://github.com /tmp/M1K3-DomQuery && bash /tmp/M1K3-DomQuery/install.sh && rm -rf /tmp/M1K3-DomQuery
  ```

* **Installation (Windows PowerShell):**
  ```powershell
  git clone https://github.com/Only4Demo/M1K3-DomQuery.git "$env:TEMP\M1K3-DomQuery"; & "$env:TEMP\M1K3-DomQuery\install.ps1"; Remove-Item "$env:TEMP\M1K3-DomQuery" -Recurse -Force
  ```
