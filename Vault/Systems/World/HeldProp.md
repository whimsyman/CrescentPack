---
tags: ["server", "world", "module"]
summary: "Fit a grip-authored prop to an R6 or R15 hand and remove the full assembly on unequip."
aliases: ["Held Prop"]
---
# HeldProp

Fit a grip-authored prop to an R6 or R15 hand and remove the full assembly on unequip.

Call mount(character, template, grip) with a trusted imported Model and a Crescent Grip module. Keep the returned handle and call handle:detach() on unequip.

**Dependencies**  [[Guard]]

## Interface

- `HeldProp.matches(hand, wanted, actual, scale)`
- `HeldProp.mount(character, template, grip)`
- `handle:setDrawn(enabled)`
- `handle:contactPosition()`
- `handle:detach()`

## Rejection cases

The calling service should handle these results before updating the UI or committing state.

`Already equipped` · `Clone failed` · `Invalid grip` · `Invalid part count` · `Missing bowstring or hand` · `Missing hand` · `Missing model` · `Missing rig` · `Model or scale mismatch` · `Use an unrigged model`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.HeldProp)
assert(M.matches("RightHand", "WoodcutAxe", "WoodcutAxe", 1))
assert(M.matches("Right Arm", "KestrelSword", "KestrelSword", 1))
assert(not M.matches("HumanoidRootPart", "KestrelSword", "KestrelSword", 1))
assert(not M.matches("RightHand", "BasaltPick", "WoodcutAxe", 1))
assert(not M.matches("Right Arm", "KestrelSword", "KestrelSword", 1.1))
assert(not M.matches("RightHand", "KestrelSword", "KestrelSword", 0/0))
assert(not M.matches("RightHand", "", "", 1))
assert(not M.matches("RightHand", nil, nil, 1))
assert(not M.mount(nil, nil, nil))
```

## Related

[[Server modules]] · [[Testing game logic]] · [[DayNight]] · [[DungeonKeys]] · [[Expedition]] · [[InterestGrid]] · [[Maze]] · [[Mechanism]]
