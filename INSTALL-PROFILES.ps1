# Installs the bundled MasterHub cockpit profiles without overwriting user settings.
$ErrorActionPreference = "Stop"
$source = Join-Path $PSScriptRoot "Profiles"
$destination = Join-Path $env:APPDATA "MasterHub\profiles"
$files = @("star-citizen-cockpit.json", "desktop.json")

if (-not (Test-Path $source)) { throw "Profiles folder not found beside this script: $source" }
$missing = @($files | Where-Object { -not (Test-Path (Join-Path $source $_)) })
if ($missing.Count -gt 0) { throw "Missing profile file(s): $($missing -join ', ')" }

$running = Get-Process -Name "MasterHub.Avalonia" -ErrorAction SilentlyContinue
if ($running) { throw "Close MasterHub before installing profiles, then run this script again." }

New-Item -ItemType Directory -Path $destination -Force | Out-Null
$existing = @($files | Where-Object { Test-Path (Join-Path $destination $_) })
if ($existing.Count -gt 0) {
    $backup = Join-Path $destination ("backup-before-cockpit-" + (Get-Date -Format "yyyyMMdd-HHmmss"))
    New-Item -ItemType Directory -Path $backup -Force | Out-Null
    foreach ($file in $existing) {
        Copy-Item (Join-Path $destination $file) (Join-Path $backup $file) -Force
    }
    Write-Host "Existing matching profiles backed up to: $backup"
}

foreach ($file in $files) {
    Copy-Item (Join-Path $source $file) (Join-Path $destination $file) -Force
    Write-Host "Installed $file"
}

$settingsPath = Join-Path (Split-Path $destination -Parent) "settings.json"
if (-not (Test-Path $settingsPath)) {
    $firstRunSettings = @{
        ActiveProfileId = "desktop"
        AppSettings = @{
            LanguageCode = "en"
            AutoSwitchProfiles = $true
        }
    }
    $json = $firstRunSettings | ConvertTo-Json -Depth 5
    [System.IO.File]::WriteAllText($settingsPath, $json, [System.Text.UTF8Encoding]::new($false))
    Write-Host "Created first-run settings: English interface and Desktop fallback."
} else {
    Write-Host "Existing settings.json preserved."
}

Write-Host ""
Write-Host "Profiles installed. Open MasterHub and select 'Desktop' as the normal fallback profile. When Star Citizen becomes the foreground app, Smart Profiles switches to 'Star Citizen - Cockpit'."
Write-Host "Press the dial/encoder to switch between them."
