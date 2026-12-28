---
tags: ["server", "puzzle", "module"]
summary: "Rotate pipes and flood connected reciprocal sockets to verify powered targets and leaks."
---
# Circuit

Rotate pipes and flood connected reciprocal sockets to verify powered targets and leaks.

Encode sockets as bits 1 north, 2 east, 4 south, 8 west. Choose whether an open end prevents completion.

**Dependencies**  [[Guard]]

## Interface

- `C.rotate(code, turns)`
- `C.trace(tiles, w, source, targets, sealed)`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.Circuit)
assert(M.rotate(8, 1) == 1 and M.rotate(5, 1) == 10)
local ok, v, n = M.trace({ 2, 12, 0, 1 }, 2, 1, { 4 }, true)
assert(ok and v[4] and n == 0)
assert(not M.trace({ 2, 10, 8, 0 }, 2, 1, { 3 }, false))
assert(not M.trace({ 3, 8, 0, 0 }, 2, 1, { 2 }, true))
```

## Related

[[Server modules]] · [[Testing game logic]] · [[LightsPuzzle]] · [[PairMemory]] · [[PuzzleSequence]] · [[TileSlide]]
