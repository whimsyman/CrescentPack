---
tags: ["server", "roleplay", "module"]
summary: "Validate multi-stop deliveries using cargo capacity, delivery windows and server-measured distance."
aliases: ["Parcel Route"]
---
# ParcelRoute

Validate multi-stop deliveries using cargo capacity, delivery windows and server-measured distance.

Prepare a trusted manifest after the vehicle spawns. Send the next stop to the driver. Sample distance from the server vehicle position when a delivery is requested.

**Dependencies**  [[Guard]]

## Interface

- `Route.load(manifest, capacity, start)`

## Rejection cases

The calling service should handle these results before updating the UI or committing state.

`heavy` · `stop`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.ParcelRoute)
local manifest = { { id = "Yard", kg = 8, by = 10, fee = 40 }, { id = "Inn", kg = 3, by = 20, fee = 20 } }
assert(not M.load(manifest, 10, 1))
local deliver = M.load(manifest, 12, 1)
assert(not deliver("Inn", 2, 1) and not deliver("Yard", 2, 10))
local r = deliver("Yard", 10, 2)
assert(r.remaining == 3 and r.earned == 40 and r.nextId == "Inn")
assert(not deliver("Yard", 12, 1))
r = deliver("Inn", 21, 0)
assert(r.done and r.late and r.earned == 12)
```

## Related

[[Server modules]] · [[Testing game logic]] · [[CheckIn]] · [[HousingAccess]] · [[WorkOrders]]
