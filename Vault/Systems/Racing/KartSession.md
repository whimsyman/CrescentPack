---
tags: ["server", "racing", "module"]
summary: "Interpolate exact gate times between car samples and enforce ordered laps, step bounds and split durations."
aliases: ["Kart Session"]
---
# KartSession

Interpolate exact gate times between car samples and enforce ordered laps, step bounds and split durations.

Supply adjacent server snapshots in the expected gate frame. Reset the sample after teleport or respawn. Check the driver's authority separately.

**Dependencies**  [[Guard]] · [[RaceGate]] · [[RaceTimer]]

## Interface

- `Kart.new(start, laps, course, maxSpeed, maxInterval)`
- `api:expected()`
- `api:cross(gate, from, to, t0, t1)`

## Rejection cases

The calling service should handle these results before updating the UI or committing state.

`crossing` · `sample` · `split`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.KartSession)
local r = M.new(0, 1, { { width = 8, height = 6, minimum = 1 }, { width = 8, height = 6, minimum = 2 } }, 40, 0.5)
local a, b = { 0, 0, 2 }, { 0, 0, -2 }
assert(not r:cross(2, a, b, 1, 1.5) and not r:cross(1, b, a, 1, 1.5))
assert(not r:cross(1, a, b, 1, 1.01) and not r:cross(1, a, b, 0.25, 0.5))
local first = r:cross(1, a, b, 1, 1.5)
assert(first.time == 1.25 and r:expected() == 2 and not r:cross(2, a, b, 2, 2.5))
local last = r:cross(2, a, b, 3, 3.5)
assert(last.finish == 3.25 and last.splits[1] == 3.25 and #first.splits == 0)
assert(not r:expected() and not r:cross(1, a, b, 5, 5.5))
```

## Related

[[Server modules]] · [[Testing game logic]] · [[DriftScore]] · [[PitCrew]] · [[RaceGate]] · [[RaceTimer]] · [[Relay]] · [[TimeTrial]]
