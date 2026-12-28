---
tags: ["server", "racing", "module"]
summary: "Keep personal best runs with bounded ghost samples and interpolate playback."
aliases: ["Time Trial"]
---
# TimeTrial

Keep personal best runs with bounded ghost samples and interpolate playback.

Sample server positions at consistent intervals. Exclude paused time and reject invalid runs before replacing the saved replay.

**Dependencies**  [[Guard]]

## Interface

- `Trial.record(track, t, x, y, z)`
- `Trial.sample(track, t)`
- `Trial.best(old, track)`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.TimeTrial)
local t = {}
assert(M.record(t, 0, 0, 0, 0) and M.record(t, 2, 4, 8, 16))
assert(not M.record(t, 1, 1, 1, 1) and M.sample(t, 1)[3] == 8 and M.sample(t, 5)[1] == 4)
assert(M.best(nil, t)[2][1] == 2)
```

## Related

[[Server modules]] · [[Testing game logic]] · [[DriftScore]] · [[GhostRun]] · [[KartSession]] · [[PitCrew]] · [[RaceGate]] · [[RaceTimer]]
