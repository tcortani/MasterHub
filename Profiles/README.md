# Star Citizen profiles

The Windows installer installs Windows Controls and both Star Citizen profiles automatically. The optional `Master-Control-Profiles.zip` can update the profiles without reinstalling the application.

1. Extract the profile bundle.
2. Run `INSTALL-PROFILES.ps1`.
3. Open MasterHub and select **Star Citizen - Ship Controls** or **Star Citizen - Personal Controls**.
4. **Personal Controls** is the editable Home/default profile and opens first; **Ship Controls** is the built-in companion profile. Press the dial to switch profiles.

The script copies the two Star Citizen JSON profiles into `%APPDATA%\MasterHub\profiles`, backing up same-named files first. It does not alter unrelated profiles, credentials, or other settings.

**Before use:** verify every configured key against the current in-game Keybindings screen. The profile files contain intended mappings, not automatic detection of your personal keybinds.

Ship Controls and Personal Controls are exclusively for Star Citizen. Windows Controls is the desktop profile. The Command Bridge dial shows live telemetry when the game's local API is available and rotates through Flight, Combat, Navigation, Ground, Engineering, and Tactical. Telemetry is optional and patch-sensitive; unavailable telemetry should be shown as unavailable, not treated as a control failure.

The Ship Controls profile assigns five 10-detent faders that send configured increase/decrease keyboard hotkeys while Star Citizen is the foreground application. They are not analog axes and do not synchronize to the game's current values. Personal Controls and Windows Controls leave the faders unassigned. All three knobs and both rollers remain unassigned.

## Adding other game, home, or family profiles

Use the MasterHub **Profiles** page to create a new blank profile or start from a ready-made template. Link a profile to a game/application if you want it to switch automatically when that program is in the foreground. Otherwise activate it manually.

For button art, select a key in the deck editor and use its **Image** tab. For dial art, select the Dial module and use **Upload image** in the Dial inspector. Export as `.mhdeck` to include supported pictures when backing up or sharing.

See the full [customization guide](../CUSTOMIZING-PROFILES.md). Profiles in one Windows account are not private from other people using that same account. Separate Windows user accounts provide separate profile folders and account permissions.
