# AI GENERATED (Created with AI assistance)
# ==============================================================================
# M1K3-DomCheck – DOMAIN-CHECK TOOLKIT FÜR WINDOWS (PowerShell 5.1 & 7+)
# ==============================================================================

function Get-DomCheckOutDir {
    $out = Join-Path $env:USERPROFILE "_\DomCheck"
    if (-not (Test-Path $out)) { New-Item -ItemType Directory -Force -Path $out | Out-Null }
    return $out
}

function Get-HttpStatusCode([string]$Url) {
    try {
        $resp = Invoke-WebRequest -Uri $Url -Method Get -UseBasicParsing -ErrorAction Stop
        return [int]$resp.StatusCode
    } catch {
        if ($_.Exception.Response) { return [int]$_.Exception.Response.StatusCode }
        return 0
    }
}

function Expand-DomBrace([string]$Pattern) {
    if ($Pattern -match '^(.*?)\{([^{}]+)\}(.*)$') {
        $pre = $matches[1]; $inner = $matches[2]; $post = $matches[3]
        $items = @()
        foreach ($part in ($inner -split ',')) {
            if ($part -match '^([a-z])\.\.([a-z])$') {
                for ($c = [int][char]$matches[1]; $c -le [int][char]$matches[2]; $c++) { $items += [string][char]$c }
            } elseif ($part -match '^([0-9])\.\.([0-9])$') {
                for ($n = [int]$matches[1]; $n -le [int]$matches[2]; $n++) { $items += [string]$n }
            } else { $items += $part }
        }
        $res = @()
        foreach ($item in $items) { $res += Expand-DomBrace ($pre + $item + $post) }
        return $res
    }
    return @($Pattern)
}

function domcheckde {
    param([Parameter(ValueFromRemainingArguments=$true)][string[]]$Domains)
    if (-not $Domains -or $Domains.Count -eq 0) { Write-Host "Verwendung: domcheckde <domain1[.de]> [domain2 ...]"; return }
    $baseUrl = "https://" + "rdap.denic.de" + "/domain/"
    $idn = New-Object System.Globalization.IdnMapping
    foreach ($d in $Domains) {
        $domain = $d.ToLower().Trim()
        if ($domain -notmatch '\.') { $domain = "$domain.de" }
        try {
            $aceDomain = $idn.GetAscii($domain)
        } catch {
            Write-Host "❓ $domain -> Ungültiger Umlaut-/Domainname"; continue
        }
        if ($aceDomain -notmatch '^[a-z0-9]([a-z0-9-]*[a-z0-9])?\.de$') { Write-Host "❓ $domain -> Ungültig (nur .de erlaubt)"; continue }
        $code = Get-HttpStatusCode ($baseUrl + $aceDomain)
        switch ($code) {
            404 { Write-Host "✅ $domain ist FREI" }
            200 { Write-Host "❌ $domain ist BELEGT" }
            429 { Write-Host "⚠️  $domain -> Rate-Limit erreicht" }
            default { Write-Host "❓ $domain -> Fehler (HTTP-Code: $code)" }
        }
    }
}

function domcheckall {
    param([Parameter(ValueFromRemainingArguments=$true)][string[]]$Domains)
    if (-not $Domains -or $Domains.Count -eq 0) { Write-Host "Verwendung: domcheckall <domain1.tld> [domain2 ...]"; return }
    $baseUrl = "https://" + "rdap.org" + "/domain/"
    $idn = New-Object System.Globalization.IdnMapping
    foreach ($d in $Domains) {
        $domain = $d.ToLower().Trim()
        if ($domain.EndsWith(".de")) { domcheckde $domain; continue }
        try {
            $aceDomain = $idn.GetAscii($domain)
        } catch {
            Write-Host "❓ $domain -> Ungültiger Umlaut-/Domainname"; continue
        }
        if ($aceDomain -notmatch '^[a-z0-9]([a-z0-9-]*[a-z0-9])?(\.[a-z]{2,})+$') { Write-Host "❓ $domain -> Ungültiges Format"; continue }
        if ($aceDomain.EndsWith(".eu")) {
            try {
                $client = New-Object System.Net.Sockets.TcpClient("whois.eu", 43)
                $stream = $client.GetStream()
                $writer = New-Object System.IO.StreamWriter($stream); $writer.WriteLine($aceDomain); $writer.Flush()
                $reader = New-Object System.IO.StreamReader($stream); $euOut = $reader.ReadToEnd(); $client.Close()
                if ($euOut -match "(?i)Status:\s*AVAILABLE") { Write-Host "✅ $domain ist FREI" }
                elseif ($euOut -match "(?i)Status:\s*(NOT AVAILABLE|REGISTERED)|Name servers:|Registrar:") { Write-Host "❌ $domain ist BELEGT" }
                else { Write-Host "❓ $domain -> Fehler/Limit bei EURid" }
            } catch { Write-Host "❓ $domain -> Verbindungsfehler bei EURid" }
            continue
        }
        $code = Get-HttpStatusCode ($baseUrl + $aceDomain)
        switch ($code) {
            404 { Write-Host "✅ $domain ist FREI" }
            200 { Write-Host "❌ $domain ist BELEGT" }
            429 { Write-Host "⚠️  $domain -> Rate-Limit erreicht" }
            default { Write-Host "❓ $domain -> Fehler (HTTP-Code: $code)" }
        }
    }
}

