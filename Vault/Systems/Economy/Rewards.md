---
tags: ["server", "economy", "module"]
summary: "Commit currency and item bundles together without partial payouts."
---
# Rewards

Commit currency and item bundles together without partial payouts.

Treat the returned profile as a replacement. When any check fails keep the old profile intact.

**Dependencies**  [[Inventory]] · [[Wallet]]

## Interface

- `Rewards.apply(profile, bundle, config)`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.Rewards)
local cfg = { items = { axe = { stack = 1 } }, slots = 1 }
local p = { money = { coin = 8 } }
local r = M.apply(p, { money = { coin = -7 }, items = { axe = 1 } }, cfg)
assert(r.money.coin == 1 and r.bag.axe == 1)
assert(not M.apply(p, { money = { coin = -7 }, items = { axe = 2 } }, cfg) and p.money.coin == 8)
```

## Related

[[Server modules]] · [[Testing game logic]] · [[Crafting]] · [[DailyRewards]] · [[EggHatch]] · [[PromoCodes]] · [[Quests]] · [[Receipts]]
