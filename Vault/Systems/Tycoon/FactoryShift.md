---
tags: ["server", "tycoon", "module"]
summary: "Credit powered machines for completed work intervals and settle time before buying more capacity."
aliases: ["Factory Shift"]
---
# FactoryShift

Credit powered machines for completed work intervals and settle time before buying more capacity.

Use whole server seconds. Call settle before changing wiring or prices. Always persist the time cursor with the money it produced.

**Dependencies**  [[Guard]] · [[PowerGrid]] · [[Tycoon]] · [[Wallet]]

## Interface

- `Shift.settle(p, c, now)`
- `Shift.purchase(p, c, now, id)`

## Rejection cases

The calling service should handle these results before updating the UI or committing state.

`balance` · `clock` · `machine` · `power` · `purchase`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.FactoryShift)
local c = {
	maxSeconds = 10,
	currency = "cash",
	machines = {
		g = { supply = 4, cost = 2 },
		saw = { needs = { "g" }, rate = 3, draw = 4, cost = 10 },
		mill = {
			draw = 2,
			rate = 100,
			cost = 5,
		},
	},
	wires = { { "g", "saw" } },
}
local p = { money = { cash = 20 } }
local a = M.purchase(p, c, 0, "g")
local b = M.purchase(a, c, 5, "saw")
assert(b.money.cash == 8 and not M.purchase(b, c, 4, "mill"))
local d = M.purchase(b, c, 7, "mill")
assert(d.money.cash == 9 and not M.purchase(d, c, 8, "mill"))
local e, report = M.settle(d, c, 90)
assert(
	report.seconds == 10 and not report.powered.mill and e.money.cash == 39 and M.settle(e, c, 90).money.cash == 39
)
```

## Related

[[Server modules]] · [[Testing game logic]] · [[Conveyor]] · [[IdleIncome]] · [[PlotClaims]] · [[PowerGrid]] · [[ProductionLine]] · [[Tycoon]]
