$ErrorActionPreference = "Stop"
$root = Split-Path -Parent $MyInvocation.MyCommand.Path
$profiles = @(
    @{ Path = Join-Path $root "Profiles/star-citizen-cockpit.json"; Id = "star-citizen-cockpit"; Name = "Star Citizen - Cockpit"; Other = "desktop" },
    @{ Path = Join-Path $root "Profiles/desktop.json"; Id = "desktop"; Name = "Desktop"; Other = "star-citizen-cockpit" }
)
foreach ($item in $profiles) {
    if (-not (Test-Path $item.Path)) { throw "Missing profile: $($item.Path)" }
    $p = Get-Content $item.Path -Raw | ConvertFrom-Json
    if ($p.Id -ne $item.Id) { throw "Unexpected profile id in $($item.Path)" }
    if ($p.Name -ne $item.Name) { throw "Unexpected profile name in $($item.Path)" }
    if (@($p.Keys).Count -ne 15) { throw "$($item.Name) must contain exactly 15 keys." }
    if (@($p.Pages).Count -lt 1 -or @($p.Pages[0].Keys).Count -ne 15) { throw "$($item.Name) page 1 must contain 15 keys." }
    if (@($p.Sliders).Count -ne 5) { throw "$($item.Name) must contain 5 faders." }
    if (@($p.Rollers).Count -ne 2) { throw "$($item.Name) must contain 2 rollers." }
    if (@($p.Knobs).Count -ne 3) { throw "$($item.Name) must contain 3 knobs." }
    if ($p.Dial.PressAction -ne "GoToProfile" -or $p.Dial.PressActionParameter -ne $item.Other) {
        throw "$($item.Name) dial must switch to $($item.Other)."
    }
    if ($p.Dial.RotateAction -eq "Modes") {
        throw "$($item.Name) dial cannot use Modes while its press is assigned to profile switching."
    }
    if ($item.Id -eq "star-citizen-cockpit") {
        if (-not (@($p.SmartRules | Where-Object { $_.ProcessName -eq "StarCitizen.exe" -and $_.ProfileId -eq $item.Id -and $_.IsEnabled }).Count -gt 0)) {
            throw "Star Citizen profile must auto-activate for StarCitizen.exe."
        }
    }
    $indices = @($p.Keys | ForEach-Object { [int]$_.Index } | Sort-Object)
    if (($indices -join ",") -ne "0,1,2,3,4,5,6,7,8,9,10,11,12,13,14") {
        throw "$($item.Name) key indices are not a complete 0-14 set."
    }
    Write-Host "PASS: $($item.Name) — 15 keys, 5 faders, 2 rollers, 3 knobs, dial profile toggle."
}
