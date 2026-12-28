---
tags: ["server", "survival", "module"]
summary: "Deplete mining or harvesting nodes with timed regeneration and a final break reward."
aliases: ["Resource Node"]
---
# ResourceNode

Deplete mining or harvesting nodes with timed regeneration and a final break reward.

Validate reach and tool tier first. One server instance owns each node and reports its actual yield.

**Dependencies**  [[Guard]]

## Interface

- `Node.new(cap, delay)`
- `n:hit(power, now)`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.ResourceNode)
local rock = M.new(6, 20)
assert(rock:hit(4, 0) == 4 and rock:hit(4, 1) == 2 and rock:hit(1, 20) == 0)
assert(rock:hit(1, 21) == 1 and rock:hit(-5, 22) == 0)
```

## Related

[[Server modules]] · [[Testing game logic]] · [[FloodEscape]] · [[ShrinkingRing]] · [[Survival]]
