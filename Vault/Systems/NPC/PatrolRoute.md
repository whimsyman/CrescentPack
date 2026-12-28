---
tags: ["server", "npc", "module"]
summary: "Advance an NPC through a looping or reversing route with waypoint dwell times and stale-path rejection."
aliases: ["Patrol Route"]
---
# PatrolRoute

Advance an NPC through a looping or reversing route with waypoint dwell times and stale-path rejection.

Pass a dense array of trusted waypoint IDs. Associate each path computation with its revision and ignore a result if a chase or repath invalidated it.

**Dependencies**  [[Guard]]

## Interface

- `P.new(waypoints, reverse, waitTime)`
- `route:next(now)`
- `route:finish(ticket, now, reached)`
- `route:interrupt()`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.PatrolRoute)
local route = M.new({ "A", "B", "C" }, true, 0.25)
local a, old = route:next(0)
assert(a == "A")
route:interrupt()
for i, name in { "A", "B", "C", "B", "A", "B" } do
	local point, t = route:next(i)
	assert(point == name and not route:finish(old, i, true))
	assert(route:finish(t, i + 0.5, true) and not route:next(i + 0.51))
end
```

## Related

[[Server modules]] · [[Testing game logic]] · [[Suspicion]] · [[ThreatDirector]]
