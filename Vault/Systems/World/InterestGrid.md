---
tags: ["server", "world", "module"]
summary: "Index actors in sparse world cells and query nearby IDs with exact horizontal distance."
aliases: ["Interest Grid"]
---
# InterestGrid

Index actors in sparse world cells and query nearby IDs with exact horizontal distance.

Update from server snapshots. Remove despawned actors and use the result as a broad phase before height and visibility checks.

**Dependencies**  [[Guard]]

## Interface

- `Index.new(size)`
- `api:remove(id)`
- `api:move(id, x, z)`
- `api:query(x, z, r)`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.InterestGrid)
local grid = M.new(8)
assert(grid:move("a", -1, 0) and grid:move("b", 1, 1))
assert(table.concat(grid:query(0, 0, 2)) == "ab")
grid:move("a", 64, -40)
assert(grid:query(0, 0, 1.5)[1] == "b")
assert(grid:remove("b") and #grid:query(0, 0, 4) == 0 and not grid:query(0, 0, 1e7))
```

## Related

[[Server modules]] · [[Testing game logic]] · [[DayNight]] · [[DungeonKeys]] · [[Expedition]] · [[Maze]] · [[Mechanism]] · [[PropMotion]]
