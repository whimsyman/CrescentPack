---
tags: ["server", "racing", "module"]
summary: "Track ordered gates, lap splits, final times and minimum section duration."
aliases: ["Race Timer"]
---
# RaceTimer

Track ordered gates, lap splits, final times and minimum section duration.

Supply server-clock times from validated gate crossings. Reject reversed, skipped and repeated crossings.

**Dependencies**  [[Guard]]

## Interface

- `Race.start(now, laps, minimum)`
- `Race.cross(r, gate, now)`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.RaceTimer)
local r = M.start(0, 2, { 2, 4 })
assert(not M.cross(r, 2, 5) and not M.cross(r, 1, 1))
assert(M.cross(r, 1, 2) and M.cross(r, 2, 6) and M.cross(r, 1, 9) and M.cross(r, 2, 14))
assert(r.finish == 14 and r.splits[2] == 8 and not M.cross(r, 1, 20))
```

## Related

[[Server modules]] · [[Testing game logic]] · [[KartSession]] · [[DriftScore]] · [[PitCrew]] · [[RaceGate]] · [[Relay]] · [[TimeTrial]]
