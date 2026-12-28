---
tags: ["server", "commerce", "module"]
summary: "Calculate changing pity odds and transact a single egg with a policy gate."
aliases: ["Egg Hatch"]
---
# EggHatch

Calculate changing pity odds and transact a single egg with a policy gate.

Preview the exact current odds before payment. Identify paid currency on the server and disable the offer when policy information is missing.

**Dependencies**  [[Guard]] · [[Rewards]] · [[WeightedLoot]]

## Interface

- `Eggs.pool(profile, egg, allowed)`
- `Eggs.preview(p, e, allowed)`
- `Eggs.roll(profile, egg, allowed, config, roll)`

## Rejection cases

The calling service should handle these results before updating the UI or committing state.

`blocked` · `odds` · `policy`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.EggHatch)
local e = {
	paid = true,
	id = "ivy",
	currency = "coins",
	cost = 2,
	rare = "fox",
	guarantee = 2,
	entries = { { id = "owl", weight = 1 }, { id = "fox", weight = 1 } },
}
local c = { items = { owl = { stack = 2 }, fox = { stack = 1 } }, slots = 2 }
local p = { money = { coins = 4 } }
assert(not M.preview(p, e, false))
local a = M.roll(p, e, true, c, 0)
assert(a.bag.owl == 1 and M.preview(a, e, true)[1].chance == 1)
local b = M.roll(a, e, true, c, 0)
assert(b.bag.fox == 1 and b.pity.ivy == 0 and b.money.coins == 0)
```

## Related

[[Server modules]] · [[Testing game logic]] · [[Policy]]
