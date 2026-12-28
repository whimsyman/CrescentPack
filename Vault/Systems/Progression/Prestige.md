---
tags: ["server", "progression", "module"]
summary: "Reset selected resources for a permanent multiplier after a rising threshold."
---
# Prestige

Reset selected resources for a permanent multiplier after a rising threshold.

Choose exactly which balances reset. Persist the new rank before applying the multiplier to production.

**Dependencies**  [[Guard]]

## Interface

- `Prestige.cost(rank, c)`
- `Prestige.reset(p, c)`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.Prestige)
local cfg = { base = 100, growth = 2, max = 2, currency = "gold", bonus = 0.5 }
local p, m = M.reset({ money = { gold = 200, gem = 8 } }, cfg)
assert(p.rank == 1 and p.money.gold == 0 and p.money.gem == 8 and m == 1.5)
assert(not M.reset(p, cfg) and not M.cost(2, cfg))
```

## Related

[[Server modules]] · [[Testing game logic]] · [[DailyMissions]] · [[DailyRewards]] · [[Experience]] · [[Mailbox]] · [[PromoCodes]] · [[Quests]]
