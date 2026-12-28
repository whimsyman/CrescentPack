---
tags: ["server", "co-op", "module"]
summary: "Hold several distinct pressure plates with a different character on each for an uninterrupted interval."
aliases: ["Plate Crew"]
---
# PlateCrew

Hold several distinct pressure plates with a different character on each for an uninterrupted interval.

Sample trusted contacts together each tick. Supply at most one verified occupant per plate. Missing, changed, repeated or stale contacts restart the hold. A completed mechanism stays latched until reset.

**Dependencies**  [[Guard]]

## Interface

- `M.new(plates, hold, maxGap)`
- `api:sample(now, contacts)`
- `api:reset()`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.PlateCrew)
local co = M.new({ "A", "B" }, 1, 0.5)
local pair = { A = 8, B = 11 }
assert(co:sample(0, pair) == 0 and co:sample(0.5, pair) == 0.5)
assert(co:sample(1, { A = 8, B = 8 }) == 0)
assert(co:sample(1.5, pair) == 0)
pair.B = 10
assert(co:sample(2, pair) == 0 and co:sample(2.5, pair) == 0.5)
assert(co:sample(4, pair) == 0 and not co:sample(3, pair))
assert(co:sample(4.5, pair) == 0.5)
local p, trigger = co:sample(5, pair)
assert(p == 1 and trigger)
local _, repeated = co:sample(5.1, {})
assert(not repeated)
co:reset()
assert(co:sample(6, pair) == 0)
assert(not pcall(M.new, { "A", "A" }, 1, 1))
```

## Related

[[Server modules]] · [[Testing game logic]] · [[Extraction]]
