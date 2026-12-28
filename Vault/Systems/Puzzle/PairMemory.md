---
tags: ["server", "puzzle", "module"]
summary: "Resolve a two-card memory game with delayed reveal, turn rotation and private face values."
aliases: ["Pair Memory"]
---
# PairMemory

Resolve a two-card memory game with delayed reveal, turn rotation and private face values.

Keep faces server-side and replicate only the two revealed IDs. Call advance on the server clock before accepting the next reveal.

**Dependencies**  [[Guard]]

## Interface

- `P.new(faces, seats, delay)`
- `P.advance(s, t)`
- `P.flip(s, seat, i, t)`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.PairMemory)
local s = M.new({ "a", "b", "a", "b" }, 2, 1)
assert(M.flip(s, 1, 1, 0) == "a" and not M.flip(s, 1, 1, 0))
assert(M.flip(s, 1, 2, 1) and not M.advance(s, 1.5) and M.advance(s, 2))
assert(s.seat == 2 and M.flip(s, 2, 1, 3) and M.flip(s, 2, 3, 4))
assert(s.scores[2] == 1 and M.advance(s, 6) and not M.flip(s, 2, 3, 7))
```

## Related

[[Server modules]] · [[Testing game logic]] · [[Circuit]] · [[LightsPuzzle]] · [[PuzzleSequence]] · [[TileSlide]]
