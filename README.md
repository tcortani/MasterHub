# MasterHub — independent Windows control deck

A Windows x64 application for the Cooler Master MasterHUB Creator Kit, based on the independent open-source MasterHub hardware engine.

## Included in this repository

- Windows desktop app and CLI build pipeline.
- Self-contained Windows x64 installer and portable build.
- Star Citizen cockpit profile with 15 LCD-key glyphs and a companion Desktop profile.
- Five faders, two rollers, three knobs, and dial/encoder assignments.
- Encoder press toggles between the Star Citizen and Desktop profiles.
- Smart Profile rule for the foreground `StarCitizen.exe` process.
- Safe profile installer that backs up matching existing profile files without changing user settings.

## Quick start

Read [QUICKSTART.md](QUICKSTART.md). The latest successful Windows build is available under the repository's **Actions** tab as the `MasterHub-Windows-x64` artifact. It includes the Windows installer, portable ZIP, and Star Citizen profile bundle.

## Build

- Automated: [Windows build and installer workflow](.github/workflows/windows-build.yml).
- Local: run `BUILD-RELEASE-WINDOWS.ps1` from the repository root on Windows with .NET 10 SDK and Inno Setup 6 installed.
- Profile validation: run `TEST-PROFILES.ps1`.

See [BUILD-AND-TEST.md](BUILD-AND-TEST.md) for details.

## Profile setup

Run `INSTALL-PROFILES.ps1` from the extracted profile bundle. It installs profiles into `%APPDATA%\MasterHub\profiles` and backs up same-named files first. See [Profiles/README.md](Profiles/README.md) and [Star Citizen layout](StarCitizen/PROFILE-LAYOUT.md).

## Important testing limits

The source build and profile structure can be validated in CI. Actual LCD rendering, module hot-plug, fader/knob/roller behavior, audio routing, process auto-switching, and Star Citizen keybinds still require the physical Creator Kit and the target Windows PC. Verify every flight action while safely landed before relying on it.

No firmware flashing, factory reset, or calibration writes are part of this project.

## Upstream attribution

The hardware engine is pinned as a Git submodule from [Dreyark/MasterHub](https://github.com/Dreyark/MasterHub). Its MIT license and attribution notice are retained in the submodule. This repository's Star Citizen profiles and packaging scripts are maintained separately.
