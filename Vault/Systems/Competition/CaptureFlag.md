---
tags: ["server", "competition", "module"]
summary: "Coordinate pickup, carrier drops, automatic returns and home-base capture rules."
aliases: ["Capture Flag"]
---
# CaptureFlag

Coordinate pickup, carrier drops, automatic returns and home-base capture rules.

Call only after server proximity checks. Drop the flag on death or disconnect and tick the return timer independently.

**Dependencies**  Standalone

## Interface

- `Flag.new(owner)`
- `Flag.touch(f, user, team)`
- `Flag.drop(f, user, now, delay)`
- `Flag.tick(f, now)`
- `Flag.score(f, own, user)`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.CaptureFlag)
local red, blue = M.new("red"), M.new("blue")
assert(M.touch(red, 7, "blue") and not M.touch(red, 8, "blue"))
assert(M.drop(red, 7, 4, 6) and not M.tick(red, 9) and M.tick(red, 10))
assert(M.touch(red, 7, "blue") and M.score(red, blue, 7) and not M.score(red, blue, 7))
```

## Related

[[Server modules]] · [[Testing game logic]] · [[Elo]] · [[Ranking]] · [[ZoneControl]]
