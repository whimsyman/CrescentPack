---
tags: ["server", "tower-defense", "module"]
summary: "Find a shortest route on a bounded four-way grid and reject placements that seal the exit."
aliases: ["Grid Path"]
---
# GridPath

Find a shortest route on a bounded four-way grid and reject placements that seal the exit.

Cells have zero-based integer x and z coordinates. Use a shared blocked-cell map for all entrances and test a tentative obstruction before charging for a tower.

**Dependencies**  [[Guard]]

## Interface

- `Router.new(w, d)`
- `map:reserve(cell, lanes)`
- `map:clear(cell)`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.GridPath)
local g = M.new(3, 2)
local a, b = { x = 0, z = 0 }, { x = 2, z = 0 }
local lanes = { { a, b } }
assert(#g.route(a, b) == 3)
assert(g:reserve({ x = 1, z = 0 }, lanes))
assert(#g.route(a, b) == 5 and not g:reserve({ x = 1, z = 1 }, lanes))
assert(not g:reserve(a, lanes) and not g:reserve({ x = -1, z = 0 }, lanes))
assert(g:clear({ x = 1, z = 0 }) and #g.route(a, b) == 3)
```

## Related

[[Server modules]] · [[Testing game logic]] · [[TowerBattery]] · [[TowerTarget]] · [[TowerUpgrades]] · [[WaveDirector]] · [[Waypoints]]
