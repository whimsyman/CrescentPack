---
tags: ["server", "combat", "module"]
summary: "Resolve armor, temporary shields, invulnerability and knockout transitions."
---
# Damage

Resolve armor, temporary shields, invulnerability and knockout transitions.

Take damage amounts from server-owned abilities. Validate line of sight, teams and hits before calling resolve.

**Dependencies**  [[Guard]]

## Interface

- `Damage.resolve(target, power, now)`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.Damage)
local t = { hp = 12, shield = 4, armor = 100, immuneUntil = 2 }
assert(not M.resolve(t, 10, 1) and not M.resolve(t, 0 / 0, 3))
local a, r = M.resolve(t, 20, 2)
assert(a.hp == 6 and a.shield == 0 and r.blocked == 4 and t.hp == 12)
local b, k = M.resolve(a, 50, 3)
assert(k.knockout and not M.resolve(b, 1, 4))
```

## Related

[[Server modules]] · [[Testing game logic]] · [[StrikeCast]] · [[TowerBattery]] · [[AssistCredit]] · [[BallisticArc]] · [[BossPhases]] · [[ChargeCast]]
