# MasterHub — Star Citizen control deck

A Windows x64 application for the Cooler Master MasterHUB Creator Kit, based on the independent open-source MasterHub hardware engine.

## Included in this repository
- Windows desktop app and CLI build pipeline.
- Self-contained Windows x64 installer and portable build.
- Two Star Citizen profiles: **Ship Controls** and **Personal Controls**.
- Fifteen LCD keys in each profile, with bundled Lucide vector icons.
- Dial press toggles between the two in-game profiles.
- Five Ship Controls faders send configured keyboard hotkeys only while Star Citizen is the foreground application; they are not analog axes.
- All three knobs and both rollers remain unassigned.
- No Windows audio, media, brightness, or desktop shortcuts in either profile.

## Important implementation boundary

The maintained engine fork reads Star Citizen's local gRPC telemetry stream and renders actual ship data on the physical dial in Flight, Combat, Navigation, Ground, Engineering, and Tactical views. Dial rotation selects the view; dial press switches between the two Star Citizen profiles. The integration is read-only and displays NO TELEMETRY if the game API is unavailable. Faders send configured keyboard hotkeys; knobs and rollers remain unassigned.

## Quick start

Read [QUICKSTART.md](QUICKSTART.md). The single Windows installer installs MasterHub and both Star Citizen profiles in one pass. The latest installer is available under the repository's **Actions** tab after the current workflow completes.

## Build

- Automated: [Windows build and installer workflow](.github/workflows/windows-build.yml).
- Local: run `BUILD-RELEASE-WINDOWS.ps1` on Windows with .NET 10 SDK and Inno Setup 6.
- Profile validation: run `TEST-PROFILES.ps1`.

See [BUILD-AND-TEST.md](BUILD-AND-TEST.md) for details.

## Profile setup

Run `INSTALL-PROFILES.ps1` from the extracted profile bundle. It installs profiles into `%APPDATA%\MasterHub\profiles` and backs up same-named files first. See [Profiles/README.md](Profiles/README.md) and [Star Citizen layout](StarCitizen/PROFILE-LAYOUT.md).

## Testing limits

CI builds and tests the source, validates both profile JSON files and their key/icon/fader assignments, and packages the installer. Actual LCD rendering, module hot-plug, game keybinds, and physical control behavior still require the Creator Kit and target Windows PC. The current profiles are not presented as a finished analog-control implementation.

No firmware flashing, factory reset, or calibration writes are part of this project.

## Upstream attribution

The hardware engine is maintained in the [tcortani/tcortani. fork](https://github.com/tcortani/tcortani.), based on [Dreyark/MasterHub](https://github.com/Dreyark/MasterHub). The upstream MIT license and attribution notice are retained in the fork.
