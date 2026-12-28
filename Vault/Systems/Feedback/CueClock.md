---
tags: ["server", "feedback", "module"]
summary: "Dispatch named cue markers once in order, including equal timestamps, missed frames and late joins."
aliases: ["Cue Clock"]
---
# CueClock

Dispatch named cue markers once in order, including equal timestamps, missed frames and late joins.

Build a fresh clock for one play. Feed authoritative elapsed seconds, drop obsolete transients with maxLate and reconstruct sustained effects from their returned age. Cancel playback when the actor disappears.

**Dependencies**  [[Guard]]

## Interface

- `M.new(markers, maxLate)`
- `api:advance(elapsed)`
- `api:cancel()`
- `api:exhausted()`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.CueClock)
local frames = {
	{ at = 1, id = "impact" },
	{ at = 0, id = "dust" },
	{ at = 1, id = "spark" },
	{ at = 0.25, id = "wind", hold = 2 },
	{ at = 0.1, id = "flash", hold = 0.2 },
}
local c = M.new(frames, 0.3)
frames[1].id = "wrong"
local events = c:advance(1.125)
assert(#events == 3 and events[1].id == "wind" and events[1].age == 0.875 and events[1].remaining == 1.125)
assert(events[2].id == "impact" and events[3].id == "spark" and c:exhausted())
assert(#c:advance(1.125) == 0 and not c:advance(0.2))
local c2 = M.new(frames, 0)
assert(c2:advance(0)[1].id == "dust")
assert(#c2:advance(0) == 0)
c2:cancel()
assert(c2:exhausted() and not c2:advance(1))
assert(not pcall(M.new, { { at = 0 / 0, id = "x" } }, 0))
```

## Related

[[Server modules]] · [[Testing game logic]] · [[CueBudget]] · [[MixEnvelope]] · [[SurfaceSteps]]
