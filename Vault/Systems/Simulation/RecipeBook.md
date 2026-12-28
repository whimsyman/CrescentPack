---
tags: ["server", "simulation", "module"]
summary: "Discover recipes by matching exact unordered ingredient multisets."
aliases: ["Recipe Book"]
---
# RecipeBook

Discover recipes by matching exact unordered ingredient multisets.

Resolve the recipe on the server and use Crafting to perform the inventory exchange separately.

**Dependencies**  [[Guard]]

## Interface

- `Book.index(recipes)`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.RecipeBook)
local lookup = M.index({ cake = { needs = { flour = 2, milk = 1 } } })
assert(lookup({ milk = 1, flour = 2 }) == "cake" and not lookup({ milk = 1, flour = 2, egg = 1 }))
assert(not lookup({ milk = -1 }))
```

## Related

[[Server modules]] · [[Testing game logic]] · [[Farming]] · [[FarmMarket]] · [[Fishing]] · [[Incubator]] · [[KitchenStation]] · [[PetFusion]]
