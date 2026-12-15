# Star Citizen deck layout

The current profile file is `Star-Citizen-Cockpit-profile.json`. It is a configuration draft for the pinned MasterHub engine. It is not a verified in-game keybind export. Confirm each key against the current Star Citizen **Options → Keybindings** screen before relying on it.

## LCD keys — 3 × 5

| Position | Label | Current configured key |
|---:|---|---|
| 1 | MOBIGLAS | F1 |
| 2 | STARMAP | F2 |
| 3 | COMMS | F11 |
| 4 | CAMERA | F4 |
| 5 | LANDING | N |
| 6 | VTOL | K |
| 7 | LIGHTS | L |
| 8 | DECOUPLE | C |
| 9 | NAV MODE | B |
| 10 | CHAFF | J |
| 11 | DECOY | H |
| 12 | GIMBAL | G |
| 13 | POWER | U |
| 14 | ENGINES | I |
| 15 | SHIELDS | O |

All 15 keys use the engine's game-oriented hotkey send mode with a 50 ms hold. Their assignments must still be checked against the user's in-game bindings; do not assume every default remains unchanged across game updates or custom control profiles.

## Five faders

| Fader | Assignment | Notes |
|---:|---|---|
| 1 | Windows master playback | Main speaker/headphone output level |
| 2 | Windows master recording | Microphone input level |
| 3 | Foreground application volume | Controls whichever app is in the foreground |
| 4 | Everything else audio | Audio sessions not assigned to another profile slider |
| 5 | Unassigned | Reserved; intentionally not mapped to an unknown function |

These are Windows audio controls, not ship power, shield, or engine-throttle controls.

## Two rollers

- Roller 1: Windows master volume.
- Roller 2: MasterHub device brightness.

## Three knobs

- Knob 1: master volume; press toggles master mute.
- Knob 2: foreground application volume.
- Knob 3: MasterHub device brightness.

## Dial display / encoder

- Display widget: clock.
- Rotation adjusts Windows master volume.
- Press switches to the Desktop profile; pressing again returns to Star Citizen - Cockpit.

The dial press is configured to switch to the companion **Desktop** profile (`desktop`). Press it again in the Desktop profile to return to **Star Citizen - Cockpit** (`star-citizen-cockpit`). This is a two-profile toggle using the engine's `GoToProfile` action. The Star Citizen profile also contains an enabled Smart Profile rule for the foreground process `StarCitizen.exe`; with the app's global Auto Switch Profiles setting enabled (default: on), it activates when the game window becomes foreground and returns to the last manually selected profile when leaving the game. Select **Desktop** manually as the fallback before launching Star Citizen. Both profile files must be installed in `%APPDATA%\\MasterHub\\profiles` using `INSTALL-PROFILES.ps1`. Process detection still needs to be confirmed on the user's PC.

## Pre-flight validation

- [ ] Compare all 15 key assignments with the current in-game keybinding menu.
- [ ] Check conflicts with the user's keyboard/controller bindings.
- [ ] Test every key while safely landed before using it in flight or combat.
- [ ] Verify Star Citizen process detection and automatic profile activation.
- [ ] Verify the four assigned Windows audio faders against actual audio devices/sessions.
- [ ] Test roller and knob direction, acceleration, and click behavior.
- [ ] Confirm all LCD labels refresh when the active profile changes.

**Safety:** keep emergency flight controls on a physical keyboard/controller until each MasterHUB binding is proven reliable.
