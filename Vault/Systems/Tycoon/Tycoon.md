---
tags: ["server", "tycoon", "module"]
summary: "Buy machines through a prerequisite graph and calculate passive production."
---
# Tycoon

Buy machines through a prerequisite graph and calculate passive production.

Keep the build graph server-side and validate plot ownership. Separate production accounting from physical conveyor effects.

**Dependencies**  [[Guard]] · [[Wallet]]

## Interface

- `T.buy(p, id, c)`
- `T.rate(p, c)`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.Tycoon)
local c = { mine = { cost = 5, rate = 1 }, mill = { cost = 15, rate = 4, needs = { "mine" } } }
local p = { money = { cash = 20 } }
assert(not M.buy(p, "mill", c))
local a = M.buy(p, "mine", c)
assert(not M.buy(a, "mine", c))
local b = M.buy(a, "mill", c)
assert(b.money.cash == 0 and M.rate(b, c) == 5)
```

## Related

[[Server modules]] · [[Testing game logic]] · [[FactoryShift]] · [[Conveyor]] · [[IdleIncome]] · [[PlotClaims]] · [[PowerGrid]] · [[ProductionLine]]
