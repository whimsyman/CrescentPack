---
tags: ["server", "combat", "module"]
summary: "Spend energy immediately, delay recovery and clamp regeneration to a maximum."
---
# Stamina

Spend energy immediately, delay recovery and clamp regeneration to a maximum.

Use absolute server time and let the client animate the last confirmed value. Reject negative costs.

**Dependencies**  [[Guard]]

## Interface

- `Energy.new(cap, rate, delay, now)`
- `energy:read(t)`
- `energy:spend(cost, t)`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.Stamina)
local e = M.new(10, 2, 1, 5)
assert(e:spend(8, 5) and not e:spend(3, 6) and e:read(7) == 4)
assert(e:read(20) == 10 and not e:spend(-2, 20) and not e:read(4))
```

## Related

[[Server modules]] · [[Testing game logic]] · [[AssistCredit]] · [[BallisticArc]] · [[BossPhases]] · [[ChargeCast]] · [[ComboChain]] · [[Cooldowns]]
