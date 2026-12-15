# MasterHub quick start

## 1. Download the one-click installer

Open the repository's **Actions** tab and select the latest successful **Windows build and installer** run. Download and extract the `MasterHub-Windows-x64` artifact. Run `MasterHub-Setup-*.exe`.

The installer installs MasterHub and both Star Citizen profiles in one pass. It backs up existing copies of the two profile files before replacing them, preserves the rest of your settings, then offers to launch MasterHub. No separate profile-install step is needed.

The app is self-contained for Windows x64; a separate .NET runtime installation should not be required.

## 2. Select your profile

Choose **Star Citizen - Ship Controls** or **Star Citizen - Personal Controls**. Press the dial to switch between them. Personal Controls means on-foot/general Star Citizen actions, not Windows desktop functions.

## 3. Connect the Creator Kit

Connect the base station and modules. Confirm MasterHub detects the 15 LCD keys and dial. Check that the dial press switches profiles.

The dial display is the **Command Bridge**. Rotate it to cycle Flight, Combat, Navigation, Ground, Engineering, and Tactical. It displays real telemetry only; if the game's local API is unavailable, it shows **NO TELEMETRY**.

## 4. Enable Star Citizen telemetry

For Star Citizen **4.10.3 LIVE**, close the game and RSI Launcher completely, including the system-tray icon. Open PowerShell and run:

```powershell
setx GRPC_CLIENT_SERVER_ENABLED true
```

Restart the RSI Launcher and game, then spawn your character. The game's local telemetry service should become available to MasterHub. This integration is read-only.

The current **5.0 PTU** builds may not start the local telemetry service at all. If the dial reports NO TELEMETRY on those builds, that is a game-side limitation, not a missing MasterHub setting. The local API is unofficial and can change between patches.

## 5. Verify controls before relying on them

- Ship Controls contains a provisional cockpit mapping. Compare it with your current in-game Keybindings.
- Personal Controls uses published Alpha 4.10 default on-foot bindings. Verify them if you have custom bindings or a later patch.
- The five faders and three knobs remain unassigned because the current game interface does not expose a safe analog-control path. The two rollers are unused by design.
- Keep your normal keyboard/controller controls available until every key has been checked in game.

## Optional profile-only install

The separate `MasterHub-StarCitizen-Profiles.zip` is included for updating profiles without reinstalling the application. Extract it and run `INSTALL-PROFILES.ps1`.
