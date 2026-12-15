# MasterHub — Star Citizen control deck

A Windows x64 application for the Cooler Master MasterHUB Creator Kit, based on the independent open-source MasterHub hardware engine.

## Included in this repository
- Windows desktop app and CLI build pipeline.
- Self-contained Windows x64 installer and portable build.
- Two Star Citizen profiles: **Ship Controls** and **Personal Controls**.
- Fifteen LCD keys in each profile.
- Dial press toggles between the two in-game profiles.
- Rollers intentionally unused.
- No Windows audio, media, brightness, or desktop shortcuts in either profile.

## Important implementation boundary

The pinned upstream engine currently supports game hotkeys on LCD keys, but its faders are Windows audio controls and its knobs/rollers/dial rotation are system-action controls. The bundled profiles therefore leave those controls unassigned rather than pretending they are game axes or ship telemetry. True analog ship-system control and the live Command Bridge require further engine work.

## Quick start

Read [QUICKSTART.md](QUICKSTART.md). The latest Windows artifact is available under the repository's **Actions** tab after the current workflow completes.

## Build

- Automated: [Windows build and installer workflow](.github/workflows/windows-build.yml).
- Local: run `BUILD-RELEASE-WINDOWS.ps1` on Windows with .NET 10 SDK and Inno Setup 6.
- Profile validation: run `TEST-PROFILES.ps1`.

See [BUILD-AND-TEST.md](BUILD-AND-TEST.md) for details.

## Profile setup

Run `INSTALL-PROFILES.ps1` from the extracted profile bundle. It installs profiles into `%APPDATA%\MasterHub\profiles` and backs up same-named files first. See [Profiles/README.md](Profiles/README.md) and [Star Citizen layout](StarCitizen/PROFILE-LAYOUT.md).

## Testing limits

CI can validate the source build and profile structure. Actual LCD rendering, module hot-plug, game keybinds, and physical control behavior still require the Creator Kit and target Windows PC. The current profiles are not presented as a finished analog-control or telemetry implementation.

No firmware flashing, factory reset, or calibration writes are part of this project.

## Upstream attribution

The hardware engine is pinned as a Git submodule from [Dreyark/MasterHub](https://github.com/Dreyark/MasterHub). Its MIT license and attribution notice are retained in the submodule.