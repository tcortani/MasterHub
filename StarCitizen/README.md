# Star Citizen profiles

There are two profiles: **Star Citizen - Ship Controls** and **Star Citizen - Personal Controls**. The dial press toggles between them. Personal Controls is the on-foot/general in-game profile, not a desktop profile.

## Ship Controls key map

The 15 current LCD key assignments are a provisional draft: MOBIGLAS F1, STARMAP F2, COMMS F11, CAMERA F4, LANDING N, VTOL K, LIGHTS L, DECOUPLE C, NAV MODE B, CHAFF J, DECOY H, GIMBAL G, POWER U, ENGINES I, SHIELDS O. Verify these against the current in-game Keybindings menu; custom binds and game updates may differ.

## Personal Controls

The 15 keys use published Alpha 4.10 default on-foot bindings: INTERACT F (500 ms hold), INVENTORY I, MOBIGLAS F1, STARMAP F2, COMMS F11, CHAT F12, PRIMARY 1, SECONDARY 2, SIDEARM 3, GADGET 4, GRENADE G, RELOAD R, FLASHLIGHT T, JUMP Space, PRONE Ctrl. Verify them in Options → Keybindings if you use custom binds or a later patch.

## Other controls

Both profiles leave all five faders and three knobs unassigned pending safe, real game-input support. Both rollers are unused. The dial rotation selects Flight, Combat, Navigation, Ground, Engineering, and Tactical Command Bridge views; pressing the dial changes profiles.

## Command Bridge and telemetry

The maintained engine fork reads Star Citizen's local gRPC telemetry stream at 127.0.0.1:2942 and renders live values on the physical dial. Rotate the encoder to cycle Flight, Combat, Navigation, Ground, Engineering, and Tactical. The integration is read-only: it does not read game memory or issue game actions. If the game API is unavailable, the dial displays NO TELEMETRY rather than fabricated values. The API is unofficial and patch-sensitive; current 5.0 PTU builds may not start the service.

**Keep tested keyboard/controller controls available for flight-critical actions until every deck mapping has been verified.**