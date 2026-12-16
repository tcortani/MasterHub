$ErrorActionPreference = "Stop"
$root = Split-Path -Parent $MyInvocation.MyCommand.Path
$deckSource = Get-Content (Join-Path $root "engine/src/MasterHub.Core/Actions/DeckActionType.cs") -Raw
$audioSource = Get-Content (Join-Path $root "engine/src/MasterHub.Core/Audio/AudioSessionItem.cs") -Raw
$faderSource = Get-Content (Join-Path $root "engine/src/MasterHub.Avalonia/ViewModels/Canvas/CanvasViewModel.ControlInput.cs") -Raw
if ($faderSource -notmatch "IsStarCitizenForeground" -or $faderSource -notmatch "HandleStarCitizenFader" -or $faderSource -notmatch "HotkeySendMode.ForGames" -or $faderSource -notmatch "GetWindowThreadProcessId") {
    throw "Star Citizen fader handling must use foreground-window gating and game scan-code hotkeys."
}
$deckBody = [regex]::Match($deckSource, 'public enum DeckActionType\s*\{(?<body>[\s\S]*?)\n\}').Groups["body"].Value
$rollerBody = [regex]::Match($deckSource, 'public enum RollerActionType\s*\{(?<body>[\s\S]*?)\n\}').Groups["body"].Value
$audioBody = [regex]::Match($audioSource, 'enum AudioTargetType\s*\{(?<body>[\s\S]*?)\n\}').Groups["body"].Value
if (-not $deckBody -or -not $rollerBody -or -not $audioBody) { throw "Could not read engine action enums." }
$deckNames = @([regex]::Matches($deckBody, '(?m)^\s*([A-Za-z][A-Za-z0-9_]*)\s*(?:=\s*\d+)?\s*,?') | ForEach-Object { $_.Groups[1].Value })
$rollerNames = @([regex]::Matches($rollerBody, '(?m)^\s*([A-Za-z][A-Za-z0-9_]*)\s*(?:=\s*\d+)?\s*,?') | ForEach-Object { $_.Groups[1].Value })
$audioNames = @([regex]::Matches($audioBody, '(?m)^\s*([A-Za-z][A-Za-z0-9_]*)\s*(?:=\s*\d+)?\s*,?') | ForEach-Object { $_.Groups[1].Value })

$profiles = @(
    @{ Path = Join-Path $root "Profiles/star-citizen-cockpit.json"; Id = "star-citizen-cockpit"; Name = "Star Citizen - Ship Controls"; Other = "personal-controls" },
    @{ Path = Join-Path $root "Profiles/personal-controls.json"; Id = "personal-controls"; Name = "Star Citizen - Personal Controls"; Other = "star-citizen-cockpit" }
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
    $invalidDeckActions = @($p.Keys | Where-Object { $_.Action -notin $deckNames })
    $invalidDeckActions += @($p.Knobs | Where-Object { $_.PressAction -notin $deckNames })
    if ($p.Dial.PressAction -notin $deckNames) { throw "$($item.Name) has an invalid dial press action." }
    if ($invalidDeckActions.Count -gt 0) { throw "$($item.Name) contains an unknown key/knob action." }
    if (@($p.Rollers | Where-Object { $_.Action -notin $rollerNames }).Count -gt 0) { throw "$($item.Name) contains an unknown roller action." }
    if (@($p.Knobs | Where-Object { $_.RotateAction -notin $rollerNames }).Count -gt 0) { throw "$($item.Name) contains an unknown knob rotation action." }
    if ($p.Dial.RotateAction -notin $rollerNames) { throw "$($item.Name) contains an unknown dial rotation action." }
    if (@($p.Sliders | Where-Object { $_.TargetType -notin $audioNames }).Count -gt 0) { throw "$($item.Name) contains an unknown fader target type." }
    if ($p.Dial.PressAction -ne "GoToProfile" -or $p.Dial.PressActionParameter -ne $item.Other) {
        throw "$($item.Name) dial must switch to $($item.Other)."
    }
    if ($p.Dial.RotateAction -ne "None") { throw "$($item.Name) dial rotation must remain unassigned." }
    if ($p.Dial.DisplayWidget -ne "CommandBridge") { throw "$($item.Name) must enable the Command Bridge dial display." }
    if ($item.Id -eq "personal-controls") {
        if (@($p.Keys | Where-Object { $_.Action -ne "Hotkey" -or [string]::IsNullOrWhiteSpace($_.ActionParameter) }).Count -gt 0) { throw "Personal Controls must have 15 assigned Star Citizen hotkeys." }
        if (@($p.Pages[0].Keys | Where-Object { $_.Action -ne "Hotkey" -or [string]::IsNullOrWhiteSpace($_.ActionParameter) }).Count -gt 0) { throw "Personal Controls page 1 must have 15 assigned Star Citizen hotkeys." }
    }
    if ($item.Id -eq "star-citizen-cockpit") {
        $expectedFaders = @(
            "SC|ENGINES|F6|Alt+F6",
            "SC|SHIELDS|F7|Alt+F7",
            "SC|WEAPONS|F5|Alt+F5",
            "SC|SPEED LIMITER|Alt+F8|Alt+F9",
            "SC|ACCELERATION LIMITER|Alt+F10|Alt+F11"
        )
        for ($i = 0; $i -lt 5; $i++) {
            if ($p.Sliders[$i].Index -ne $i -or $p.Sliders[$i].TargetType -ne "Process" -or $p.Sliders[$i].TargetProcessName -ne $expectedFaders[$i]) {
                throw "$($item.Name) fader $($i + 1) does not match its approved Star Citizen assignment."
            }
        }
    } else {
        if (@($p.Sliders | Where-Object { $_.TargetType -ne "None" }).Count -gt 0) { throw "$($item.Name) faders must remain unassigned outside the Star Citizen cockpit profile." }
    }
    if (@($p.Rollers | Where-Object { $_.Action -ne "None" }).Count -gt 0) { throw "$($item.Name) rollers must remain unused." }
    if (@($p.Knobs | Where-Object { $_.RotateAction -ne "None" -or $_.PressAction -ne "None" }).Count -gt 0) { throw "$($item.Name) knobs must remain unassigned until game input support exists." }
    $indices = @($p.Keys | ForEach-Object { [int]$_.Index } | Sort-Object)
    if (($indices -join ",") -ne "0,1,2,3,4,5,6,7,8,9,10,11,12,13,14") {
        throw "$($item.Name) key indices are not a complete 0-14 set."
    }
    Write-Host "PASS: $($item.Name) — 15 keys, game-only profile, no desktop controls, rollers unused, dial profile toggle."
}
