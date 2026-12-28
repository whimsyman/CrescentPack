---
tags: ["server", "racing", "module"]
summary: "Schedule repairs, refuelling and tyre changes while a vehicle remains stationary in a pit box."
aliases: ["Pit Crew"]
---
# PitCrew

Schedule repairs, refuelling and tyre changes while a vehicle remains stationary in a pit box.

Sample the correct seat and zone on the server every update. Moving early cancels the pending work without granting resources.

**Dependencies**  [[Guard]]

## Interface

- `Pit.enter(car, now, opts)`
- `Pit.update(car, t, inBox, speed)`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.PitCrew)
local c = { fuel = 65, health = 90, wear = 0.87 }
local o = { fuel = 40, repair = true, tyres = true }
assert(M.enter(c, 0, o) and M.update(c, 1, true, 1) == "cancelled" and c.fuel == 65)
assert(M.enter(c, 3, o) and M.update(c, 5, true, 0) == "busy")
assert(M.update(c, 7, true, 0) == "ready" and c.fuel == 100 and c.health == 100 and c.wear == 0)
assert(not M.update(c, 9, true, 0))
```

## Related

[[Server modules]] · [[Testing game logic]] · [[DriftScore]] · [[KartSession]] · [[RaceGate]] · [[RaceTimer]] · [[Relay]] · [[TimeTrial]]
