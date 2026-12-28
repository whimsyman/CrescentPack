---
tags: ["server", "obby", "module"]
summary: "Arm, drop and restore breakaway platforms using absolute deadlines."
aliases: ["Collapse Tiles"]
---
# CollapseTiles

Arm, drop and restore breakaway platforms using absolute deadlines.

Use a server-owned tile ID per part. Sample the phase on join so late arrivals see the same platform state.

**Dependencies**  [[Guard]]

## Interface

- `Tiles.phase(tiles, id, now)`
- `Tiles.touch(tiles, id, now, warn, down)`
- `Tiles.restore(tiles, t)`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.CollapseTiles)
local t = {}
assert(M.touch(t, "a", 4, 1, 3) and not M.touch(t, "a", 4.5, 1, 4))
assert(M.phase(t, "a", 4.8) == "shaking" and M.phase(t, "a", 5) == "gone")
assert(#M.restore(t, 7.99) == 0 and M.restore(t, 8)[1] == "a" and not t.a)
```

## Related

[[Server modules]] · [[Testing game logic]] · [[AirJump]] · [[Checkpoints]] · [[MovingPlatform]]
