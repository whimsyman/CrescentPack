---
tags: ["server", "economy", "module"]
summary: "Purchase server-priced items in batches with balance and capacity checks."
---
# Shop

Purchase server-priced items in batches with balance and capacity checks.

The client sends a product ID and quantity. Resolve trusted prices, unlocks and stock on the server before applying the purchase.

**Dependencies**  [[Guard]] · [[Rewards]]

## Interface

- `Shop.buy(profile, config, id, n)`

## Rejection cases

The calling service should handle these results before updating the UI or committing state.

`locked` · `offer` · `request`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.Shop)
local c =
	{ slots = 2, items = { axe = { stack = 1 } }, shop = { buy = { price = 5, currency = "gold", item = "axe" } } }
local p = { money = { gold = 10 } }
assert(M.buy(p, c, "buy", 2).bag.axe == 2)
assert(not M.buy(p, c, "buy", -1) and not M.buy(p, c, "missing", 1) and not M.buy(p, c, "buy", 3))
```

## Related

[[Server modules]] · [[Testing game logic]] · [[Barter]] · [[Crafting]] · [[Inventory]] · [[Rewards]] · [[StoreOrders]] · [[VendorStock]]
