---
tags: ["server", "simulation", "module"]
summary: "Manage one cast per player, a randomized bite window and a weighted catch."
---
# Fishing

Manage one cast per player, a randomized bite window and a weighted catch.

Check server distance to water and bait cost. Use separate server random rolls for wait time and catch.

**Dependencies**  [[Guard]] · [[WeightedLoot]]

## Interface

- `F.new(config)`
- `api:cast(user, now, roll)`
- `api:reel(user, now, roll)`
- `api:cancel(user)`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.Fishing)
local f = M.new({ minWait = 2, maxWait = 4, window = 1, fish = { { id = "cod", weight = 2 } } })
assert(f:cast(1, 0, 0.5) == 3 and not f:reel(1, 1, 0))
assert(f:cast(1, 3, 0) == 5 and f:reel(1, 6, 0.7) == "cod" and not f:reel(1, 6, 0))
```

## Related

[[Server modules]] · [[Testing game logic]] · [[Farming]] · [[FarmMarket]] · [[Incubator]] · [[KitchenStation]] · [[PetFusion]] · [[PetRoster]]
