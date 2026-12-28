---
tags: ["server", "building", "module"]
summary: "Reserve rotated rectangular footprints and reject out-of-bounds or conflicting cells."
aliases: ["Build Grid"]
---
# BuildGrid

Reserve rotated rectangular footprints and reject out-of-bounds or conflicting cells.

Use plot-local integral coordinates. Commit server costs after a successful reservation and undo the reservation if payment fails.

**Dependencies**  [[Guard]]

## Interface

- `Grid.new(width, height)`
- `g:place(id, x, z, w, d, turn)`
- `g:remove(id)`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.BuildGrid)
local g = M.new(4, 4)
assert(g:place("a", 0, 1, 1, 3, 1) and not g:place("b", 2, 1, 1, 1, 0))
assert(not g:place("b", 3, 3, 1, 2, 0) and g:remove("a") and g:place("b", 2, 1, 2, 2, 0))
```

## Related

[[Server modules]] · [[Testing game logic]] · [[Blueprint]] · [[StructureSupport]]
