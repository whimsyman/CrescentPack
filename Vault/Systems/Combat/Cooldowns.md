---
tags: ["server", "combat", "module"]
summary: "Limit ability charges with sequential recovery and an accurate time-to-next-charge."
---
# Cooldowns

Limit ability charges with sequential recovery and an accurate time-to-next-charge.

Use one instance per ability with the same monotonic server clock. Forget players on removal.

**Dependencies**  [[Guard]]

## Interface

- `C.new(maximum, recharge)`
- `api:spend(id, now)`
- `api:forget(id)`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.Cooldowns)
local c = M.new(2, 3)
assert(c:spend(7, 1) and c:spend(7, 1) and not c:spend(7, 2))
local ok, wait = c:spend(7, 3)
assert(not ok and wait == 1 and c:spend(7, 4) and not c:spend(7, 4))
assert(c:spend(7, 10) and c:spend(7, 10))
```

## Related

[[Server modules]] · [[Testing game logic]] · [[AssistCredit]] · [[BallisticArc]] · [[BossPhases]] · [[ChargeCast]] · [[ComboChain]] · [[Damage]]
