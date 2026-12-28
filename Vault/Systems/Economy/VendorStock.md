---
tags: ["server", "economy", "module"]
summary: "Sell limited inventory with restock intervals, purchase caps and quotes tied to the current rotation."
aliases: ["Vendor Stock"]
---
# VendorStock

Sell limited inventory with restock intervals, purchase caps and quotes tied to the current rotation.

Keep the stock on the server. Use one rotation per catalogue listing and commit the returned stock and balance in the same server operation as item delivery.

**Dependencies**  [[Guard]] · [[Wallet]]

## Interface

- `Stock.quote(def, old, now)`
- `Stock.buy(def, old, balance, user, expected, qty, now)`

## Rejection cases

The calling service should handle these results before updating the UI or committing state.

`cap` · `funds` · `refresh` · `unavailable`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.VendorStock)
local def = { currency = "Gems", price = 3, interval = 60, limit = 5, perUser = 2 }
local q = M.quote(def, nil, 119)
local s, w = M.buy(def, q, { Gems = 8 }, 1, 1, 2, 119)
assert(s.left == 3 and w.Gems == 2 and q.left == 5)
assert(not M.buy(def, s, { Gems = 100 }, 1, 1, 1, 119))
assert(not M.buy(def, s, { Gems = 100 }, 2, 1, 1, 120))
assert(M.quote(def, s, 120).left == 5 and not M.quote(def, s, 45))
```

## Related

[[Server modules]] · [[Testing game logic]] · [[Barter]] · [[Crafting]] · [[Inventory]] · [[Rewards]] · [[Shop]] · [[StoreOrders]]
