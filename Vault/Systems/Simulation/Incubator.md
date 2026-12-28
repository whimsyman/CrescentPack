---
tags: ["server", "simulation", "module"]
summary: "Reserve incubation slots, cap time skips and collect a finished companion once."
---
# Incubator

Reserve incubation slots, cap time skips and collect a finished companion once.

Commit the cost and selected outcome with the start. Keep the result on the server until the timer expires.

**Dependencies**  [[Guard]]

## Interface

- `Inc.start(slots, max, slot, egg, output, now, seconds)`
- `Inc.speed(slots, slot, now, seconds)`
- `Inc.collect(slots, slot, now)`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.Incubator)
local s = M.start({}, 3, 2, "ice", "pup", 100, 60)
assert(s and not M.start(s, 3, 2, "ice", "pup", 101, 10) and not M.collect(s, 2, 120))
local fast = M.speed(s, 2, 115, 60)
local n, id = M.collect(fast, 2, 116)
assert(id == "pup" and not M.collect(n, 2, 150) and s[2].ready == 160)
```

## Related

[[Server modules]] · [[Testing game logic]] · [[Farming]] · [[FarmMarket]] · [[Fishing]] · [[KitchenStation]] · [[PetFusion]] · [[PetRoster]]
