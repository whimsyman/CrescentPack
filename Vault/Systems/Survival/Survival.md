---
tags: ["server", "survival", "module"]
summary: "Drain hunger, hydration and health by elapsed time with partial-tick starvation."
---
# Survival

Drain hunger, hydration and health by elapsed time with partial-tick starvation.

Feed server delta time and a climate multiplier. Use inventory-backed consumables for recovery.

**Dependencies**  [[Guard]]

## Interface

- `S.tick(p, dt, c)`
- `S.consume(p, stats)`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.Survival)
local p = { food = 20, water = 2, hp = 100 }
local a = M.tick(p, 5, { foodRate = 1, waterRate = 1, damage = 3 })
assert(a.food == 15 and a.hp == 91 and a.water == 0)
assert(M.consume(a, { water = 160 }).water == 100)
```

## Related

[[Server modules]] · [[Testing game logic]] · [[FloodEscape]] · [[ResourceNode]] · [[ShrinkingRing]]
