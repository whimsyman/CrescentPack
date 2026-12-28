---
tags: ["server", "tycoon", "module"]
summary: "Advance a bounded crafting station with input consumption, output backpressure and capped catch-up."
aliases: ["Production Line"]
---
# ProductionLine

Advance a bounded crafting station with input consumption, output backpressure and capped catch-up.

Keep input and output counts on the server. Carry partial progress between ticks and discard elapsed time when a station is blocked.

**Dependencies**  [[Guard]]

## Interface

- `Line.step(state, recipe, now, powered)`

## Rejection cases

The calling service should handle these results before updating the UI or committing state.

`config` · `state`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.ProductionLine)
local recipe = { duration = 5, needs = 2, yields = 3, space = 8 }
local a = { input = 8, output = 0, last = 0, progress = 0 }
local b, n = M.step(a, recipe, 8, true)
assert(n == 1 and b.progress == 3 and a.input == 8)
local c, k = M.step(b, recipe, 40, true)
assert(k == 1 and c.output == 6 and c.progress == 0)
local d = M.step(c, recipe, 50, true)
assert(d.progress == 0 and d.input == 4)
assert(not M.step(d, recipe, 20, true))
```

## Related

[[Server modules]] · [[Testing game logic]] · [[Conveyor]] · [[FactoryShift]] · [[IdleIncome]] · [[PlotClaims]] · [[PowerGrid]] · [[Tycoon]]
