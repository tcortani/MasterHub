# Installing the Star Citizen profiles

1. Install MasterHub.
2. Extract the repository or profile bundle ZIP.
3. Run `INSTALL-PROFILES.ps1` from the extracted folder:
   `powershell -ExecutionPolicy Bypass -File .\INSTALL-PROFILES.ps1`
4. Open MasterHub and select **Star Citizen - Ship Controls** or **Star Citizen - Personal Controls**.
5. Press the dial to switch between the two profiles.

The installer copies the two bundled JSON profiles into `%APPDATA%\MasterHub\profiles`. It backs up same-named profile files before replacing them and does not alter settings, credentials, or unrelated profiles.

Both profiles are exclusively for Star Citizen. Windows audio, media, brightness, and desktop actions have been removed. The five faders and three knobs are currently unassigned because the pinned engine does not yet support the required in-game analog/knob input path. Both rollers are intentionally unused.

See [the Star Citizen layout and implementation status](../StarCitizen/PROFILE-LAYOUT.md) before relying on any mapping.