---
tags: ["server", "rpg", "module"]
summary: "Apply tool wear and quote a material repair without consuming partial ingredients."
---
# Durability

Apply tool wear and quote a material repair without consuming partial ingredients.

Check instance ownership and the action that caused wear. Commit tool state and the returned bag together.

**Dependencies**  [[Guard]] · [[Inventory]]

## Interface

- `Wear.use(tool, cost)`
- `Wear.repair(tool, bag, def, items, slots)`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.Durability)
local t, last = M.use({ remaining = 2 }, 2)
assert(last and not M.use(t, 1))
local d = { max = 11, fixPer = 5, part = "ore" }
local items = { ore = { stack = 10 } }
assert(not M.repair(t, { ore = 2 }, d, items, 2))
local repaired, bag = M.repair(t, { ore = 3 }, d, items, 2)
assert(repaired.remaining == 11 and not bag.ore and t.remaining == 0)
```

## Related

[[Server modules]] · [[Testing game logic]] · [[Dialogue]] · [[Equipment]] · [[SetBonuses]] · [[TalentTree]]
