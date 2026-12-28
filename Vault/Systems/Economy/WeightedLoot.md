---
tags: ["server", "economy", "module"]
summary: "Build a probability table and sample it once with a server roll."
aliases: ["Weighted Loot"]
---
# WeightedLoot

Build a probability table and sample it once with a server roll.

Use the same weights for display and selection. Pass a uniform value in [0,1) from a server RNG after applying policy checks.

**Dependencies**  [[Guard]]

## Interface

- `Loot.odds(entries)`
- `Loot.draw(entries, roll)`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.WeightedLoot)
local pool = { { id = "A", weight = 1 }, { id = "B", weight = 3 } }
assert(M.odds(pool)[2].chance == 0.75)
assert(M.draw(pool, 0) == "A" and M.draw(pool, 0.25) == "B")
assert(not M.draw(pool, 1) and not M.draw({}, 0.1))
```

## Related

[[Server modules]] · [[Testing game logic]] · [[EggHatch]] · [[Fishing]] · [[Barter]] · [[Crafting]] · [[Inventory]] · [[Rewards]]
