---
tags: ["server", "racing", "module"]
summary: "Chain controlled slides, bank after recovery and cancel points on a crash."
aliases: ["Drift Score"]
---
# DriftScore

Chain controlled slides, bank after recovery and cancel points on a crash.

Calculate lateral and forward velocity in the car frame from validated server samples. Reset the state after teleports.

**Dependencies**  [[Guard]]

## Interface

- `Drift.new()`
- `Drift.step(s, forward, lateral, dt, grounded, crash)`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.DriftScore)
local s = M.new()
for _ = 1, 10 do
	M.step(s, 40, 24, 0.1, true, false)
end
assert(s.pending > 20 and not M.step(s, 40, 24, 0.5, true, false))
for _ = 1, 3 do
	assert(M.step(s, 40, 0, 0.2, true, false) == 0)
end
assert(M.step(s, 40, 0, 0.2, true, false) > 20 and s.pending == 0)
M.step(s, 40, 20, 0.2, true, false)
assert(M.step(s, 40, 20, 0.2, true, true) == 0 and s.pending == 0)
```

## Related

[[Server modules]] · [[Testing game logic]] · [[KartSession]] · [[PitCrew]] · [[RaceGate]] · [[RaceTimer]] · [[Relay]] · [[TimeTrial]]
