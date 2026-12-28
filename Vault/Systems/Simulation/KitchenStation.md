---
tags: ["server", "simulation", "module"]
summary: "Time a shared hotplate with exclusive tickets, heat changes, a cooked window and spoilage."
aliases: ["Kitchen Station"]
---
# KitchenStation

Time a shared hotplate with exclusive tickets, heat changes, a cooked window and spoilage.

Resolve recipe timing and inventory on the server before starting. Integrate the old heat before changing the dial. Plate once using the original ticket and owner, or abort on disconnect. An elapsed-time limit prevents a cold station from being held forever.

**Dependencies**  [[Guard]]

## Interface

- `M.new(limit)`
- `stove:start(user, recipe, now, ready, burn)`
- `stove:heat(user, ticket, now, level)`
- `stove:read(now)`
- `stove:plate(user, ticket, now)`
- `stove:abort(user, ticket, now)`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.KitchenStation)
local pan = M.new(20)
local k = pan:start(42, "pancake", 0, 4, 7)
assert(k and not pan:start(43, "pancake", 0, 4, 7))
assert(not pan:heat(43, k, 10, 2) and not pan:plate(42, k, 1))
assert(pan:heat(42, k, 2, 2) and pan:read(3) == "ready")
assert(pan:heat(42, k, 3, 0) and pan:read(8) == "ready")
local status, id = pan:plate(42, k, 8)
assert(status == "ready" and id == "pancake" and not pan:plate(42, k, 8))
local k2 = pan:start(42, "toast", 8, 2, 4)
assert(k2 ~= k and not pan:abort(42, k, 9) and pan:read(12) == "burned")
assert(pan:plate(42, k2, 12) == "burned" and pan:read(12) == "empty")
assert(not pan:start(1, "invalid", 11, 2, 3))
local k3 = pan:start(2, "pie", 13, 3, 5)
assert(pan:heat(2, k3, 13, 0) and not pan:heat(2, k3, 14, 0 / 0))
assert(pan:read(33) == "empty" and not pan:plate(2, k3, 33))
```

## Related

[[Server modules]] · [[Testing game logic]] · [[Farming]] · [[FarmMarket]] · [[Fishing]] · [[Incubator]] · [[PetFusion]] · [[PetRoster]]
