---
tags: ["server", "racing", "module"]
summary: "Record a bounded server replay with position interpolation, short-arc steering and discontinuity checks."
aliases: ["Ghost Run"]
---
# GhostRun

Record a bounded server replay with position interpolation, short-arc steering and discontinuity checks.

Sample validated vehicle positions and yaw in degrees at a fixed cadence. Discard a replay on respawn or an invalid sample. Replay against elapsed seconds locally. RaceGate and KartSession still decide the official result.

**Dependencies**  [[Guard]]

## Interface

- `M.new(cap, maxSpeed, maxGap)`
- `api:record(t, x, y, z, yaw)`
- `api:finish()`

## Rejection cases

The calling service should handle these results before updating the UI or committing state.

`closed` · `interval` · `origin` · `sample` · `speed`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.GhostRun)
local run = M.new(3, 100, 0.5)
assert(not run:record(1, 0, 0, 0, 0))
assert(run:record(0, 0, 0, 0, 350) and not run:finish())
assert(not run:record(0, 1, 0, 0, 0) and not run:record(0.1, 35, 0, 0, 1))
assert(not run:record(2, 1, 1, 1, 1) and not run:record(0.1, 0 / 0, 0, 0, 30))
assert(run:record(0.5, 40, 0, 0, 10) and run:record(1, 40, 30, 0, -10))
assert(not run:record(1.1, 40, 31, 0, -11))
local play, t = run:finish()
assert(t == 1 and play(0).yaw == 350 and play(0.25).yaw == 0 and play(0.25).x == 20)
assert(play(0.75).y == 15 and play(1).yaw == 350 and not play(1.01) and not run:finish())
```

## Related

[[Server modules]] · [[Testing game logic]] · [[DriftScore]] · [[KartSession]] · [[PitCrew]] · [[RaceGate]] · [[RaceTimer]] · [[Relay]]
