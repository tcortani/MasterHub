# MasterControl quick start

This guide takes you from download to a cautious first in-game test. Keep your normal keyboard/controller controls available until the Creator Kit mappings have been verified.

## 1. Download and install

1. Open the [Windows build and installer workflow](https://github.com/tcortani/MasterHub/actions/workflows/windows-build.yml).
2. Open the newest run with a green **Success** status.
3. Scroll to **Artifacts** and download **MasterControl-Windows-x64**.
4. Extract the ZIP you downloaded.
5. Run `MasterControl-Setup-*.exe` and follow the installer.

The package includes MasterControl and both Star Citizen profiles. Setup starts with clean MasterHub user data: if %APPDATA%\\MasterHub already exists, the installer moves that entire folder to a timestamped %APPDATA%\\MasterHub-backup-before-clean-install-* folder before installing. The old settings and profiles are not imported. The backup is retained in case you need to recover anything manually. A separate profile-install step is not required. The app is published self-contained for Windows x64, so a separate .NET runtime installation should not be needed.

If Windows displays a security prompt, verify that the installer came from the repository's successful workflow artifact before choosing whether to run it.

## 2. Connect and confirm the hardware

- Connect the MasterHUB base and the modules you intend to use.
- Launch MasterControl.
- Confirm that the expected 15 LCD keys and rotary dial appear.
- If the hardware is not detected, stop here; do not change firmware, reset the device, or alter calibration as a troubleshooting shortcut.

## 3. Choose a profile

- **Star Citizen - Ship Controls** is the blue/cyan cockpit profile.
- **Star Citizen - Personal Controls** is the amber/gold on-foot/general in-game profile.
- Press the dial to switch between the two profiles.
- Rotate the dial to cycle the Command Bridge pages: Flight, Combat, Navigation, Ground, Engineering, and Tactical.

The profiles are dedicated to Star Citizen; they are not Windows desktop shortcut profiles. Personal Controls is the editable Home/default profile and opens first. Ship Controls is included as the built-in companion profile. Press the dial to switch between them. Setup does not import the prior MasterHub settings or profiles; it archives the old data folder separately.

## 4. Verify key bindings before flying

Open Star Citizen's current **Options / Keybindings** screen and compare every configured key with your actual bindings. The Personal Controls defaults use Primary 1, Secondary 2, Sidearm 3, Gadget 5, and Prone Left Ctrl, cross-checked against a published Alpha 4.10.2 reference updated 14 October 2026. If you changed any bindings, your local settings take precedence. The profiles cannot inspect or automatically import your personal keymap.

Test one key at a time in a safe location. In particular, verify all weapon slots, grenade, reload, flashlight, jump, and prone. Keep your keyboard/controller available. If an action does not match, correct the binding in Star Citizen or adjust the profile only after confirming which binding you want. Do not treat the published default list as proof of your personal configuration.

Personal Controls' INTERACT key is configured as a 500 ms hold. Ship Controls' NAV MODE key sends B as a 500 ms hold because the game's master-mode action is a long press. Confirm both behaviors in-game before relying on them.

## 5. Understand and test the faders

Ship Controls has five faders configured as 10-detent keyboard controls:

| Fader | Increase hotkey | Decrease hotkey |
|---|---|---|
| Engines | F6 | Alt+F6 |
| Shields | F7 | Alt+F7 |
| Weapons | F5 | Alt+F5 |
| Speed limiter | Alt+F8 | Alt+F9 |
| Acceleration limiter | Alt+F10 | Alt+F11 |

These are **not analog axes** and do not read the game's current setting back into the slider. Moving a fader across detents sends the configured increase/decrease hotkey once per detent crossed. The app sends these hotkeys only while Star Citizen is the foreground application. Personal Controls leaves all five faders unassigned.

The Engines, Shields, and Weapons fader pairs match published Alpha 4.10.2 defaults. The Speed Limiter and Acceleration Limiter pairs (Alt+F8/F9 and Alt+F10/F11) are custom keyboard bindings, not published defaults; assign those pairs to the intended limiter actions in Star Citizen before testing them. Confirm every increase/decrease key in your current game settings. Test small movements first in a safe situation. If a hotkey is unbound or does something unexpected, stop using that fader until the binding is corrected.

All three knobs and both rollers are intentionally unassigned.

## 6. Telemetry and the Command Bridge

The Command Bridge reads the game's local telemetry service when that service is available. Telemetry is read-only and optional: it does not control the ship, and the LCD key profiles/fader hotkeys do not depend on telemetry.

The local Star Citizen telemetry interface is unofficial and can change between game versions. When live telemetry is flowing, the Ship Controls LANDING and VTOL icons now swap to reflect the detected gear/VTOL state. Unknown or unavailable telemetry leaves the original profile icons in place. This is intentionally limited to states the current feed actually exposes; it does not guess equipped weapon or personal loadout icons. **Do not rely on old version-specific instructions, registry edits, environment-variable commands, or PTU workarounds.** First confirm that the current Star Citizen client/build exposes the local telemetry service and that any required setup is documented for that exact build by a current RSI source. Then launch the game and check the dial. If the service is unavailable, MasterControl should show a no-telemetry/standby state rather than inventing readings. This does not by itself mean the key controls are broken.

## 7. First-session sign-off

Before relying on the setup, check each item:

- [ ] MasterControl detects the Creator Kit and all intended modules.
- [ ] Press every LCD key once and confirm the matching key index is received; confirm no key is stuck or double-triggering.
- [ ] Rotate and press the dial; confirm each detent and press is registered once.
- [ ] Move each fader through its range; confirm smooth readings and no unexpected hotkeys outside Star Citizen.
- [ ] Rotate and press each knob and roller; confirm input is detected even though these controls are intentionally unassigned in the profiles.
- [ ] Disconnect and reconnect the Creator Kit once; confirm modules recover without restarting Windows.
- [ ] Both profiles load and dial press switches between them.
- [ ] Dial rotation changes the Command Bridge page.
- [ ] Every key tested matches its intended in-game action.
- [ ] The INTERACT hold behaves as expected.
- [ ] Each fader's increase/decrease binding is verified and tested with a small movement.
- [ ] Knobs and rollers remain unassigned.
- [ ] Telemetry either displays live data or clearly reports that it is unavailable.
- [ ] With live telemetry, LANDING and VTOL icons reflect detected states; with unavailable/unknown telemetry, their original icons remain.

## 8. Customize artwork or add profiles

You can change button icons/images and the rotary dial artwork inside MasterControl, then create separate profiles for other games, apps, home-computer tasks, or family members. No code edit or rebuild is required for normal profile and image changes.

Follow the step-by-step [Customize buttons, dial artwork, and profiles](CUSTOMIZING-PROFILES.md) guide. Use a `.mhdeck` export when you want a backup that includes supported pictures; JSON exports settings only.

## Optional profile-only install

The separate `MasterControl-StarCitizen-Profiles.zip` also performs a clean profile setup. Extract it and run `INSTALL-PROFILES.ps1`; any existing `%APPDATA%\\MasterHub` folder is moved to a timestamped backup folder and is not imported.
