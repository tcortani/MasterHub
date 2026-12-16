# Installs the bundled MasterHub cockpit profiles without overwriting user settings.
$ErrorActionPreference = "Stop"
$source = Join-Path $PSScriptRoot "Profiles"
$destination = Join-Path $env:APPDATA "MasterHub\profiles"
$files = @("star-citizen-cockpit.json", "personal-controls.json")

if (-not (Test-Path $source)) { throw "Profiles folder not found beside this script: $source" }
$missing = @($files | Where-Object { -not (Test-Path (Join-Path $source $_)) })
if ($missing.Count -gt 0) { throw "Missing profile file(s): $($missing -join ', ')" }

$running = Get-Process -Name "MasterHub.Avalonia" -ErrorAction SilentlyContinue
if ($running) { throw "Close MasterHub before installing profiles, then run this script again." }

New-Item -ItemType Directory -Path $destination -Force | Out-Null
$existing = @($files | Where-Object { Test-Path (Join-Path $destination $_) })
if ($existing.Count -gt 0) {
    $backup = Join-Path $destination ("backup-before-star-citizen-" + (Get-Date -Format "yyyyMMdd-HHmmss"))
    New-Item -ItemType Directory -Path $backup -Force | Out-Null
    foreach ($file in $existing) {
        Copy-Item (Join-Path $destination $file) (Join-Path $backup $file) -Force
    }
    Write-Host "Existing matching Star Citizen profiles backed up to: $backup"
}

foreach ($file in $files) {
    Copy-Item (Join-Path $source $file) (Join-Path $destination $file) -Force
    Write-Host "Installed Star Citizen profile: $file"
}

$settingsPath = Join-Path (Split-Path $destination -Parent) "settings.json"
if (-not (Test-Path $settingsPath)) {
    $firstRunSettings = @{
        ActiveProfileId = "personal-controls"
        AppSettings = @{
            LanguageCode = "en"
            AutoSwitchProfiles = $false
        }
    }
    $json = $firstRunSettings | ConvertTo-Json -Depth 5
    [System.IO.File]::WriteAllText($settingsPath, $json, [System.Text.UTF8Encoding]::new($false))
    Write-Host "Created first-run settings: English interface and Star Citizen Personal Controls as the editable home profile."
} else {
    Write-Host "Existing settings.json preserved."
}

Write-Host ""
Write-Host "Both Star Citizen profiles are installed. Open MasterHub: Star Citizen - Personal Controls is the starting profile. Star Citizen - Ship Controls is included as a built-in companion profile. Both can be edited; press the dial to switch between them."

