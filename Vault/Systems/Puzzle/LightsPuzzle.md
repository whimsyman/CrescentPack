---
tags: ["server", "puzzle", "module"]
summary: "Toggle a cell and its neighbors on a rectangular lights-out board with a guaranteed solution."
aliases: ["Lights Puzzle"]
---
# LightsPuzzle

Toggle a cell and its neighbors on a rectangular lights-out board with a guaranteed solution.

Scramble by applying legal moves to an empty board. A repeated move is its own inverse.

**Dependencies**  [[Guard]]

## Interface

- `B.press(s, i)`
- `B.new(w, h, moves)`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.LightsPuzzle)
local s = M.new(3, 4, { 3 })
assert(s.on[3] and s.on[6] and not s.on[4])
assert(not M.press(s, 13))
local out, won = M.press(s, 3)
assert(won and out.moves == 1 and s.moves == 0)
```

## Related

[[Server modules]] · [[Testing game logic]] · [[Circuit]] · [[PairMemory]] · [[PuzzleSequence]] · [[TileSlide]]
