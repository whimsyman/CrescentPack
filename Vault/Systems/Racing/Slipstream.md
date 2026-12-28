---
tags: ["server", "racing", "module"]
summary: "Build a capped drafting bonus behind a moving vehicle, with lateral, height, speed and sight checks."
---
# Slipstream

Build a capped drafting bonus behind a moving vehicle, with lateral, height, speed and sight checks.

Compute relative position in the leading vehicle's frame. Supply a positive following distance, absolute speeds, heading dot product and a trusted clear-line test. Step a single combined bonus per car and apply it to base speed only.

**Dependencies**  [[Guard]]

## Interface

- `M.new(minGap, maxGap, halfWidth, maxBoost, chargeSeconds, decaySeconds)`
- `api:sample(dt, gap, offset, height, speed, leadingSpeed, alignment, clear)`
- `api:reset()`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.Slipstream)
local draft = M.new(5, 34, 4, 0.2, 1, 0.5)
local function step(dt)
	return draft:sample(dt, 5, 0, 0, 15, 16, 1, true)
end
assert(step(0.5) == 1.1 and step(0.5) == 1.2 and step(0.5) == 1.2)
assert(not step(-1) and not step(1))
local scale, active = draft:sample(0.25, 5, 0, 0, 15, 16, 1, false)
assert(not active and scale == 1.1)
assert(draft:sample(0.25, 6, 0, 5, 15, 16, 1, true) == 1)
assert(draft:sample(0.25, 6, 0, 0, 15, 16, -1, true) == 1)
assert(draft:sample(0.25, 6, 0 / 0, 0, 15, 16, 1, true) == 1)
assert(draft:sample(0.25, 6, 2, 0, 1, 8, 1, true) == 1)
step(0.5)
draft:reset()
assert(step(0) == 1)
```

## Related

[[Server modules]] · [[Testing game logic]] · [[DriftScore]] · [[GhostRun]] · [[KartSession]] · [[PitCrew]] · [[RaceGate]] · [[RaceTimer]]
