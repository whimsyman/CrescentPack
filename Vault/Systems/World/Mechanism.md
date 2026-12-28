---
tags: ["server", "world", "module"]
summary: "Move a fitted hinge or slider through the exact range recorded on a Crescent model."
---
# Mechanism

Move a fitted hinge or slider through the exact range recorded on a Crescent model.

Bind the anchored root once. Apply rig:set("Door", 90) in degrees or rig:to("Door", 1) for full travel, then rig:reset() to restore every material together. Only trusted game code should choose poses.

**Dependencies**  [[Guard]]

## Interface

- `M.valid(kind, low, high)`
- `M.travel(kind, low, high, progress)`
- `M.sample(kind, low, high, seconds, period)`
- `M.bind(model)`
- `rig:range(name)`
- `rig:set(name, value)`
- `rig:to(name, progress)`
- `rig:at(seconds, periodFor)`
- `rig:reset()`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.Mechanism)
assert(M.valid("swing", -110, 0) and M.valid("slide", 0, 8))
assert(not M.valid("roll", 0, 80) and not M.valid("swing", -375, 1))
assert(not M.valid("slide", 2, 3) and not M.valid("slide", 0, 0))
assert(not M.valid("slide", -math.huge, 0) and not M.valid("swing", 0, 0 / 0))
assert(M.travel("swing", -110, 0, 1) == -110)
assert(M.travel("swing", 0, 107, 0.5) == 53.5)
assert(M.travel("swing", -65, 19, -1) == -65)
assert(M.travel("swing", -65, 19, 1) == 19)
assert(not M.travel("swing", 0, 107, -1))
assert(not M.travel("slide", 0, 10, 1.1))
assert(not M.sample("slide", 0, 10, -1, 2) and not M.sample("swing", -90, 0, 1, 0))
assert(M.sample("swing", -65, 19, 1, 4) == 19)
assert(M.sample("swing", -65, 19, 3, 4) == -65)
assert(M.sample("swing", -360, 0, 3, 4) == -270)
assert(M.sample("swing", -110, 0, 2, 4) == -110)
assert(M.sample("slide", 0, 5.5, 2, 4) == 5.5)
assert(M.sample("slide", 0, 5.5, 4000, 4) == 0)
```

## Related

[[Server modules]] · [[Testing game logic]] · [[PropMotion]] · [[DayNight]] · [[DungeonKeys]] · [[Expedition]] · [[HeldProp]] · [[InterestGrid]]
