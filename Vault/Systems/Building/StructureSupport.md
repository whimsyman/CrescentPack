---
tags: ["server", "building", "module"]
summary: "Find unsupported building pieces after removing a post, wall or foundation."
aliases: ["Structure Support"]
---
# StructureSupport

Find unsupported building pieces after removing a post, wall or foundation.

Construct a graph from verified attachment sockets. Ask for a preview of affected pieces before committing removal, especially on a shared build.

**Dependencies**  [[Guard]]

## Interface

- `S.preview(records, removed)`

## Rejection cases

The calling service should handle these results before updating the UI or committing state.

`link` · `missing` · `record`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.StructureSupport)
local r = {
	Slab = { grounded = true, supports = { "Wall" } },
	Wall = { supports = { "Roof" } },
	Roof = {
		supports = { "Wall" },
	},
}
assert(#M.preview(r) == 0)
local lost = M.preview(r, "Slab")
assert(lost[1] == "Roof" and lost[2] == "Wall")
r.Post = { grounded = true, supports = { "Roof" } }
assert(#M.preview(r, "Slab") == 0 and not M.preview(r, "Door"))
```

## Related

[[Server modules]] · [[Testing game logic]] · [[Blueprint]] · [[BuildGrid]]
