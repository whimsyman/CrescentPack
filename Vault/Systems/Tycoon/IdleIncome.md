---
tags: ["server", "tycoon", "module"]
summary: "Compute capped offline earnings with fractional carry and clock rollback protection."
aliases: ["Idle Income"]
---
# IdleIncome

Compute capped offline earnings with fractional carry and clock rollback protection.

Use the saved server timestamp and a trusted production rate. Save timestamp and remainder with the awarded balance.

**Dependencies**  [[Guard]] · [[Wallet]]

## Interface

- `Income.collect(p, now, rate, cap, currency)`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.IdleIncome)
local p = M.collect({}, 0, 0.6, 2, "g")
local a = M.collect(p, 1, 0.6, 2, "g")
local b = M.collect(a, 90, 0.6, 2, "g")
assert(b.money.g == 1 and not M.collect(b, 1, 1, 5, "g"))
assert(M.collect(b, 90, 1, 5, "g").money.g == 1)
```

## Related

[[Server modules]] · [[Testing game logic]] · [[Conveyor]] · [[FactoryShift]] · [[PlotClaims]] · [[PowerGrid]] · [[ProductionLine]] · [[Tycoon]]
