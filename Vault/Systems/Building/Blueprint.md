---
tags: ["server", "building", "module"]
summary: "Audit an entire saved layout against plot bounds, unique object IDs, occupied cells and material costs."
---
# Blueprint

Audit an entire saved layout against plot bounds, unique object IDs, occupied cells and material costs.

Validate a draft layout in memory first. Apply the approved copy only after a server permission check and payment. Convert plot cells to world coordinates during placement.

**Dependencies**  [[BuildGrid]] · [[Guard]]

## Interface

- `Plan.audit(width, depth, rows, catalog, budget)`

## Rejection cases

The calling service should handle these results before updating the UI or committing state.

`budget` · `catalog` · `fields` · `input` · `overlap` · `sparse`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.Blueprint)
local catalog = { Gate = { w = 2, d = 1, price = 4 } }
local x =
	{ { id = "a", item = "Gate", x = 0, z = 0, turn = 0 }, { id = "b", item = "Gate", x = 2, z = 0, turn = 1 } }
local plan = M.audit(3, 3, x, catalog, 10)
assert(plan.cost == 8)
assert(not M.audit(3, 3, x, catalog, 5))
x[2].x = 0
assert(not M.audit(3, 3, x, catalog, 10) and plan.placements[2].x == 2)
x[2].price = 0
assert(not M.audit(3, 3, x, catalog, 10))
```

## Related

[[Server modules]] · [[Testing game logic]] · [[BuildGrid]] · [[StructureSupport]]
