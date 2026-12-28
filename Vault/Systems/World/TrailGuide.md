---
tags: ["server", "world", "module"]
summary: "Measure a 3D route, sample its tangent and find the nearest permitted point without jumping across switchbacks."
aliases: ["Trail Guide"]
---
# TrailGuide

Measure a 3D route, sample its tangent and find the nearest permitted point without jumping across switchbacks.

Feed one XYZ centerline from terrain.json or an authored chain. Cache it once in map space. Limit nearest searches to a window around prior progress, then transform back to the world and check actual ground.

**Dependencies**  [[Guard]]

## Interface

- `M.new(nodes)`
- `route:length()`
- `route:at(distance)`
- `route:nearest(pos, low, high)`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.TrailGuide)
local path = { { 0, 0, 0 }, { 0, 0, 0 }, { 3, 4, 0 }, { 3, 4, 6 }, { 0, 0, 6 } }
local r = M.new(path)
path[2][1] = 622
assert(r:length() == 16)
local a, dir, seg = r:at(2.5)
assert(a[1] == 1.5 and a[2] == 2 and dir[2] == 0.8 and seg == 2)
dir[2] = 5
local corner, tangent = r:at(5)
assert(corner[1] == 3 and tangent[3] == 1)
local d, err, q = r:nearest({ 0, 0, 5.9 })
assert(d == 16 and err < 0.11 and q[3] == 6)
local early = r:nearest({ 0, 0, 5.9 }, 0, 4)
assert(early == 0)
assert(r:nearest({ 3, 4, 3 }, 5, 10) == 8)
assert(not r:nearest({ 0, 0, 1 }, 12, 10) and not r:at(0 / 0))
assert(not pcall(M.new, { { 1, 1, 1 }, { 1, 1, 1 } }) and not pcall(M.new, { { 1, 1, 1 }, { 1, math.huge, 1 } }))
```

## Related

[[Server modules]] · [[Testing game logic]] · [[Ropeway]] · [[DayNight]] · [[DungeonKeys]] · [[Expedition]] · [[HeldProp]] · [[InterestGrid]]
