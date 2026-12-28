---
tags: ["server", "simulation", "module"]
summary: "Equip a limited set of unique companions and aggregate their capped item bonuses."
aliases: ["Pet Roster"]
---
# PetRoster

Equip a limited set of unique companions and aggregate their capped item bonuses.

Look up pet instances by server-issued IDs. Revalidate slots when trading or replacing pets.

**Dependencies**  [[Guard]]

## Interface

- `Pets.select(owned, ids, slots, cap)`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.PetRoster)
local o = { a = { bonus = 0.7 }, b = { bonus = 0.5 } }
local s, m = M.select(o, { "a", "b" }, 2, 1)
assert(s.b and m == 2 and not M.select(o, { "a", "a" }, 2, 1) and not M.select(o, { "x" }, 2, 1))
```

## Related

[[Server modules]] · [[Testing game logic]] · [[Farming]] · [[FarmMarket]] · [[Fishing]] · [[Incubator]] · [[KitchenStation]] · [[PetFusion]]
