---
tags: ["guide","factory","tycoon","idle","automation","power","conveyor"]
summary: "Keep ownership, production and the moving visual belt independently testable."
---
# Factory tycoon

Keep ownership, production and the moving visual belt independently testable.

Open [[FactoryShift]] for the integrated example. Credit powered machines for completed work intervals and settle time before buying more capacity.

## First line
Claim a plot with [[PlotClaims]], purchase a starter machine through [[Tycoon]] and connect it to one output bin. Check prerequisites and available money before creating the visual model. Use [[PowerGrid]] to prioritize consumers during a shortage.
## Backpressure
Use [[ProductionLine]] to consume inputs only when the output can progress. A full bin should have a visible blocked state. Drive belt motion from [[Conveyor]] or an elapsed-time display. Visual parts are replaceable. Only the production ledger creates value.
## Tests
Disconnect power mid-cycle, block the last output and restore both after a long delay. Verify bounded catch-up and a stable input count. Pick exactly one source of offline income for a given period.

See [[IdleIncome]], [[Economy audit]] and [[Game plans]].
