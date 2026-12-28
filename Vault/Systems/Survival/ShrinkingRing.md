---
tags: ["server", "survival", "module"]
summary: "Sample a timed battle royale ring and measure damage outside its boundary."
aliases: ["Shrinking Ring"]
---
# ShrinkingRing

Sample a timed battle royale ring and measure damage outside its boundary.

Validate new centers are contained in the previous ring. Query on server ticks and drive client visuals from the same phase times.

**Dependencies**  [[Guard]]

## Interface

- `Ring.phase(a, b, start, duration)`
- `Ring.damage(circle, x, z, rate, dt)`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.ShrinkingRing)
local f = M.phase({ x = 0, z = 0, radius = 10 }, { x = 2, z = 1, radius = 5 }, 10, 10)
assert(f(15).radius == 7.5 and M.damage(f(20), 2, 1, 5, 1) == 0 and M.damage(f(20), 12, 1, 5, 0.5) == 2.5)
assert(not pcall(M.phase, f(20), f(0), 30, 5))
```

## Related

[[Server modules]] · [[Testing game logic]] · [[FloodEscape]] · [[ResourceNode]] · [[Survival]]
