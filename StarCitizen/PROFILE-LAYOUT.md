# Star Citizen MasterHUB layout

Both profiles are dedicated to Star Citizen. Both have 15 LCD keys with bundled Lucide vector icons, labels, and coordinated colors. The icon library is packaged with MasterHub; no separate image files are required.

## Visual design and legibility

- **Ship Controls:** deep navy and layered blue/cyan surfaces, with cool high-contrast labels.
- **Personal Controls:** dark bronze and amber surfaces, with warm high-contrast labels.
- Each key uses a bundled Lucide vector icon and bold label. Automated profile validation checks text and subtitle contrast against each key background at a minimum of 5.5:1.
- Fader indicators use a distinct functional palette in Ship Controls; the unused Personal Controls faders stay within the amber profile palette.

## Profiles

- **Ship Controls** (`star-citizen-cockpit`): ship and cockpit actions.
- **Personal Controls** (`personal-controls`): on-foot and general in-game actions.
- Pressing the rotary dial switches between the two profiles.

For adding other game, home-computer, or family layouts, see the [customization guide](../CUSTOMIZING-PROFILES.md). It explains how to change button and dial artwork, create profiles, link apps for automatic switching, and package images with a profile.

## Ship Controls — 15 keys

| Position | Label | Configured key |
|---:|---|---|
| 1 | MOBIGLAS | F1 |
| 2 | STARMAP | F2 |
| 3 | COMMS | F11 |
| 4 | CAMERA | F4 |
| 5 | LANDING | N |
| 6 | VTOL | K |
| 7 | LIGHTS | L |
| 8 | DECOUPLE | C |
| 9 | NAV MODE | B (500 ms hold) |
| 10 | CHAFF | J |
| 11 | DECOY | H |
| 12 | GIMBAL | G |
| 13 | POWER | U |
| 14 | ENGINES | I |
| 15 | SHIELDS | O |

These are the configured profile bindings. NAV MODE sends B as a 500 ms hold to satisfy the game's long-press master-mode action. They were cross-checked against published Alpha 4.10.2 defaults, but each player's actual in-game keymap must still be verified. Verify them in the game's Keybindings menu before relying on them.

## Personal Controls — 15 keys

| Position | Label | Configured key |
|---:|---|---|
| 1 | INTERACT | F (500 ms hold) |
| 2 | INVENTORY | I |
| 3 | MOBIGLAS | F1 |
| 4 | STARMAP | F2 |
| 5 | COMMS | F11 |
| 6 | CHAT | F12 |
| 7 | SIDEARM | 3 |
| 8 | PRIMARY | 1 |
| 9 | SECONDARY | 2 |
| 10 | GADGET | 4 |
| 11 | GRENADE | G |
| 12 | RELOAD | R |
| 13 | FLASHLIGHT | T |
| 14 | JUMP | Space |
| 15 | PRONE | Ctrl |

These mappings were cross-checked against a published Alpha 4.10.2 default-key reference updated 14 October 2026. Personal rebinding and future game updates can still differ; verify the actual Options → Keybindings screen before relying on them.

## Five faders

**Live icon states:** the LANDING and VTOL keys swap only their icon when the local telemetry stream reports the corresponding gear/VTOL state. If telemetry is unavailable or a state is unknown, the profile's original icon remains visible. No weapon names or personal loadout items are inferred; the current telemetry feed does not expose those reliably.

The Ship Controls profile assigns five faders as 10-detent keyboard controls. They send one configured increase/decrease hotkey per detent crossed; they are **not analog axes**, do not transmit a continuous value, and do not read the game's current value back into the fader. Input is gated so hotkeys are sent only while Star Citizen is the foreground application.

| Fader | Increase | Decrease |
|---|---|---|
| Engines | F6 | Alt+F6 |
| Shields | F7 | Alt+F7 |
| Weapons | F5 | Alt+F5 |
| Speed limiter | Alt+F8 | Alt+F9 |
| Acceleration limiter | Alt+F10 | Alt+F11 |

Personal Controls leaves all five faders unassigned. These hotkeys must match the bindings configured in Star Citizen before use. Test each one with a small movement in a safe situation.

## Knobs and rollers

All three knobs remain unassigned. Both rollers remain unassigned, as requested.

## Rotary dial and circular HUD

- The rotary display is a **small circular screen**. The HUD is clipped to a circular active area so its artwork and text stay inside the round display.
- Rotate the dial to cycle Flight, Combat, Navigation, Ground, Engineering, and Tactical.
- Press the dial to switch between Ship Controls and Personal Controls.
- The HUD includes a segmented perimeter status ring for shields, engines, and weapons, with normal, caution/unavailable, and offline/critical visual states.
- Mode pages show available flight, combat, navigation, ground, engineering, and tactical telemetry.

## Telemetry and safety

The engine reads Star Citizen's local gRPC telemetry endpoint at `127.0.0.1:2942`. The integration is read-only: it does not read game memory, modify game files, or send controls through the telemetry API. If telemetry is unavailable, the HUD shows a no-telemetry or standby state rather than inventing readings. The local telemetry API is unofficial and patch-sensitive. Do not use old version-specific setup commands; confirm current requirements for the exact game build using current RSI documentation.

The faders send keyboard hotkeys, not analog axes. Keep existing keyboard/controller controls available until the bindings have been verified in-game and the physical MasterHUB has been tested.
