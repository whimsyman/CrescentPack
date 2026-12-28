---
tags: ["server", "survival", "module"]
summary: "Run a rising hazard with warning, climb, pause and sudden-death phases."
aliases: ["Flood Escape"]
---
# FloodEscape

Run a rising hazard with warning, climb, pause and sudden-death phases.

Use a shared server epoch to animate the hazard on clients. Resolve damage against authoritative character positions.

**Dependencies**  [[Guard]]

## Interface

- `Flood.sample(t, base, stages)`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.FloodEscape)
local s = { warn = 2, climb = 4, stop = 3, rise = 12 }
local y, phase = M.sample(4, -4, { s })
assert(y == 2 and phase == "rising")
local a, p, i = M.sample(9, -4, { s, s })
assert(a == 8 and p == "warning" and i == 2)
assert(M.sample(18, -4, { s, s }) == 20)
```

## Related

[[Server modules]] · [[Testing game logic]] · [[ResourceNode]] · [[ShrinkingRing]] · [[Survival]]
