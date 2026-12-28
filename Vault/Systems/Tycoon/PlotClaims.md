---
tags: ["server", "tycoon", "module"]
summary: "Assign plots exclusively, track owners both ways and release a slot on departure."
aliases: ["Plot Claims"]
---
# PlotClaims

Assign plots exclusively, track owners both ways and release a slot on departure.

Use a server-provided list of plot IDs. A repeat request by the same owner returns the existing plot.

**Dependencies**  Standalone

## Interface

- `Claims.new(ids)`
- `api:claim(user, preferred)`
- `api:owner(id)`
- `api:release(user)`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.PlotClaims)
local p = M.new({ "east", "west" })
assert(p:claim(1, "west") == "west" and not p:claim(2, "west"))
assert(p:claim(1) == "west" and p:claim(2) == "east" and not p:claim(3))
assert(p:release(1) == "west" and p:claim(3) == "west")
```

## Related

[[Server modules]] · [[Testing game logic]] · [[Conveyor]] · [[FactoryShift]] · [[IdleIncome]] · [[PowerGrid]] · [[ProductionLine]] · [[Tycoon]]
