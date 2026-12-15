# Installing the bundled profiles

1. Install MasterHub, but do not launch it until after installing the profiles.
2. Extract the repository or profile bundle ZIP.
3. Right-click `INSTALL-PROFILES.ps1` and run with PowerShell, or open PowerShell in the extracted folder and run:
   `powershell -ExecutionPolicy Bypass -File .\INSTALL-PROFILES.ps1`
4. Open MasterHub and select **Desktop** as the normal fallback profile. When Star Citizen becomes the foreground app, Smart Profiles switches to **Star Citizen - Cockpit**.
5. Press the dial/encoder to switch between **Star Citizen - Cockpit** and **Desktop**. Press it again to return.

The script copies only the two bundled profile JSON files into `%APPDATA%\MasterHub\profiles`. If matching files already exist, it backs them up in a timestamped subfolder first. It does not alter `settings.json`, credentials, or other profiles.

The dial's rotation adjusts Windows master volume. Its press switches to the other profile. The knob assignments provide the separate foreground-app volume and device-brightness controls. The three knobs and two rollers have independent assignments as described in `StarCitizen/PROFILE-LAYOUT.md`.

The profile installer is separate from the application installer so it cannot silently overwrite existing user settings during a program upgrade.
