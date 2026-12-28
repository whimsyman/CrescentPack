---
tags: ["server", "foundation", "module"]
summary: "Token buckets for per-player remote calls with burst capacity and gradual refill."
aliases: ["Rate Limit"]
---
# RateLimit

Token buckets for per-player remote calls with burst capacity and gradual refill.

Use a server clock and a separate bucket per action. Remove the player on disconnect and cap the number of action names.

**Dependencies**  [[Guard]]

## Interface

- `RateLimit.new(burst, perSecond)`
- `api:allow(key, now, cost)`
- `api:forget(key)`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.RateLimit)
local r = M.new(2, 1)
assert(r:allow(1, 0, 2))
local pass, wait = r:allow(1, 0.5)
assert(not pass and wait == 0.5 and r:allow(2, 0.5))
assert(r:allow(1, 1) and not r:allow(1, 0))
r:forget(1)
assert(r:allow(1, 1, 2))
```

## Related

[[Server modules]] · [[Testing game logic]] · [[ActionRouter]] · [[Cleanup]] · [[FeatureRollout]] · [[Guard]] · [[SnapshotStream]] · [[WorkBudget]]
