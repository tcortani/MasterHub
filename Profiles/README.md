# Star Citizen profiles

The Windows installer installs both profiles automatically. The optional `MasterHub-StarCitizen-Profiles.zip` can update the profiles without reinstalling the application.

1. Extract the profile bundle.
2. Run `INSTALL-PROFILES.ps1`.
3. Open MasterHub and select **Star Citizen - Ship Controls** or **Star Citizen - Personal Controls**.
4. Press the dial to switch profiles.

The script copies the two Star Citizen JSON profiles into `%APPDATA%\MasterHub\profiles`, backing up same-named files first. It does not alter unrelated profiles, credentials, or other settings.

Both profiles are exclusively for Star Citizen. The Command Bridge dial shows live telemetry when the game's local API is available and rotates through Flight, Combat, Navigation, Ground, Engineering, and Tactical. The Ship Controls profile assigns five keyboard-hotkey faders; they are not analog axes. Personal Controls leaves the faders unassigned. All three knobs and both rollers remain unassigned.
