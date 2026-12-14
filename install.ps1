# AI GENERATED (Created with AI assistance)
$ErrorActionPreference = "Stop"
$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$TargetDir = Join-Path $env:USERPROFILE ".domcheck"

Write-Host "🧹 Bereinige alte Dateien, Ordner und PowerShell-Profile..."
New-Item -ItemType Directory -Force -Path $TargetDir | Out-Null
Remove-Item "$env:USERPROFILE\.domcheck\PROMPT_FORTSETZUNG.md","$env:USERPROFILE\.domcheck\PROMPT_FORTSETZUNGS.md" -Force -ErrorAction SilentlyContinue
New-Item -ItemType Directory -Force -Path (Join-Path $env:USERPROFILE "_\DomCheck") | Out-Null
Set-Content -Path (Join-Path $TargetDir ".source_path") -Value $ScriptDir -Encoding UTF8
Get-ChildItem -Path $ScriptDir -File | ForEach-Object { Copy-Item -Path $_.FullName -Destination (Join-Path $TargetDir $_.Name) -Force }

$Desktop = [Environment]::GetFolderPath("Desktop")
$Downloads = Join-Path $env:USERPROFILE "Downloads"
foreach ($base in @($env:USERPROFILE, $Desktop, $Downloads)) {
    if ($base -and (Test-Path $base)) {
        foreach ($old in @("Domain_Check_Backups", "_DomainCheckBackup", "_DomCheckSAFE", "_M1K3-DomCheck")) {
            $cand = Join-Path $base $old
            if ((Test-Path $cand) -and ($cand -ne $ScriptDir)) { Remove-Item -Path $cand -Recurse -Force -ErrorAction SilentlyContinue }
        }
    }
}

$Docs = [Environment]::GetFolderPath("MyDocuments")
$Profiles = @(
    $PROFILE,
    (Join-Path $Docs "WindowsPowerShell\Microsoft.PowerShell_profile.ps1"),
    (Join-Path $Docs "PowerShell\Microsoft.PowerShell_profile.ps1")
) | Select-Object -Unique

$ActivePs1 = Join-Path $TargetDir "domain_check_toolkit.ps1"
$Block = "`r`n# >>> DOMCHECK TOOLKIT >>>`r`nif (Test-Path `"$ActivePs1`") { . `"$ActivePs1`" }`r`n# <<< DOMCHECK TOOLKIT <<<"

foreach ($prof in $Profiles) {
    $pDir = Split-Path -Parent $prof
    if (-not (Test-Path $pDir)) { New-Item -ItemType Directory -Force -Path $pDir | Out-Null }
    if (-not (Test-Path $prof)) { New-Item -ItemType File -Force -Path $prof | Out-Null }
    $Content = Get-Content -Path $prof -Raw -ErrorAction SilentlyContinue
    if ($null -eq $Content) { $Content = "" }
    $Content = [regex]::Replace($Content, "(?s)# >>> DOMCHECK TOOLKIT >>>.*?# <<< DOMCHECK TOOLKIT <<<\r?\n*", "").TrimEnd()
    Set-Content -Path $prof -Value ($Content + "`r`n" + $Block) -Encoding UTF8
    Write-Host "✅ Profil aktualisiert: $prof"
}
