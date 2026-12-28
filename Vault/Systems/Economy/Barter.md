---
tags: ["server", "economy", "module"]
summary: "Validate a two-way item exchange and prepare both updated bags together."
---
# Barter

Validate a two-way item exchange and prepare both updated bags together.

Use only for same-server exchanges with a durable transaction coordinator. Recheck paid-item policy on both sides and reserve both profiles before commit.

**Dependencies**  [[Guard]] · [[Inventory]]

## Interface

- `Barter.preview(a, b, giveA, giveB, c, policyA, policyB)`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.Barter)
local c =
	{ items = { red = { stack = 5, trade = true }, blue = { stack = 4, trade = true, paid = true } }, slots = 1 }
local a, b = { red = 2 }, { blue = 1 }
assert(not M.preview(a, b, a, b, c, true, false))
local l, r = M.preview(a, b, a, b, c, true, true)
assert(l.blue == 1 and r.red == 2 and a.red == 2 and not M.preview(a, b, { red = 3 }, b, c, true, true))
```

## Related

[[Server modules]] · [[Testing game logic]] · [[Crafting]] · [[Inventory]] · [[Rewards]] · [[Shop]] · [[StoreOrders]] · [[VendorStock]]
