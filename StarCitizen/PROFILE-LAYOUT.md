# Star Citizen deck layout — configuration draft

This is a proposed physical layout, not a claim that the controls have been bound or tested in Star Citizen. Verify each action against the in-game **Options → Keybindings** page before relying on it in flight.

## 15 LCD keys (3 rows × 5 columns)

| Position | Label | Intended function |
|---|---|---|
| 1 | MOBIGLAS | Open mobiGlas |
| 2 | STARMAP | Open Starmap |
| 3 | COMMS | Communications / contacts |
| 4 | CHAT | Text chat |
| 5 | CAMERA | Camera view controls |
| 6 | GEAR | Landing gear |
| 7 | VTOL | VTOL mode |
| 8 | LIGHTS | Ship lights |
| 9 | CRUISE | Cruise control |
| 10 | DECOUPLE | Decoupled flight toggle |
| 11 | SPEED | Speed limiter |
| 12 | TARGET | Target selection |
| 13 | PIN | Pin target |
| 14 | MISSILE | Missile operator mode |
| 15 | COUNTER | Countermeasures |

## Five faders

These use Windows audio-session controls, not undocumented in-game sliders.

1. Master output volume.
2. Star Citizen application volume.
3. Discord output volume.
4. Secondary media/browser volume.
5. Microphone input level (if exposed by the Windows audio endpoint).

If an audio session or input endpoint is not available on the PC, leave that fader unassigned rather than assigning it to an unrelated control.

## Two rollers

- Roller A: master volume, with acceleration enabled.
- Roller B: vertical scroll when not in-game; optionally bind to a verified in-game action after testing.

## Three knobs

- Knob 1: master volume.
- Knob 2: Star Citizen application volume.
- Knob 3: Discord output volume.

Use knob clicks for mute toggles where supported.

## Dial display / encoder

Show a high-contrast flight status/clock widget and use the encoder for a verified, frequently adjusted action. Do not bind it to a critical flight control until its direction, acceleration, and click behavior are tested.

## Binding validation checklist

- [ ] Confirm the exact key for every listed Star Citizen action in the current in-game keybinding menu.
- [ ] Check for conflicts with existing keyboard bindings.
- [ ] Test every key while landed before using it in flight or combat.
- [ ] Verify the Star Citizen process name is detected for automatic profile switching.
- [ ] Confirm each fader controls the intended Windows audio session.
- [ ] Test roller/knob direction and click actions.
- [ ] Confirm profile switching updates all 15 LCD labels.

**Safety:** keep emergency flight controls on a physical keyboard/controller until each MasterHUB binding is proven reliable.
