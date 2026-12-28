---
tags: ["server", "obby", "module"]
summary: "Track a coyote-time jump, buffered input and a limited number of midair jumps."
aliases: ["Air Jump"]
---
# AirJump

Track a coyote-time jump, buffered input and a limited number of midair jumps.

Use grounded transitions from validated contacts. Send the resulting jump kind to the movement controller and clear buffered input on respawn.

**Dependencies**  [[Guard]]

## Interface

- `Jump.new(extra, coyote, buffer)`
- `Jump.tick(s, t, onGround, press)`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.AirJump)
local j = M.new(1, 0.1, 0.14)
M.tick(j, 0, true, false)
assert(M.tick(j, 0.08, false, true) == "ground" and M.tick(j, 0.5, false, true) == "air")
assert(not M.tick(j, 0.8, false, true) and M.tick(j, 0.9, true, false) == "ground")
assert(not M.tick(j, 0.905, true, true) and not M.tick(j, 0.6, false, true))
```

## Related

[[Server modules]] · [[Testing game logic]] · [[Checkpoints]] · [[CollapseTiles]] · [[MovingPlatform]]
