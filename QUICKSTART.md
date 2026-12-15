# MasterHub quick start

## 1. Get the Windows application

Open the repository's **Actions** tab and select the latest successful **Windows build and installer** run. Download the `MasterHub-Windows-x64` artifact and extract it. It contains the Windows installer, portable build, and Star Citizen profile bundle.

The application is published self-contained for Windows x64; a separate .NET runtime installation should not be required.

## 2. Install the app

Run the Windows installer. Do not launch MasterHub until the profiles are installed.

## 3. Install the two Star Citizen profiles

Extract `MasterHub-StarCitizen-Profiles.zip`. Run `INSTALL-PROFILES.ps1` from that extracted folder. It copies the profiles to `%APPDATA%\MasterHub\profiles` and backs up any same-named profiles first.

Launch MasterHub and choose **Star Citizen - Ship Controls** or **Star Citizen - Personal Controls**. Press the dial to switch between them. Both profiles are in-game profiles; Personal Controls means on-foot/general Star Citizen actions, not Windows desktop functions.

## 4. Connect and verify the Creator Kit

Connect the base station and modules. Confirm MasterHub detects each connected module. Check the 15 LCD keys and dial profile switching before relying on them.

The five faders and three knobs are intentionally unassigned in this revision. The two rollers are unused by design. The current engine does not yet provide the required game analog-input path; the rollers are unused by design.

## 5. First in-game checks

- Compare every configured ship key with the current Star Citizen keybindings.
- Personal Controls keys are placeholders and remain unassigned until the preferred on-foot bindings are established.
- Confirm the dial toggles profiles in both directions.

**Do not use unverified mappings for flight-critical operations.**