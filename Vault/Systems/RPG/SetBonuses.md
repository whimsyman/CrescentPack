---
tags: ["server", "rpg", "module"]
summary: "Count distinct equipped items and activate every reached set threshold."
aliases: ["Set Bonuses"]
---
# SetBonuses

Count distinct equipped items and activate every reached set threshold.

Calculate on the server after equipping, trading or consuming an item. Only owned gear in the matching slot contributes.

**Dependencies**  [[Equipment]]

## Interface

- `Bonuses.resolve(profile, items, sets)`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.SetBonuses)
local p = { gear = { head = "hat", body = "robe" }, bag = { hat = 1, robe = 1 } }
local defs = {
	hat = { slot = "head", set = "ice", bonus = { hp = 3 } },
	robe = {
		slot = "body",
		set = "ice",
		bonus = { hp = 4 },
	},
}
local sets = { ice = { [2] = { hp = 5 } } }
local stats, a = M.resolve(p, defs, sets)
assert(stats.hp == 12 and a[1] == "ice/2")
p.bag.hat = nil
assert(M.resolve(p, defs, sets).hp == 4)
```

## Related

[[Server modules]] · [[Testing game logic]] · [[Dialogue]] · [[Durability]] · [[Equipment]] · [[TalentTree]]
