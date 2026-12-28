---
tags: ["server", "competition", "module"]
summary: "Contest a point, neutralize the previous owner and earn a new capture."
aliases: ["Zone Control"]
---
# ZoneControl

Contest a point, neutralize the previous owner and earn a new capture.

Feed the server occupancy counts after validating living players. Multiple teams on the point freeze progress.

**Dependencies**  [[Guard]]

## Interface

- `Zone.step(zone, counts, dt, seconds)`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.ZoneControl)
local z = {}
assert(M.step(z, { a = 1, b = 1 }, 5, 5) == "contested")
assert(M.step(z, { a = 1 }, 5, 5) == "captured" and z.owner == "a")
assert(M.step(z, { b = 2 }, 5, 5) == "neutral" and not z.owner)
```

## Related

[[Server modules]] · [[Testing game logic]] · [[CaptureFlag]] · [[Elo]] · [[Ranking]]
