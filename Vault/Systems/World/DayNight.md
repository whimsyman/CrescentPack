---
tags: ["server", "world", "module"]
summary: "Derive game hour, day index and daylight intensity from an epoch and cycle length."
aliases: ["Day Night"]
---
# DayNight

Derive game hour, day index and daylight intensity from an epoch and cycle length.

Drive client lighting from a shared start time. Use day index for game events and real UTC for calendar claims.

**Dependencies**  [[Guard]]

## Interface

- `Clock.read(now, epoch, length, startHour)`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.DayNight)
assert(M.read(0, 0, 120, 0).night and M.read(60, 0, 120, 0).light == 1)
assert(M.read(90, 0, 120, 6).day == 1 and not pcall(M.read, 0, 0, 0, 1))
```

## Related

[[Server modules]] · [[Testing game logic]] · [[DungeonKeys]] · [[Expedition]] · [[InterestGrid]] · [[Maze]] · [[Mechanism]] · [[PropMotion]]
