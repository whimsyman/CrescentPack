---
tags: ["server", "world", "module"]
summary: "Choose compatible modular rooms by socket, weight, budget and repeat distance."
aliases: ["Room Bag"]
---
# RoomBag

Choose compatible modular rooms by socket, weight, budget and repeat distance.

Use a sorted server-authored list for seeded generation. Check bounds and occupancy before committing the proposed room.

**Dependencies**  [[Guard]]

## Interface

- `Bag.choose(defs, need, remaining, recent, roll)`

## Rejection cases

The calling service should handle these results before updating the UI or committing state.

`no fit`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.RoomBag)
local rooms = {
	{ id = "bend", entry = "small", weight = 3, cost = 2 },
	{ id = "hall", entry = "small", weight = 1, cost = 1 },
}
local r, b = M.choose(rooms, "small", 2, {}, 0.75)
assert(r.id == "hall" and b == 1)
assert(M.choose(rooms, "small", 5, { "bend" }, 0).id == "hall")
assert(not M.choose(rooms, "big", 4, {}, 0))
```

## Related

[[Server modules]] · [[Testing game logic]] · [[DayNight]] · [[DungeonKeys]] · [[Expedition]] · [[InterestGrid]] · [[Maze]] · [[PropMotion]]
