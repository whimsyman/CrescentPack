---
tags: ["server", "puzzle", "module"]
summary: "Detect overlapping symbol sequences and report progress after each input."
aliases: ["Puzzle Sequence"]
---
# PuzzleSequence

Detect overlapping symbol sequences and report progress after each input.

Give the server a fixed solution. Debounce switch contacts and retain matching suffixes when a guess is wrong.

**Dependencies**  Standalone

## Interface

- `Puzzle.new(pattern)`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.PuzzleSequence)
local press = M.new({ "a", "a", "b" })
assert(press("a") == 1 and press("a") == 2 and press("a") == 2)
local n, solved = press("b")
assert(n == 3 and solved and press("x") == 0)
```

## Related

[[Server modules]] · [[Testing game logic]] · [[Circuit]] · [[LightsPuzzle]] · [[PairMemory]] · [[TileSlide]]
