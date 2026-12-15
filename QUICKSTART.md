# MasterHub quick start

## 1. Get the Windows application

Open the repository's **Actions** tab and select the latest successful **Windows build and installer** run. Download the `MasterHub-Windows-x64` artifact and extract it. It contains:

- `MasterHub-Setup-0.1.4.exe` — Windows installer.
- `MasterHub-Windows-x64-Portable.zip` — portable app build.
- `MasterHub-StarCitizen-Profiles.zip` — the two cockpit profiles and profile installer.

The application is published self-contained for Windows x64; a separate .NET runtime installation should not be required.

## 2. Install the app

Run `MasterHub-Setup-0.1.4.exe`. Launch MasterHub once, then close it.

## 3. Install the two profiles

Extract `MasterHub-StarCitizen-Profiles.zip` to a folder. Run `INSTALL-PROFILES.ps1` from that extracted folder. It copies the profiles to `%APPDATA%\MasterHub\profiles` and backs up any same-named profiles first.

Open MasterHub and select **Desktop** as your normal fallback profile. When Star Citizen becomes the foreground app, Smart Profiles switches to **Star Citizen - Cockpit**.

## 4. Connect and verify the Creator Kit

Connect the base station and modules. Confirm MasterHub detects each connected module. Check the 15 keys, five faders, two rollers, three knobs, and dial before relying on them.

The dial press switches between **Star Citizen - Cockpit** and **Desktop**. The Star Citizen profile also has a Smart Profile rule for `StarCitizen.exe`; leave **Auto Switch Profiles** enabled if you want automatic activation when the game is foreground.

## 5. First in-game checks

- Compare the 15 hotkeys with the current in-game keybindings.
- Test keys while safely landed.
- Verify Windows audio faders and knob/roller direction.
- Confirm the dial switches profiles in both directions.
- Confirm automatic switching when Star Citizen becomes the foreground app.

If Star Citizen is running as administrator, run MasterHub as administrator too so Windows permits its simulated key input to reach the game.

**Do not use the profile for critical flight controls until each assignment has been tested on the actual PC and current game build.**
