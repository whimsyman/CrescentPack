---
tags: ["server", "npc", "module"]
summary: "Budget incoming enemies by cost, simultaneous slots and spawn cadence."
aliases: ["Threat Director"]
---
# ThreatDirector

Budget incoming enemies by cost, simultaneous slots and spawn cadence.

Feed a wave budget from the current difficulty. Reserve a slot before cloning an NPC, refund failed spawns and release live slots once when an enemy is removed.

**Dependencies**  [[Guard]]

## Interface

- `D.start(points, limit, gap)`
- `director:reserve(cost, now)`
- `director:confirm(id)`
- `director:release(id)`
- `director:status()`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.ThreatDirector)
local d = M.start(5, 1, 0.5)
local a = d:reserve(3, 0)
assert(a and not d:reserve(1, 1))
assert(d:release(a) and not d:release(a))
assert(d:status().remaining == 5 and not d:reserve(2, 0.25))
local b = d:reserve(5, 0.5)
assert(d:confirm(b) and not d:confirm(b))
assert(not d:status().complete)
assert(d:release(b) and d:status().complete)
```

## Related

[[Server modules]] · [[Testing game logic]] · [[PatrolRoute]] · [[Suspicion]]
