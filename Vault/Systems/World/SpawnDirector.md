---
tags: ["server", "world", "module"]
summary: "Pick a free spawn far from opponents, danger sightlines and recent use."
aliases: ["Spawn Director"]
---
# SpawnDirector

Pick a free spawn far from opponents, danger sightlines and recent use.

Send server-measured distances and visibility. Reserve the chosen pad before the next decision.

**Dependencies**  [[Guard]]

## Interface

- `Director.pick(pads, now, radius, cooldown)`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.SpawnDirector)
local p = { { id = 1, nearest = 10 }, { id = 2, nearest = 99, visible = true }, { id = 3, nearest = 45 } }
assert(M.pick(p, 50, 20, 10) == 3)
p[3].used = 47
assert(M.pick(p, 50, 20, 10) == 2)
p[2].blocked = true
assert(not M.pick(p, 50, 20, 10))
```

## Related

[[Server modules]] · [[Testing game logic]] · [[DayNight]] · [[DungeonKeys]] · [[Expedition]] · [[InterestGrid]] · [[Maze]] · [[PropMotion]]
