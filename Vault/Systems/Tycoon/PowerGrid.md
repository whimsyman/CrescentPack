---
tags: ["server", "tycoon", "module"]
summary: "Allocate limited power to connected machines in priority order, isolating disconnected circuits."
aliases: ["Power Grid"]
---
# PowerGrid

Allocate limited power to connected machines in priority order, isolating disconnected circuits.

Call after wiring changes. Supply only validated machine records and wires. A machine either receives its entire demand or remains off.

**Dependencies**  [[Guard]]

## Interface

- `Power.solve(nodes, edges)`

## Rejection cases

The calling service should handle these results before updating the UI or committing state.

`node` · `wire` · `wires`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.PowerGrid)
local nodes = {
	A = { draw = 0, supply = 8, priority = 0 },
	B = { draw = 5, supply = 0, priority = 1 },
	C = { draw = 6, supply = 0, priority = 2 },
	D = { draw = 1, supply = 0, priority = 4 },
}
local on, free = M.solve(nodes, { { "A", "B" }, { "B", "C" }, { "A", "C" } })
assert(on.C and not on.B and not on.D and free.A == 2)
assert(not M.solve(nodes, { { "A", "Missing" } }))
```

## Related

[[Server modules]] · [[Testing game logic]] · [[FactoryShift]] · [[Conveyor]] · [[IdleIncome]] · [[PlotClaims]] · [[ProductionLine]] · [[Tycoon]]
