---
tags: ["server", "economy", "module"]
summary: "Stackable inventory transactions with a server catalog, per-item limits and slot counts."
---
# Inventory

Stackable inventory transactions with a server catalog, per-item limits and slot counts.

Each item has a stack size and optional limit. Reserve all output slots before consuming ingredients.

**Dependencies**  [[Guard]]

## Interface

- `Inventory.apply(bag, delta, catalog, slots)`

## Rejection cases

The calling service should handle these results before updating the UI or committing state.

`catalog` · `full` · `item` · `quantity` · `slots`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.Inventory)
local defs = { log = { stack = 5 }, tool = { stack = 1, limit = 1 } }
local b = { log = 5 }
assert(not M.apply(b, { log = 1 }, defs, 1))
assert(not M.apply(b, { tool = 2 }, defs, 8))
assert(not M.apply(b, { gem = 1 }, defs, 2))
local n, used = M.apply(b, { log = -5, tool = 1 }, defs, 1)
assert(n.tool == 1 and not n.log and b.log == 5 and used == 1)
```

## Related

[[Server modules]] · [[Testing game logic]] · [[Barter]] · [[Durability]] · [[FarmMarket]] · [[Mailbox]] · [[Rewards]] · [[StoreOrders]]
