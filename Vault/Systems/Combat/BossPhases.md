---
tags: ["server", "combat", "module"]
summary: "Emit each crossed boss-health threshold, even when one hit skips a phase."
aliases: ["Boss Phases"]
---
# BossPhases

Emit each crossed boss-health threshold, even when one hit skips a phase.

Declare descending fractions. Trigger phase effects from the emitted list once and reset only on a fresh boss.

**Dependencies**  [[Guard]]

## Interface

- `Phases.new(maxHP, thresholds)`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.BossPhases)
local f = M.new(100, { { at = 0.75, id = "rage" }, { at = 0.3, id = "flight" } })
assert(#f(90) == 0 and #f(25) == 2 and #f(100) == 0 and #f(20) == 0)
```

## Related

[[Server modules]] · [[Testing game logic]] · [[AssistCredit]] · [[BallisticArc]] · [[ChargeCast]] · [[ComboChain]] · [[Cooldowns]] · [[Damage]]
