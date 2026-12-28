---
tags: ["server", "obby", "module"]
summary: "Ordered stage progression with monotonic unlocks and replayable respawn selection."
---
# Checkpoints

Ordered stage progression with monotonic unlocks and replayable respawn selection.

Use server-confirmed checkpoint contacts and trusted stage indices. Teleport only to registered spawn points.

**Dependencies**  [[Guard]]

## Interface

- `C.touch(p, index, count)`
- `C.respawn(p, spawns)`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.Checkpoints)
local p = M.touch({}, 1, 4)
assert(not M.touch(p, 3, 4))
local second = M.touch(p, 2, 4)
local replay, unlocked = M.touch(second, 1, 4)
assert(not unlocked and replay.stage == 2 and M.respawn(replay, { "a", "b" }) == "a")
```

## Related

[[Server modules]] · [[Testing game logic]] · [[AirJump]] · [[CollapseTiles]] · [[MovingPlatform]]