function domcheckset {
    param([Parameter(ValueFromRemainingArguments=$true)][string[]]$Names)
    if (-not $Names -or $Names.Count -eq 0) { Write-Host "Verwendung: domcheckset <name1> [name2 ...]"; return }
    foreach ($n in $Names) {
        $base = ($n -split '\.')[0]
        foreach ($tld in @("de", "com", "net", "org", "info", "eu", "bayern")) { domcheckall "$base.$tld" }
    }
}


function domcheckth {
    param([string]$Prefix, [string]$Suffix = "", [string]$Tld, [switch]$All)
    if (-not $Prefix -or -not $Tld) { Write-Host 'Verwendung: domcheckth "<präfix>" "<suffix>" "<tld>" [-All]'; return }
    $cleanTld = $Tld.TrimStart('.')
    $prefixes = Expand-DomBrace $Prefix
    $count = $prefixes.Count; $current = 0; $found = 0
    $ts = Get-Date -Format "yyyy-MM-dd_HH-mm-ss"
    $safeSuffix = if ($Suffix) { $Suffix } else { "nosuffix" }
    $outFile = Join-Path (Get-DomCheckOutDir) "freie_domains_${safeSuffix}_${cleanTld}_${ts}.txt"
    Write-Host "🔍 Starte Prüfung von $count Kombination(en) für *$Suffix.$cleanTld ..."
    foreach ($p in $prefixes) {
        $current++; $domain = "$p$Suffix.$cleanTld"
        Write-Host -NoNewline "`r⏳ [$current/$count] Prüfe $domain (Frei bisher: $found)...   "
        $res = (domcheckall $domain 6>&1 | Out-String).Trim()
        if ($res -match "✅") { Write-Host "`r$res                              "; Add-Content -Path $outFile -Value $domain -Encoding UTF8; $found++ }
        elseif ($res -match "⚠️|❓" -or $All) { Write-Host "`r$res                              " }
        if ($count -gt 5) { Start-Sleep -Milliseconds 600 }
    }
    Write-Host "`r🏁 Fertig ($count geprüft). $found freie Domain(s) gefunden.          "
    if ($found -gt 0) { Write-Host "💾 Gespeichert unter: $outFile" }
}

function domcheckfile {
    param([string]$FilePath, [switch]$All)
    if (-not $FilePath) { Write-Host "Verwendung: domcheckfile <pfad\zur\datei.txt> [-All]"; return }
    if (-not (Test-Path $FilePath)) { $alt = Join-Path (Get-DomCheckOutDir) $FilePath; if (Test-Path $alt) { $FilePath = $alt } }
    if (-not (Test-Path $FilePath)) { Write-Host "❌ Datei nicht gefunden: $FilePath"; return }
    $domains = [System.Collections.Generic.List[string]]::new()
    $rawLines = 0
    foreach ($line in [System.IO.File]::ReadLines((Resolve-Path $FilePath))) {
        $rawLines++
        $l = $line.Trim()
        if ($l -and -not $l.StartsWith("#")) { $domains.Add($l) }
        if ($rawLines % 50 -eq 0) {
            Write-Host -NoNewline "`r📖 Lese Datei ein: $rawLines Zeilen ($($domains.Count) gültige Domains)...   "
        }
    }
    $count = $domains.Count
    if ($count -eq 0) { Write-Host "`r⚠️  Keine gültigen Domains gefunden (aus $rawLines Zeilen).          "; return }
    $current = 0; $found = 0
    $ts = Get-Date -Format "yyyy-MM-dd_HH-mm-ss"
    $outFile = Join-Path (Get-DomCheckOutDir) "freie_aus_liste_${ts}.txt"
    Write-Host "`r🔍 Starte Prüfung von $count Domain(s) (aus $rawLines Zeilen in '$(Split-Path $FilePath -Leaf)') ...          "
    foreach ($d in $domains) {
        $current++; $domain = if ($d -notmatch '\.') { "$d.de" } else { $d }
        Write-Host -NoNewline "`r⏳ [$current/$count] Prüfe $domain (Frei bisher: $found)...   "
        $res = (domcheckall $domain 6>&1 | Out-String).Trim()
        if ($res -match "✅") { Write-Host "`r$res                              "; Add-Content -Path $outFile -Value $domain -Encoding UTF8; $found++ }
        elseif ($res -match "⚠️|❓" -or $All) { Write-Host "`r$res                              " }
        if ($count -gt 5) { Start-Sleep -Milliseconds 600 }
    }
    Write-Host "`r🏁 Fertig ($count geprüft). $found freie Domain(s) gefunden.          "
    if ($found -gt 0) { Write-Host "💾 Gespeichert unter: $outFile" }
}

