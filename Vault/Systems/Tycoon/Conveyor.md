---
tags: ["server", "tycoon", "module"]
summary: "Model drops as a time-ordered queue and process each upgrader at most once."
---
# Conveyor

Model drops as a time-ordered queue and process each upgrader at most once.

Replicate visuals separately. Admit drops from server machines, process a bounded batch each tick and credit only the returned value.

**Dependencies**  [[Guard]]

## Interface

- `Belt.new(duration, capacity)`
- `belt:emit(now, value)`
- `belt:boost(key, station, multiplier)`
- `belt:collect(now)`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.Conveyor)
local b = M.new(2, 1)
local k = b:emit(1, 3)
assert(k and not b:emit(1, 3) and b:boost(k, "a", 2) and not b:boost(k, "a", 2))
assert(b:collect(2) == 0 and b:collect(3) == 6 and b:collect(4) == 0)
```

## Related

[[Server modules]] · [[Testing game logic]] · [[FactoryShift]] · [[IdleIncome]] · [[PlotClaims]] · [[PowerGrid]] · [[ProductionLine]] · [[Tycoon]]
