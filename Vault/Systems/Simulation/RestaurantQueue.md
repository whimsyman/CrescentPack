---
tags: ["server", "simulation", "module"]
summary: "Seat waiting groups in the smallest free table that fits, with timeouts and early departures."
aliases: ["Restaurant Queue"]
---
# RestaurantQueue

Seat waiting groups in the smallest free table that fits, with timeouts and early departures.

Register seat counts from the map once. Call seat on a low-frequency server tick. Only the assigned group may release its table.

**Dependencies**  [[Guard]]

## Interface

- `Seating.new(capacities)`
- `service:join(key, n, now, patience)`
- `service:leave(key)`
- `service:seat(now)`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.RestaurantQueue)
local q = M.new({ Patio = 4, A = 2, B = 2 })
assert(q:join("Big", 4, 0, 20) and q:join("Pair", 2, 0, 20))
local result = q:seat(1)
assert(result[1].tableId == "Patio" and result[2].tableId == "A")
assert(q:join("Bigger", 4, 1, 2))
assert(not q:join("Pair", 1, 2, 8))
assert(q:seat(3)[1].left == "Bigger" and q:leave("Big"))
assert(q:join("Big", 4, 3, 10) and q:seat(4)[1].tableId == "Patio")
```

## Related

[[Server modules]] · [[Testing game logic]] · [[Farming]] · [[FarmMarket]] · [[Fishing]] · [[Incubator]] · [[KitchenStation]] · [[PetFusion]]
