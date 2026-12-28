---
tags: ["server", "simulation", "module"]
summary: "Plant, water, harvest and sell through one profile without losing a crop when storage is full."
aliases: ["Farm Market"]
---
# FarmMarket

Plant, water, harvest and sell through one profile without losing a crop when storage is full.

Resolve ownership, reach and the server clock before calling. Persist the next profile and field revision together. Prices and yields come from config.

**Dependencies**  [[Farming]] · [[Guard]] · [[Inventory]] · [[StoreOrders]]

## Interface

- `M.field(p, c, bed, op, crop, revision, now)`
- `M.sell(p, c, crop, quantity, revision)`

## Rejection cases

The calling service should handle these results before updating the UI or committing state.

`bag` · `crop` · `harvest` · `operation` · `seed` · `state` · `water`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.FarmMarket)
local c = {
	beds = 2,
	crops = { pear = { duration = 8, boost = 3, stages = 4, yield = 2, seed = "seed" } },
	items = { pear = { stack = 5 }, seed = { stack = 10 } },
	slots = 1,
	prices = { pear = { price = 4, currency = "coins" } },
}
local p = { bag = { seed = 2 } }
local a = M.field(p, c, 1, "sow", "pear", 1, 10)
assert(a.bag.seed == 1 and p.bag.seed == 2 and not M.field(a, c, 1, "sow", "pear", 2, 11))
local b = M.field(a, c, 1, "water", nil, 2, 11)
assert(a.fields["1"].ready == 18 and b.fields["1"].ready == 15)
assert(not M.field(b, c, 1, "harvest", nil, 3, 14) and not M.field(b, c, 1, "harvest", nil, 3, 15))
c.slots = 2
local d = M.field(b, c, 1, "harvest", nil, 3, 15)
assert(d.bag.pear == 2 and not d.fields["1"] and not M.field(d, c, 1, "harvest", nil, 3, 15))
local sale = M.sell(d, c, "pear", 2, 1)
assert(sale.money.coins == 8 and not sale.bag.pear and not M.sell(sale, c, "pear", 1, 1))
```

## Related

[[Server modules]] · [[Testing game logic]] · [[Farming]] · [[Fishing]] · [[Incubator]] · [[KitchenStation]] · [[PetFusion]] · [[PetRoster]]