function domcheckupdate {
    param([string]$SourceDir)
    if (-not $SourceDir) {
        $savedFile = Join-Path $env:USERPROFILE ".domcheck\.source_path"
        if (Test-Path $savedFile) {
            $saved = (Get-Content $savedFile -Raw).Trim()
            if ($saved -and (Test-Path (Join-Path $saved "install.ps1"))) { $SourceDir = $saved }
        }
    }
    if (-not $SourceDir) {
        $desktop = [Environment]::GetFolderPath("Desktop")
        foreach ($c in @((Join-Path $env:USERPROFILE "Developer\_M1K3-DomCheck"), (Join-Path $desktop "_M1K3-DomCheck"), (Join-Path $env:USERPROFILE "Downloads\_M1K3-DomCheck"))) {
            if (Test-Path (Join-Path $c "install.ps1")) { $SourceDir = $c; break }
        }
    }
    if (-not $SourceDir -or -not (Test-Path (Join-Path $SourceDir "install.ps1"))) { Write-Host "❌ Kein Update-Ordner gefunden."; return }
    & (Join-Path $SourceDir "install.ps1"); . $PROFILE
    Write-Host "🔄 Toolkit wurde neu geladen!"
}

function domcheckhelp {
    Write-Host @"

🌐 M1K3-DomCheck ($(if (Test-Path "$env:USERPROFILE\.domcheck\VERSION") { (Get-Content "$env:USERPROFILE\.domcheck\VERSION" -Raw).Trim() } else { 'v1.0.0' })) – BEFEHLE (AI GENERATED)
Plattformen: Windows PowerShell, macOS & Linux | Ausgabe: %USERPROFILE%\_\DomCheck\
======================================================================
1. domcheckde <name1[.de]> [name2 ...]
2. domcheckall <domain1.tld> [domain2.tld ...]
3. domcheckset <name1> [name2 ...]
4. domcheckth "<präfix>" "<suffix>" "<tld>" [-All]
   Beispiele: domcheckth "{{a..z},{0..9}}" "th" "de"
              domcheckth "{{a..z},{0..9}}{{a..z},{0..9},-}" "th" "de"
5. domcheckfile <pfad\zur\datei.txt> [-All]   (sucht auch in _\DomCheck)
6. domcheckgen <länge> [anzahl=20] [tld=de] [-Check] [-Dehack] [-Real] [-All]
   macOS/Linux: domcheckgen <länge> [anzahl] [tld] [--check] [--dehack] [--real] [--all]
7. domcheckupdate [C:\Pfad\zu\_M1K3-DomCheck]   (nutzt gespeicherten NAS-/Quellpfad)
8. domcheckhelp
======================================================================
"@
}

