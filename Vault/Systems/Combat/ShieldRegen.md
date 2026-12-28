---
tags: ["server", "combat", "module"]
summary: "Absorb incoming damage and restore a shield only after an uninterrupted delay."
aliases: ["Shield Regen"]
---
# ShieldRegen

Absorb incoming damage and restore a shield only after an uninterrupted delay.

Run after mitigation and before health loss. Return overflow damage and a one-time break flag for feedback.

**Dependencies**  [[Guard]]

## Interface

- `Shield.new(cap, rate, wait, now)`
- `Shield.step(s, now, damage)`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.ShieldRegen)
local s = M.new(30, 5, 2, 0)
local through, broke = M.step(s, 1, 50)
assert(through == 20 and broke)
local _, again = M.step(s, 2, 3)
assert(not again and M.step(s, 5, 2) == 0 and s.value == 3)
assert(not M.step(s, 3, 4))
```

## Related

[[Server modules]] · [[Testing game logic]] · [[AssistCredit]] · [[BallisticArc]] · [[BossPhases]] · [[ChargeCast]] · [[ComboChain]] · [[Cooldowns]]
