# Building MasterHub for Windows

The GitHub Actions workflow **Windows build and installer** runs on every push to `main` and can also be started manually from the Actions tab.

It checks out the maintained hardware-engine fork, builds the .NET solution, runs the upstream test suite, validates both bundled profile JSON files and their encoder toggle, publishes self-contained Windows x64 desktop and CLI executables, and packages an Inno Setup installer that includes both Star Citizen profiles, plus a portable ZIP and optional profile-only bundle. The files are attached to the workflow run as the `MasterHub-Windows-x64` artifact for 30 days.

For a local build, use `BUILD-RELEASE-WINDOWS.ps1` from the repository root on Windows with the .NET 10 SDK and Inno Setup 6 installed. The simpler `BUILD-WINDOWS.cmd` performs a build-only check.

The application uses the maintained fork of the upstream project in `engine/`, with upstream MIT license and attribution retained. Its MIT license and attribution notice remain with that source. No firmware updates, factory resets, or calibration writes are part of this project.

A successful CI build proves that the source compiles and packages; it does not prove that the user's physical modules, custom keybinds, or Star Citizen process auto-switch work. Those require the actual Creator Kit and game for final validation.
