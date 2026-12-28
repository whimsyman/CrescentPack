---
tags: ["server", "tower-defense", "module"]
summary: "Schedule waves by elapsed time with live-enemy caps, catch-up limits and intermissions."
aliases: ["Wave Director"]
---
# WaveDirector

Schedule waves by elapsed time with live-enemy caps, catch-up limits and intermissions.

Spawn only the returned count and report the actual live enemy total next tick. A cleared wave waits for stragglers.

**Dependencies**  [[Guard]]

## Interface

- `Waves.new(rows, cap, rest)`
- `w:step(now, alive)`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.WaveDirector)
local w = M.new({ { count = 3, enemy = "bee", interval = 1 } }, 2, 4)
local who, n = w:step(10, 0)
assert(who == "bee" and n == 1)
local _, more = w:step(15, 1)
assert(more == 1 and w:step(16, 2) == "wait")
w:step(17, 0)
assert(w:step(19, 1) == "clear" and w:step(20, 0) == "complete")
```

## Related

[[Server modules]] · [[Testing game logic]] · [[GridPath]] · [[TowerBattery]] · [[TowerTarget]] · [[TowerUpgrades]] · [[Waypoints]]
