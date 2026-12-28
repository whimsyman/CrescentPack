---
tags: ["server", "rpg", "module"]
summary: "Spend points on a prerequisite graph with ranked talents and exclusive branches."
aliases: ["Talent Tree"]
---
# TalentTree

Spend points on a prerequisite graph with ranked talents and exclusive branches.

Version the server talent catalog. Recheck old builds against it during profile migration.

**Dependencies**  [[Guard]]

## Interface

- `Tree.buy(profile, id, defs)`

## Rejection cases

The calling service should handle these results before updating the UI or committing state.

`exclusive` · `locked` · `max` · `points` · `talent`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.TalentTree)
local defs = {
	base = { costs = { 1, 2 } },
	a = { costs = { 3 }, needs = { base = 2 }, branch = "path" },
	b = {
		costs = { 1 },
		branch = "path",
	},
}
local p = { points = 7 }
assert(not M.buy(p, "a", defs))
local n = M.buy(M.buy(p, "base", defs), "base", defs)
local a = M.buy(n, "a", defs)
assert(a.points == 1 and not M.buy(a, "b", defs) and not M.buy(n, "base", defs) and not p.talents)
```

## Related

[[Server modules]] · [[Testing game logic]] · [[Dialogue]] · [[Durability]] · [[Equipment]] · [[SetBonuses]]
