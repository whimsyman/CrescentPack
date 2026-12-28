---
tags: ["server", "roleplay", "module"]
summary: "Book time slots without overlapping reservations, with cancellation and cleanup."
aliases: ["Check In"]
---
# CheckIn

Book time slots without overlapping reservations, with cancellation and cleanup.

Use server time and verified customer IDs. Reserve first, then release on payment failure.

**Dependencies**  [[Guard]]

## Interface

- `Booking.new()`
- `api:book(resource, user, from, untilTime)`
- `api:cancel(resource, user, from)`
- `api:expire(now)`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.CheckIn)
local a = M.new()
assert(a:book("inn", 1, 5, 9) and not a:book("inn", 2, 8, 12) and a:book("inn", 2, 9, 12))
assert(not a:cancel("inn", 2, 5) and a:cancel("inn", 1, 5))
a:expire(12)
assert(a:book("inn", 3, 9, 13))
```

## Related

[[Server modules]] · [[Testing game logic]] · [[HousingAccess]] · [[ParcelRoute]] · [[WorkOrders]]
