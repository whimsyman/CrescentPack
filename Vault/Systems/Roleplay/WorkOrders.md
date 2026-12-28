---
tags: ["server", "roleplay", "module"]
summary: "Run timed job orders with server-assigned stations, sequential steps and quality bonuses."
aliases: ["Work Orders"]
---
# WorkOrders

Run timed job orders with server-assigned stations, sequential steps and quality bonuses.

Resolve station proximity on the server. Assign a single order per worker and grant the completion once using a durable job ID.

**Dependencies**  [[Guard]]

## Interface

- `Job.start(worker, now, window, steps)`
- `job:begin(id, station, t)`
- `job:finish(id, station, t, near)`

## Rejection cases

The calling service should handle these results before updating the UI or committing state.

`early` · `left`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.WorkOrders)
local j = M.start(4, 0, 20, { { station = "Mill", time = 3 }, { station = "Oven", time = 4 } })
assert(not j:begin(4, "Oven", 0))
assert(j:begin(4, "Mill", 1) and not j:finish(5, "Mill", 4, true))
assert(not j:finish(4, "Mill", 2, true))
assert(j:finish(4, "Mill", 4, true).station == "Oven")
assert(j:begin(4, "Oven", 4) and not j:finish(4, "Oven", 8, false))
assert(j:begin(4, "Oven", 9))
local done = j:finish(4, "Oven", 14, true)
assert(done.done and done.bonus == 30 and not j:finish(4, "Oven", 15, true))
```

## Related

[[Server modules]] · [[Testing game logic]] · [[CheckIn]] · [[HousingAccess]] · [[ParcelRoute]]
