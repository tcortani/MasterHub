# Star Citizen MasterHUB layout

Both profiles are Star Citizen profiles. Neither contains Windows, audio, media, brightness, or desktop shortcuts.

## Profiles
- **Ship Controls** (`star-citizen-cockpit`): in-cockpit and ship operation.
- **Personal Controls** (`personal-controls`): on-foot and general in-game quick actions.
- The dial press switches between the two profiles. The dial rotation is intentionally unassigned.

## Ship Controls — 15 LCD keys

The current labels and key assignments are a draft inherited from the earlier cockpit layout. The keys use game-oriented hotkey mode, but the actual Star Citizen bindings have not been verified against the user's in-game Keybindings screen. Treat every assignment as provisional until checked.

| Position | Label | Draft key |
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

## Personal Controls — 15 LCD keys

The 15 positions are labeled for on-foot and general in-game actions. Their actions are deliberately unassigned until the user's preferred Star Citizen keybindings are confirmed. Labels are organizational placeholders, not claims about active bindings.

## Five faders

All five are unassigned in both profiles. The current MasterHUB engine only routes faders to Windows audio targets; it does not expose analog game axes. They must not be presented as analog shield/power controls until a genuine game-input implementation exists and is validated.

## Two rollers

Both are unassigned. The user does not use the rollers.

## Three knobs

All rotation and press actions are unassigned pending game-specific input support and final mapping. No knob controls Windows audio or brightness.

## Dial / Command Bridge

The dial press toggles between Ship Controls and Personal Controls. Rotation is unassigned. The upstream engine's existing dial display options do not provide a live Star Citizen Command Bridge or ship telemetry feed; that requires a separate implementation. Engineering and Tactical views are design targets, not currently functional telemetry modes.

## Implementation status

- [x] Remove Windows audio and brightness assignments from both profiles.
- [x] Leave rollers unused.
- [x] Make both profiles Star Citizen profiles.
- [x] Configure dial press as the profile switch.
- [ ] Add safe game-specific knob input.
- [ ] Implement true analog fader output and verify anti-cheat compatibility before using it.
- [ ] Establish a supported, real Star Citizen telemetry source before displaying ship data.
- [ ] Implement the Command Bridge UI with Flight, Tactical, Engineering, and Navigation modes.
- [ ] Confirm the user's actual in-game bindings before assigning Personal Controls keys.

No telemetry values will be fabricated. Do not rely on unverified bindings for flight-critical operations.