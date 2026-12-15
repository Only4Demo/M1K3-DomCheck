# AI GENERATED (Created with AI assistance)
param([switch]$Purge)

Write-Host "🧹 Starte Deinstallation von M1K3-DomQuery..." -ForegroundColor Cyan
$dirs = @((Join-Path $HOME ".domquery"), (Join-Path $HOME ".domcheck"))
foreach ($d in $dirs) { if (Test-Path $d) { Remove-Item $d -Recurse -Force -ErrorAction SilentlyContinue } }

$profiles = @(
    $PROFILE,
    (Join-Path $HOME "Documents\PowerShell\Microsoft.PowerShell_profile.ps1"),
    (Join-Path $HOME "Documents\WindowsPowerShell\Microsoft.PowerShell_profile.ps1")
) | Select-Object -Unique

foreach ($p in $profiles) {
    if ($p -and (Test-Path $p)) {
        $lines = Get-Content $p -Encoding UTF8 | Where-Object { $_ -notmatch 'M1K3-DomQuery|M1K3-DomCheck|\.domquery|\.domcheck|domquery\.ps1|domain_check_toolkit\.ps1' }
        Set-Content -Path $p -Value $lines -Encoding UTF8
    }
}

Get-ChildItem Function:\domq-* -ErrorAction SilentlyContinue | Remove-Item -Force -ErrorAction SilentlyContinue
Get-ChildItem Function:\domchk-* -ErrorAction SilentlyContinue | Remove-Item -Force -ErrorAction SilentlyContinue

$logDir = Join-Path (Join-Path $HOME "_") "DomQuery"
if ($Purge -and (Test-Path $logDir)) {
    Remove-Item $logDir -Recurse -Force -ErrorAction SilentlyContinue
    Write-Host "🗑️  Verlaufs- & Export-Ordner (~\_\DomQuery) entfernt." -ForegroundColor Yellow
} elseif (Test-Path $logDir) {
    Write-Host "ℹ️  Deine Protokolle & Exports unter ~\_\DomQuery blieben erhalten (für Komplett-Löschung: -Purge)."
}

Write-Host "✅ M1K3-DomQuery wurde vollständig entfernt." -ForegroundColor Green
