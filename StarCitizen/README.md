# Star Citizen cockpit profile

Import the included `Star-Citizen-Cockpit.mhdeck` package in MasterHub using the Profiles page's Import action. The package creates a separate profile; it does not overwrite the default profile.

## LCD key map (3 × 5)

|  | Column 1 | Column 2 | Column 3 | Column 4 | Column 5 |
|---|---|---|---|---|---|
| Row 1 | MOBIGLAS — F1 | STARMAP — F2 | COMMS — F11 | CAMERA — F4 | LANDING — N |
| Row 2 | VTOL — K | LIGHTS — L | DECOUPLE — C | NAV MODE — B | CHAFF — J |
| Row 3 | DECOY — H | GIMBAL — G | POWER — U | ENGINES — I | SHIELDS — O |

The profile sends game scan codes (ForGames mode) and is configured to switch automatically when `StarCitizen.exe` is detected.

## Controls not assigned yet

The five faders, two rollers, and three knobs are deliberately left unassigned rather than guessed. Their best assignments depend on the audio endpoints, installed modules, and the user's intended cockpit workflow. The dial shows a clock; its encoder is left unassigned.

## Keybind source and caveats

The key labels are based on published Star Citizen default-key references current around Alpha 4.10 / December 2026: F1 mobiGlas, F2 Starmap, F11 contacts, F4 camera, N landing, K VTOL, L lights, C decoupled mode, B master/quantum mode, J chaff, H decoy, G gimbal, U power, I engines, and O shields. See [Star Citizen keybind reference](https://citizen-starter-guide.com/star-citizen-keybinds/) and [Star Citizen Wiki controls](https://starcitizen.tools/Star_Citizen_keyboard).

**Your in-game bindings take priority.** If you changed any of these keys, edit the affected key in MasterHub before using it. Test while safely landed. Do not rely on the deck as the only way to operate flight-critical controls.

## Hardware status

The profile currently configures the 15 LCD keys and clock widget. Faders, rollers, and knobs are not yet mapped. Actual hardware behavior still needs verification on the physical Creator Kit.
