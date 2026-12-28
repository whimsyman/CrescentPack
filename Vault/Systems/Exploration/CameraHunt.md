---
tags: ["server", "exploration", "module"]
summary: "Frame a visible target and score a wildlife photograph using field of view, distance, size and composition."
aliases: ["Camera Hunt"]
---
# CameraHunt

Frame a visible target and score a wildlife photograph using field of view, distance, size and composition.

Feed a trusted camera-space XYZ target with positive depth, bounding radius and unobstructed visibility from a server ray test. Verify viewpoint and look direction against the player separately. Score is independent of screen resolution.

**Dependencies**  [[Guard]]

## Interface

- `M.new(verticalFov, aspect, minRange, maxRange, ideal)`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.CameraHunt)
local check = M.new(90, 1, 3, 100, 0.25)
local best, frame = check(0, 0, 20, 5, true)
assert(best == 100 and frame.x == 0.5 and frame.y == 0.5)
assert(check(0, 0, 20, 1, true) < best and check(4, 3, 20, 5, true) < best)
assert(not check(0, 0, 20, 5, false) and not check(0, 0, -20, 5, true))
assert(not check(14, 0, 20, 5, true) and not check(0, -19, 20, 2, true))
assert(not check(0, 0, 4, 4, true) and not check(0 / 0, 0, 4, 1, true))
local wide = M.new(90, 2, 1, 100, 0.25)
local portrait = M.new(90, 0.5, 1, 100, 0.25)
assert(wide(15, 0, 20, 5, true) and not portrait(9, 0, 20, 4, true))
```

## Related

[[Server modules]] · [[Testing game logic]] · [[FieldJournal]]
