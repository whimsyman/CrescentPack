---
tags: ["server", "rpg", "module"]
summary: "Equip owned gear into compatible slots and total its stat modifiers."
---
# Equipment

Equip owned gear into compatible slots and total its stat modifiers.

Recompute stats from the trusted item definitions when the bag changes. Reject duplicate gear across slots.

**Dependencies**  Standalone

## Interface

- `Equipment.equip(p, defs, slot, id)`
- `Equipment.stats(p, defs)`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.Equipment)
local d = { hat = { slot = "head", bonus = { armor = 3 } } }
local p = M.equip({ bag = { hat = 1 } }, d, "head", "hat")
assert(M.stats(p, d).armor == 3 and not M.equip(p, d, "hand", "hat"))
assert(not M.stats(M.equip(p, d, "head", nil), d).armor)
```

## Related

[[Server modules]] · [[Testing game logic]] · [[SetBonuses]] · [[Dialogue]] · [[Durability]] · [[TalentTree]]
