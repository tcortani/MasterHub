# Star Citizen MasterHUB layout

Both profiles are Star Citizen profiles. Neither contains Windows, audio, media, brightness, or desktop shortcuts.

## Profiles
- **Ship Controls** (`star-citizen-cockpit`): in-cockpit and ship operation.
- **Personal Controls** (`personal-controls`): on-foot and general in-game quick actions.
- The dial press switches between the two profiles. The dial rotation selects Flight, Combat, Navigation, Ground, Engineering, and Tactical Command Bridge views.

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

The 15 positions are assigned to published Alpha 4.10 default on-foot actions: F, I, F1, F2, F11, F12, 1, 2, 3, 4, G, R, T, Space, and Ctrl. The INTERACT F key sends a 500 ms hold to open the interaction interface. Verify them against the in-game Keybindings screen if custom binds or later patches have changed defaults.

## Five faders

All five are unassigned in both profiles. The current MasterHUB engine only routes faders to Windows audio targets; it does not expose analog game axes. They must not be presented as analog shield/power controls until a genuine game-input implementation exists and is validated.

## Two rollers

Both are unassigned. The user does not use the rollers.

## Three knobs

All rotation and press actions are unassigned pending game-specific input support and final mapping. No knob controls Windows audio or brightness.

## Dial / Command Bridge

The dial press toggles between Ship Controls and Personal Controls. Rotation cycles Flight, Combat, Navigation, Ground, Engineering, and Tactical views. The maintained engine fork reads the local Star Citizen gRPC stream at 127.0.0.1:2942 and renders actual ship values to the 240×240 dial display. Rotation selects Flight, Combat, Navigation, Ground, Engineering, and Tactical. The integration is read-only and reports NO TELEMETRY when the game does not expose data.

## Implementation status

- [x] Remove Windows audio and brightness assignments from both profiles.
- [x] Leave rollers unused.
- [x] Make both profiles Star Citizen profiles.
- [x] Configure dial press as the profile switch.
- [ ] Add safe game-specific knob input.
- [ ] Implement true analog fader output and verify anti-cheat compatibility before using it.
- [x] Read the local Star Citizen telemetry gRPC stream without game-memory access or game modification.
- [x] Render Command Bridge Flight, Combat, Navigation, Ground, Engineering, and Tactical modes on the physical dial.
- [x] Assign published Alpha 4.10 default on-foot keybindings to Personal Controls; verify against the in-game keybinding screen before relying on them.

No telemetry values will be fabricated. Do not rely on unverified bindings for flight-critical operations.