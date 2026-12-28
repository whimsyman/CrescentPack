---
tags: ["server", "tower-defense", "module"]
summary: "Purchase branching upgrades with exclusive paths, cost tracking and a one-time sell refund."
aliases: ["Tower Upgrades"]
---
# TowerUpgrades

Purchase branching upgrades with exclusive paths, cost tracking and a one-time sell refund.

Resolve nodes from your server catalogue. Persist the returned tower and wallet together. Use a fresh tower state for each placed object.

**Dependencies**  [[Guard]] · [[Wallet]]

## Interface

- `T.new(owner, root, price)`
- `T.upgrade(t, uid, key, tree, wallet)`
- `T.sell(t, uid, percent, wallet)`

## Rejection cases

The calling service should handle these results before updating the UI or committing state.

`branch` · `cost` · `locked`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.TowerUpgrades)
local a = M.new(8, "base", 50)
local tree = { rapid = { parent = "base", price = 20 }, frost = { parent = "base", price = 40 } }
assert(not M.upgrade(a, 8, "rapid", tree, { Coins = 10 }))
local b, w = M.upgrade(a, 8, "rapid", tree, { Coins = 70 })
assert(b.paid == 70 and w.Coins == 50 and not a.seen.rapid)
assert(not M.upgrade(b, 8, "frost", tree, w) and not M.sell(b, 9, 75, w))
local c, r = M.sell(b, 8, 75, w)
assert(c.sold and r.Coins == 102 and not M.sell(c, 8, 75, r))
```

## Related

[[Server modules]] · [[Testing game logic]] · [[GridPath]] · [[TowerBattery]] · [[TowerTarget]] · [[WaveDirector]] · [[Waypoints]]
