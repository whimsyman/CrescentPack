---
tags: ["server", "tower-defense", "module"]
summary: "Convert distance along a polyline into a stable 3D path position."
---
# Waypoints

Convert distance along a polyline into a stable 3D path position.

Bake path lengths once, skip duplicate nodes and advance each unit by server speed times elapsed time.

**Dependencies**  Standalone

## Interface

- `Path.new(points)`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.Waypoints)
local f, d = M.new({ { 0, 0, 0 }, { 0, 0, 0 }, { 0, 3, 4 }, { 5, 3, 4 } })
assert(d == 10 and f(7)[1] == 2)
local p, done = f(15)
assert(p[1] == 5 and done)
```

## Related

[[Server modules]] · [[Testing game logic]] · [[GridPath]] · [[TowerBattery]] · [[TowerTarget]] · [[TowerUpgrades]] · [[WaveDirector]]
