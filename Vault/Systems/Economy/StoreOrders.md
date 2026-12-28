---
tags: ["server", "economy", "module"]
summary: "Fulfil a fixed-price item order with bounded quantities and an immutable sale receipt."
aliases: ["Store Orders"]
---
# StoreOrders

Fulfil a fixed-price item order with bounded quantities and an immutable sale receipt.

Resolve the item and price from the server store. Commit the balance, bag and the order watermark in one profile update.

**Dependencies**  [[Guard]] · [[Inventory]] · [[Wallet]]

## Interface

- `Orders.sell(p, id, qty, revision, store, items, slots)`

## Rejection cases

The calling service should handle these results before updating the UI or committing state.

`balance` · `order` · `stale` · `stock`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.StoreOrders)
local p = { bag = { apple = 4 }, money = { coins = 1 } }
local store = { apple = { price = 4, currency = "coins" } }
local catalog = { apple = { stack = 10 } }
local n, receipt = M.sell(p, "apple", 3, 1, store, catalog, 3)
assert(p.money.coins == 1 and n.bag.apple == 1)
assert(n.money.coins == 13 and receipt.total == 12 and p.bag.apple == 4)
assert(not M.sell(n, "apple", 1, 1, store, catalog, 3) and not M.sell(n, "apple", 2, 2, store, catalog, 3))
```

## Related

[[Server modules]] · [[Testing game logic]] · [[FarmMarket]] · [[Barter]] · [[Crafting]] · [[Inventory]] · [[Rewards]] · [[Shop]]
