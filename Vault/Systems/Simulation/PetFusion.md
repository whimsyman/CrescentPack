---
tags: ["server", "simulation", "module"]
summary: "Combine three matching companions into a higher tier while protecting locked and equipped pets."
aliases: ["Pet Fusion"]
---
# PetFusion

Combine three matching companions into a higher tier while protecting locked and equipped pets.

Pick the output type and unique instance ID on the server. Keep this recipe deterministic and preserve the strongest input level.

**Dependencies**  [[Guard]]

## Interface

- `Fusion.plan(owned, ids, equipped, recipes, newId)`

## Rejection cases

The calling service should handle these results before updating the UI or committing state.

`ids` · `max` · `mismatch` · `species` · `unavailable`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.PetFusion)
local a =
	{ a = { species = "cub", level = 2 }, b = { species = "cub", level = 6 }, c = { species = "cub", level = 4 } }
local r = { cub = { result = "lynx", bonus = 0.3 } }
local ids = { "a", "b", "c" }
assert(not M.plan(a, { "a", "a", "c" }, {}, r, "d") and not M.plan(a, ids, { b = true }, r, "d"))
local n = M.plan(a, ids, {}, r, "d")
assert(not n.a and a.a and n.d.species == "lynx" and n.d.level == 6)
```

## Related

[[Server modules]] · [[Testing game logic]] · [[Farming]] · [[FarmMarket]] · [[Fishing]] · [[Incubator]] · [[KitchenStation]] · [[PetRoster]]
