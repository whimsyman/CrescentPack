---
tags: ["server", "persistence", "module"]
summary: "Deduplicate developer product grants by purchase ID alongside the saved reward."
---
# Receipts

Deduplicate developer product grants by purchase ID alongside the saved reward.

Run inside ProfileStore.update. Return PurchaseGranted only after a successful durable commit. Keep one ProcessReceipt handler and monitor profile size.

**Dependencies**  [[Guard]] · [[Rewards]]

## Interface

- `Receipts.apply(profile, config, receipt, user)`

## Rejection cases

The calling service should handle these results before updating the UI or committing state.

`identity` · `mismatch` · `unknown`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.Receipts)
local r = { PlayerId = 123, PurchaseId = "r-1", ProductId = 9 }
local c = { products = { [9] = { money = { gem = 10 } } } }
local p = M.apply({}, c, r, 123)
assert(p.money.gem == 10)
local again, why = M.apply(p, c, r, 123)
assert(why == "duplicate" and again.money.gem == 10)
assert(not M.apply({}, c, r, 345) and not M.apply({}, { products = {} }, r, 123))
```

## Related

[[Server modules]] · [[Testing game logic]] · [[ProfileStore]]
