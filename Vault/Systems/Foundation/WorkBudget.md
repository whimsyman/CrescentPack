---
tags: ["server", "foundation", "module"]
summary: "Schedule bounded batches of background work with deduplication and cancellation."
aliases: ["Work Budget"]
---
# WorkBudget

Schedule bounded batches of background work with deduplication and cancellation.

Keep one queue per workload. Drain by item count, measure frame time independently and put deferred work back explicitly.

**Dependencies**  [[Guard]]

## Interface

- `Queue.new(cap)`
- `api:add(key, value)`
- `api:cancel(key)`
- `api:take(n)`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.WorkBudget)
local q = M.new(2)
assert(q:add("a", 1) and q:add("b", 2) and q:add("a", 7) and not q:add("z", 3))
assert(q:cancel("b") and q:take(1)[1].value == 7 and #q:take(1) == 0)
assert(q:add("b", 4) and q:take(2)[1].value == 4)
```

## Related

[[Server modules]] · [[Testing game logic]] · [[ActionRouter]] · [[Cleanup]] · [[FeatureRollout]] · [[Guard]] · [[RateLimit]] · [[SnapshotStream]]
