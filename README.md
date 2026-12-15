# MasterHub — Star Citizen control-deck setup

This repository assembles a Windows control-deck setup for the Cooler Master MasterHUB Creator Kit.

## Hardware engine

The independent hardware engine is included as a pinned Git submodule at `engine/`:

- Upstream: https://github.com/Dreyark/MasterHub
- License: MIT (the upstream `LICENSE` and `NOTICE.md` are retained in the submodule)
- Pinned upstream revision: `72f42a9e5ae5a9f725700ae3804e1c632ed6ab3c`

The engine communicates with the MasterHUB over USB HID; it does not require Cooler Master's control software. Supported modules documented by the engine include the 15-key LCD deck, five faders, two rollers, three knobs, base station, and dial display.

## Get the Windows application

The upstream project currently publishes a Windows x64 installer and portable build:

https://github.com/Dreyark/MasterHub/releases

The latest release shown when this repository was assembled is **0.1.4 (pre-release)**. Review the upstream release notes and license before installing. This is an existing upstream build, not a custom executable built or tested by this repository.

## Build from source

Requirements: Windows x64 and the .NET 10 SDK.

1. Clone this repository with submodules:
   `git clone --recurse-submodules https://github.com/tcortani/MasterHub.git`
2. Open `engine/MasterHub.slnx` in Visual Studio, or run:
   `dotnet build engine/MasterHub.slnx -c Release`
3. The desktop application project is `engine/src/MasterHub.Avalonia`.

## Star Citizen profile work

The intended setup is a dedicated Star Citizen profile with:
- 15 clearly labeled LCD keys for cockpit, ship, navigation, targeting, landing, and utility actions.
- Five faders assigned to useful Windows/game audio channels where available.
- Two rollers and three knobs assigned to frequently adjusted controls.
- A profile-switching action and a matching visual identity.

**Important:** Star Citizen keybinds are configurable and can differ between players and patches. Do not assume a key label is a working binding until it has been checked against the in-game keybind page. This repository does not yet claim a tested, ready-to-fly Star Citizen mapping.

## Status

- [x] GitHub write access verified.
- [x] Hardware-engine source pinned as a submodule.
- [x] Windows build path documented.
- [ ] Star Citizen actions mapped against the user's in-game bindings.
- [ ] Device-specific profile tested on the actual Creator Kit.
- [ ] Custom installer and signed release produced.

No firmware flashing, factory reset, or calibration writes are part of this project.
