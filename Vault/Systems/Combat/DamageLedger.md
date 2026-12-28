---
tags: ["server", "combat", "module"]
summary: "Divide a fixed bounty among recent contributors with deterministic integer rounding."
aliases: ["Damage Ledger"]
---
# DamageLedger

Divide a fixed bounty among recent contributors with deterministic integer rounding.

Record actual health lost after mitigation. Use positive user IDs and clear the victim ledger when settling a defeat.

**Dependencies**  [[Guard]]

## Interface

- `Ledger.record(s, id, amount, now)`
- `Ledger.settle(s, now, window, points)`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.DamageLedger)
local s = {}
M.record(s, 7, 99, 1)
for i = 1, 3 do
	assert(M.record(s, i, 5, 11))
end
local split = M.settle(s, 13, 4, 10)
assert(split[1] == 4 and split[2] == 3 and split[3] == 3 and not split[7])
assert(not next(M.settle(s, 14, 5, 10)))
```

## Related

[[Server modules]] · [[Testing game logic]] · [[AssistCredit]] · [[BallisticArc]] · [[BossPhases]] · [[ChargeCast]] · [[ComboChain]] · [[Cooldowns]]
