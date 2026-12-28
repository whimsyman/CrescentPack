---
tags: ["server", "obby", "module"]
summary: "Interpolate a shared shuttle with endpoint pauses from one server timeline."
aliases: ["Moving Platform"]
---
# MovingPlatform

Interpolate a shared shuttle with endpoint pauses from one server timeline.

Use the same epoch, travel time and stop duration on both sides. Validate landings against the server position.

**Dependencies**  [[Guard]]

## Interface

- `Shuttle.phase(t, travel, pause)`
- `Shuttle.sample(a, b, t, travel, pause)`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.MovingPlatform)
local p, v = M.sample({ 0, 0, 0 }, { 4, 8, 12 }, 1, 2, 1)
assert(p[3] == 6 and v[3] == 9 and M.phase(2.7, 2, 1) == 1)
local u, rev = M.phase(4, 2, 1)
assert(u == 0.5 and rev < 0 and M.phase(6, 2, 1) == 0 and not M.phase(4, 0, 1))
```

## Related

[[Server modules]] · [[Testing game logic]] · [[Ropeway]] · [[AirJump]] · [[Checkpoints]] · [[CollapseTiles]]
