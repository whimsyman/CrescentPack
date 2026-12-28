---
tags: ["server", "racing", "module"]
summary: "Detect forward crossings of a finite gate even when a kart moves past it between updates."
aliases: ["Race Gate"]
---
# RaceGate

Detect forward crossings of a finite gate even when a kart moves past it between updates.

Transform two server snapshots into gate coordinates. Positive Z is the entry side. Combine with RaceTimer to enforce gate order and minimum times.

**Dependencies**  [[Guard]]

## Interface

- `Gate.hit(a, b, width, height, maxStep)`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.RaceGate)
local a, b = { -8, 0, 3 }, { 8, 0, -3 }
local ok, t = M.hit(a, b, 5, 7, 28)
assert(ok and t == 0.5 and not M.hit(b, a, 5, 7, 28))
assert(not M.hit(a, b, 5, 7, 7))
assert(not M.hit({ 3, 1, 1 }, { 3, 1, 0 }, 5, 7, 9))
```

## Related

[[Server modules]] · [[Testing game logic]] · [[KartSession]] · [[DriftScore]] · [[PitCrew]] · [[RaceTimer]] · [[Relay]] · [[TimeTrial]]