# 8. Deutscher Kunstwort- & Markennamen-Generator (Länge n)
function domcheckgen {
    param([int]$Length, [int]$Count = 20, [string]$Tld = "de", [switch]$Check, [switch]$Dehack, [switch]$Real, [switch]$All)
    if ($Length -lt 2 -or $Length -gt 20) { Write-Host 'Verwendung: domcheckgen <Länge 2..20> [Anzahl=20] [Tld=de] [-Check] [-Dehack] [-All]'; return }
    if ($Dehack -and $Length -lt 3) { Write-Host '❓ Für -Dehack muss die Gesamtlänge mindestens 3 Zeichen betragen.'; return }

    $matched = [System.Collections.Generic.HashSet[string]]::new()
    $dictFile = Join-Path $env:USERPROFILE ".domcheck\de_words.txt"
    if (Test-Path $dictFile) {
        foreach ($line in (Get-Content $dictFile -Encoding UTF8)) {
            foreach ($w in ($line.ToLower() -split '\s+')) {
                if ($w.Length -eq $Length -and $w -match '^[a-zäöüß]+$') {
                    if ($Dehack) { if ($w.EndsWith("de")) { [void]$matched.Add(($w.Substring(0, $w.Length - 2)) + ".de") } }
                    else { [void]$matched.Add($w) }
                }
            }
        }
    }

    $results = [System.Collections.Generic.HashSet[string]]::new()
    if ($matched.Count -gt 0) {
        foreach ($m in ($matched | Get-Random -Count ([Math]::Min($Count, $matched.Count)))) { [void]$results.Add($m) }
    }

    if ($results.Count -lt $Count -and -not $Real) {
        $effLen = if ($Dehack) { $Length - 2 } else { $Length }
        $onsets = @("b","d","f","g","h","j","k","l","m","n","p","r","s","t","v","w","z","br","dr","fl","fr","gl","gr","kl","kr","pl","pr","sch","sp","st","tr")
        $nuclei = @("a","e","i","o","u","ä","ö","ü","au","ei","eu")
        $codas  = @("l","m","n","r","s","ß","t","x","el","en","er","es","ik","in","io","is","it","ix","on","or","os","um","us")
        $vowels = @("a","e","i","o","u","ä","ö","ü")
        $att = 0
        while ($results.Count -lt $Count -and $att -lt ($Count * 500)) {
            $att++; $w = ""
            while ($w.Length -lt $effLen) {
                $rem = $effLen - $w.Length
                if ($w.Length -eq 0) { $pool = @($onsets + $nuclei | Where-Object { $_.Length -le $rem }) }
                elseif ($vowels -contains $w.Substring($w.Length - 1, 1)) { $pool = @($onsets + $codas | Where-Object { $_.Length -le $rem }) }
                else { $pool = @($nuclei | Where-Object { $_.Length -le $rem }) }
                if ($pool.Count -eq 0) { break }
                $w += ($pool | Get-Random)
            }
            if ($w.Length -eq $effLen -and $w -notmatch '(aa|ee|ii|oo|uu|yy|ää|öö|üü|ßß)') {
                if ($Dehack) { [void]$results.Add("$w.de") } else { [void]$results.Add($w) }
            }
        }
    }

    $items = @($results | Sort-Object)
    $ts = Get-Date -Format "yyyy-MM-dd_HH-mm-ss"
    $tag = if ($Dehack) { "dehack" } else { "woerter" }

    if (-not $Check) {
        $listFile = Join-Path (Get-DomCheckOutDir) "generierte_${tag}_${Length}z_$($items.Count)x_${ts}.txt"
        Write-Host "🇩🇪 $($items.Count) generierte Einträge ($Length Zeichen):"
        foreach ($item in $items) { Write-Host "   $item"; Add-Content -Path $listFile -Value $item -Encoding UTF8 }
        Write-Host "💾 Wortliste gespeichert unter: $listFile"; return
    }

    $cleanTld = $Tld.TrimStart('.'); $current = 0; $found = 0
    $outFile = Join-Path (Get-DomCheckOutDir) "freie_gen_${tag}_${Length}z_$($items.Count)x_${ts}.txt"
    Write-Host "🔍 Prüfe $($items.Count) generierte Einträge ($Length Zeichen) ..."
    foreach ($item in $items) {
        $current++; $domain = if ($item -match '\.') { $item } else { "$item.$cleanTld" }
        Write-Host -NoNewline "`r⏳ [$current/$($items.Count)] Prüfe $domain (Frei bisher: $found)...   "
        $res = (domcheckall $domain 6>&1 | Out-String).Trim()
        if ($res -match "✅") { Write-Host "`r$res                              "; Add-Content -Path $outFile -Value $domain -Encoding UTF8; $found++ }
        elseif ($res -match "⚠️|❓" -or $All) { Write-Host "`r$res                              " }
        if ($items.Count -gt 5) { Start-Sleep -Milliseconds 600 }
    }
    Write-Host "`r🏁 Fertig ($($items.Count) geprüft). $found freie Domain(s) gefunden.          "
    if ($found -gt 0) { Write-Host "💾 Gespeichert unter: $outFile" }
}
