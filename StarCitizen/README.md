# Star Citizen cockpit profile

Import `Star-Citizen-Cockpit.mhdeck` in MasterHub from the Profiles page using Import. The package creates a separate profile; it does not overwrite your default profile. MasterHub's package importer intentionally removes Smart Profile rules because they belong to the importing PC.

## LCD key map (3 × 5)

| Row | Column 1 | Column 2 | Column 3 | Column 4 | Column 5 |
|---|---|---|---|---|---|
| 1 | MOBIGLAS — F1 | STARMAP — F2 | COMMS — F11 | CAMERA — F4 | LANDING — N |
| 2 | VTOL — K | LIGHTS — L | DECOUPLE — C | NAV MODE — B | CHAFF — J |
| 3 | DECOY — H | GIMBAL — G | POWER — U | ENGINES — I | SHIELDS — O |

The 15 LCD keys use MasterHub's **ForGames** scan-code mode.

## After importing

1. Confirm the imported profile is active.
2. Open MasterHub's Smart Profiles settings and add a rule for process `StarCitizen.exe` pointing to **Star Citizen - Cockpit**. Enable the rule if automatic switching is wanted.
3. Verify the listed keys in Star Citizen's Options → Keybindings. If you have custom binds, edit the corresponding MasterHub key.
4. Test each action while safely landed.

## Controls not assigned yet

The five faders, two rollers, and three knobs are deliberately left unassigned rather than guessed. Their best assignments depend on the audio endpoints and your preferred cockpit workflow. The dial displays a clock; its encoder is left unassigned.

## Keybind source

The labels are based on published default-key references current around Alpha 4.10 / December 2026: F1 mobiGlas, F2 Starmap, F11 contacts, F4 camera, N landing, K VTOL, L lights, C decoupled mode, B master/quantum mode, J chaff, H decoy, G gimbal, U power, I engines, and O shields. References: [Star Citizen keybind guide](https://citizen-starter-guide.com/star-citizen-keybinds/) and [Star Citizen Wiki](https://starcitizen.tools/Star_Citizen_keyboard).

**Your in-game bindings take priority.** If you changed any of these keys, edit the affected key before using it. Do not rely on the deck as the only way to operate flight-critical controls.

## Hardware status

This profile configures the 15 LCD keys and clock widget. Faders, rollers, and knobs are not yet mapped. The profile and controls have not been tested on the physical Creator Kit.
