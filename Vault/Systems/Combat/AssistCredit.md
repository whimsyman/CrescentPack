---
tags: ["server", "combat", "module"]
summary: "Attribute assists and proportional integer shares from recent confirmed damage."
aliases: ["Assist Credit"]
---
# AssistCredit

Attribute assists and proportional integer shares from recent confirmed damage.

Record effective damage after shields and overkill. Pay once on defeat and clear state at respawn.

**Dependencies**  [[Guard]]

## Interface

- `Credit.new(window)`
- `api:record(id, damage, now)`
- `api:settle(now, amount)`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.AssistCredit)
local c = M.new(8)
c:record(9, 80, 0)
c:record(1, 5, 8)
c:record(2, 5, 9)
local payouts = c:settle(10, 7)
assert(not payouts[9] and payouts[1] + payouts[2] == 7 and not c:settle(10, 7))
```

## Related

[[Server modules]] · [[Testing game logic]] · [[BallisticArc]] · [[BossPhases]] · [[ChargeCast]] · [[ComboChain]] · [[Cooldowns]] · [[Damage]]
