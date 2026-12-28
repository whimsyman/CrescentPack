---
tags: ["server", "npc", "module"]
summary: "Accumulate vision and noise, investigate briefly and lose a hidden target over time."
---
# Suspicion

Accumulate vision and noise, investigate briefly and lose a hidden target over time.

Maintain a record per guard and target. Measure visibility from server raycasts and feed a bounded noise pulse once.

**Dependencies**  [[Guard]]

## Interface

- `Alert.tick(state, dt, visibility, noise)`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.Suspicion)
local a = M.tick({}, 0.2, 0, 1)
assert(a.mode == "search")
a = M.tick(a, 1, 1, 0)
assert(a.mode == "chase")
a = M.tick(a, 1, 0, 0)
assert(a.mode == "chase")
for _ = 1, 4 do
	a = M.tick(a, 1, 0, 0)
end
assert(a.mode == "patrol")
```

## Related

[[Server modules]] · [[Testing game logic]] · [[PatrolRoute]] · [[ThreatDirector]]
