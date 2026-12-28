---
tags: ["server", "economy", "module"]
summary: "Capped integer balances and all-or-nothing debit and credit operations."
---
# Wallet

Capped integer balances and all-or-nothing debit and credit operations.

Keep balances on the server. Batch costs and rewards in one transaction and commit alongside inventory changes.

**Dependencies**  [[Guard]]

## Interface

- `Wallet.apply(balance, delta, cap)`

## Rejection cases

The calling service should handle these results before updating the UI or committing state.

`bounds` · `cap` · `invalid`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.Wallet)
local b = { coin = 4 }
assert(M.apply(b, { coin = -3, gem = 2 }).coin == 1 and b.coin == 4)
assert(not M.apply(b, { coin = -5 }) and not M.apply(b, { coin = 0 / 0 }))
assert(not M.apply(b, { coin = 1 }, 4) and not M.apply(b, { coin = 1.1 }))
```

## Related

[[Server modules]] · [[Testing game logic]] · [[FactoryShift]] · [[IdleIncome]] · [[Mailbox]] · [[Rewards]] · [[StoreOrders]] · [[TowerUpgrades]]
