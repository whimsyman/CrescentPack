---
tags: ["server", "feedback", "module"]
summary: "Fit overlapping sounds and visual cues into a weighted budget with priority and safe preemption."
aliases: ["Cue Budget"]
---
# CueBudget

Fit overlapping sounds and visual cues into a weighted budget with priority and safe preemption.

Create one budget per listener. For each accepted cue, keep the returned handle and retire the listed handles before starting playback. Release by handle so an old callback cannot remove a newer cue.

**Dependencies**  [[Guard]]

## Interface

- `M.new(limit)`
- `api:expire(now)`
- `api:admit(cost, priority, now, lifetime)`
- `api:release(handle)`
- `api:used()`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.CueBudget)
local b = M.new(8)
local quiet = b:admit(2, 0, 1, 5)
local core = b:admit(6, 10, 1, 20)
assert(b:used() == 8)
local fail, unchanged = b:admit(5, 6, 2, 1)
assert(not fail and #unchanged == 0 and b:used() == 8)
local ping, stops = b:admit(1, 1, 3, 1)
assert(ping and #stops == 1 and stops[1] == quiet and b:used() == 7)
assert(not b:release(quiet) and not b:admit(2, 0, 2, 1))
local done = b:expire(4)
assert(#done == 1 and done[1] == ping and not b:release(ping))
assert(b:release(core) and b:used() == 0)
assert(not b:admit(1, 0, 4, 0 / 0) and not b:expire(math.huge))
```

## Related

[[Server modules]] · [[Testing game logic]] · [[CueClock]] · [[MixEnvelope]] · [[SurfaceSteps]]
