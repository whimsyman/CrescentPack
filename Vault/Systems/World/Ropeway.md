---
tags: ["server", "world", "module"]
summary: "Run a timed tram along a 3D guide cable with endpoint boarding windows and direction-aware cabin speed."
---
# Ropeway

Run a timed tram along a 3D guide cable with endpoint boarding windows and direction-aware cabin speed.

Build one clock with an authoritative departure epoch. Treat the returned position, direction, speed and station as a pose request. Check the player's actual station, cabin capacity and server time before boarding.

**Dependencies**  [[Guard]] · [[MovingPlatform]] · [[TrailGuide]]

## Interface

- `M.new(nodes, epoch, travel, pause)`
- `api:pose(now)`
- `api:canBoard(now, station, leg, minTime)`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.Ropeway)
local rail = M.new({ { 0, 0, 0 }, { 3, 4, 0 }, { 3, 4, 5 } }, 100, 4, 2)
assert(not rail:pose(99) and not rail:pose(0 / 0))
local mid = rail:pose(102)
assert(mid.progress == 0.5 and mid.speed == 3.75 and mid.tangent[3] == 1)
assert(not rail:canBoard(102, "B", 0, 0))
local stop = rail:pose(104)
assert(stop.station == "B" and stop.speed == 0 and rail:canBoard(104, "B", 0, 1))
assert(not rail:canBoard(105.98, "B", 0, 0.05))
assert(not rail:canBoard(106, "B", 0, 0) and rail:pose(108).speed < 0)
assert(rail:canBoard(110, "A", 1, 0.12))
assert(not rail:canBoard(116, "B", 0, 0.1) and rail:canBoard(116, "B", 2, 0.1))
```

## Related

[[Server modules]] · [[Testing game logic]] · [[DayNight]] · [[DungeonKeys]] · [[Expedition]] · [[HeldProp]] · [[InterestGrid]] · [[Maze]]
