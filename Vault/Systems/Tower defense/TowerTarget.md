---
tags: ["server", "tower-defense", "module"]
summary: "Select first, last, nearest or strongest enemies inside tower range."
aliases: ["Tower Target"]
---
# TowerTarget

Select first, last, nearest or strongest enemies inside tower range.

Use server path progress and squared horizontal distances. Filter blocked shots and invisible targets before ranking.

**Dependencies**  [[Guard]]

## Interface

- `Target.pick(enemies, x, z, radius, mode)`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.TowerTarget)
local e = { { x = 1, z = 2, hp = 8, progress = 3, id = 1 }, { x = 4, z = 1, hp = 3, progress = 8, id = 2 } }
assert(M.pick(e, 0, 0, 6, "near").id == 1 and M.pick(e, 0, 0, 6, "first").id == 2)
e[2].hidden = true
assert(M.pick(e, 0, 0, 6, "first").id == 1 and not M.pick(e, 0, 0, 1, "last"))
```

## Related

[[Server modules]] · [[Testing game logic]] · [[TowerBattery]] · [[GridPath]] · [[TowerUpgrades]] · [[WaveDirector]] · [[Waypoints]]
