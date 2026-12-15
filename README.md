# MasterHub — Star Citizen control-deck setup

This repository assembles a Windows control-deck setup for the Cooler Master MasterHUB Creator Kit.

## Hardware engine

The independent hardware engine is included as a pinned Git submodule at `engine/`:

- Upstream: https://github.com/Dreyark/MasterHub
- License: MIT (upstream license and notice are retained in the submodule).
- Pinned upstream revision: `72f42a9e5ae5a9f725700ae3804e1c632ed6ab3c`.

The engine communicates with the MasterHUB over USB HID and does not require Cooler Master's control software. It documents support for the 15-key LCD deck, five faders, two rollers, three knobs, base station, and dial display.

## Windows application

The upstream project publishes Windows x64 installer and portable builds:

https://github.com/Dreyark/MasterHub/releases

The upstream release available when this repository was assembled is **0.1.4 (pre-release)**. This repository does not contain a custom-built or signed executable. Review the upstream release notes and license before installing.

## Star Citizen profile

The importable profile package is in [StarCitizen/Star-Citizen-Cockpit.mhdeck](StarCitizen/Star-Citizen-Cockpit.mhdeck). The matching editable JSON and instructions are in [StarCitizen/](StarCitizen/).

It configures 15 LCD keys with published default Star Citizen keyboard actions, plus a clock on the dial display. The faders, rollers, and knobs are intentionally left unassigned rather than guessing how the user wants them mapped. The profile package importer clears Smart Profile rules; the instructions explain how to add a local `StarCitizen.exe` auto-switch rule after importing.

**Important:** the default keys can differ if the user has customized Star Citizen bindings. Verify every key in-game before relying on it, and test while safely landed. The profile has not been tested on the user's physical Creator Kit.

## Build from source

Requirements: Windows x64 and the .NET 10 SDK.

1. Clone this repository with submodules:
   `git clone --recurse-submodules https://github.com/tcortani/MasterHub.git`
2. Open `engine/MasterHub.slnx` in Visual Studio, or run:
   `dotnet build engine/MasterHub.slnx -c Release`
3. The desktop application project is `engine/src/MasterHub.Avalonia`.

## Status

- [x] GitHub write access verified.
- [x] Hardware-engine source pinned as a submodule.
- [x] Windows build path documented.
- [x] Star Citizen 15-key profile package created and added.
- [ ] Fader, roller, and knob assignments tailored and tested.
- [ ] Device-specific behavior tested on the actual Creator Kit.
- [ ] Custom installer and signed release produced.

No firmware flashing, factory reset, or calibration writes are part of this project.
