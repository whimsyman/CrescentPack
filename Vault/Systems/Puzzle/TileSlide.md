---
tags: ["server", "puzzle", "module"]
summary: "Create solvable sliding tiles, track legal moves and recognize a restored picture."
aliases: ["Tile Slide"]
---
# TileSlide

Create solvable sliding tiles, track legal moves and recognize a restored picture.

Expose a numbered board to the client. Keep the current blank and move counter on the server.

**Dependencies**  [[Guard]]

## Interface

- `B.move(s, i)`
- `B.new(width, steps, random)`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.TileSlide)
local s = M.new(4, 1, function()
	return 1
end)
assert(s.blank == 12 and not M.move(s, 13))
local ok, won = M.move(s, 16)
assert(ok and won and s.board[16] == 0 and s.moves == 1)
```

## Related

[[Server modules]] · [[Testing game logic]] · [[Circuit]] · [[LightsPuzzle]] · [[PairMemory]] · [[PuzzleSequence]]
