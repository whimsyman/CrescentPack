---
tags: ["server", "economy", "module"]
summary: "Consume ingredients, charge a fee and create a recipe output in one step."
---
# Crafting

Consume ingredients, charge a fee and create a recipe output in one step.

Check the station and recipe unlock server-side first. Output of the same item cannot subsidize a missing ingredient.

**Dependencies**  [[Guard]] · [[Rewards]]

## Interface

- `Craft.make(p, config, id, batches)`

## Rejection cases

The calling service should handle these results before updating the UI or committing state.

`fee` · `ingredients` · `output` · `recipe` · `request`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.Crafting)
local c = {
	items = { ore = { stack = 9 }, bar = { stack = 2 } },
	slots = 1,
	recipes = {
		smelt = { needs = { ore = 2 }, makes = { bar = 1 } },
	},
}
local p = { bag = { ore = 4 } }
assert(M.make(p, c, "smelt", 2).bag.bar == 2)
assert(not M.make(p, c, "smelt", 1) and not M.make(p, c, "smelt", 3) and p.bag.ore == 4)
```

## Related

[[Server modules]] · [[Testing game logic]] · [[Barter]] · [[Inventory]] · [[Rewards]] · [[Shop]] · [[StoreOrders]] · [[VendorStock]]
