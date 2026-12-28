---
tags: ["server", "simulation", "module"]
summary: "Advance crop stages and apply a bounded watering boost before harvest."
---
# Farming

Advance crop stages and apply a bounded watering boost before harvest.

Use saved planting times. Clear a ripe plant only after the inventory accepts the crop.

**Dependencies**  [[Guard]]

## Interface

- `Farm.plant(crop, now, c)`
- `Farm.water(row, now, c)`
- `Farm.stage(row, now, c)`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.Farming)
local c = { pear = { duration = 8, boost = 2, stages = 4 } }
local p = M.plant("pear", 1, c)
assert(M.water(p, 2, c) and not M.water(p, 3, c))
local stage, ready = M.stage(p, 7, c)
assert(stage == 4 and ready and M.stage(p, 3, c) < 4)
```

## Related

[[Server modules]] · [[Testing game logic]] · [[FarmMarket]] · [[Fishing]] · [[Incubator]] · [[KitchenStation]] · [[PetFusion]] · [[PetRoster]]
