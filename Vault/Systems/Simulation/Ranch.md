---
tags: ["server", "simulation", "module"]
summary: "Produce animal goods over elapsed time with limited feed and a storage cap."
---
# Ranch

Produce animal goods over elapsed time with limited feed and a storage cap.

Save the last production timestamp. Any time with full storage or no feed earns no extra stock.

**Dependencies**  [[Guard]]

## Interface

- `Ranch.advance(row, now, cycle, capacity)`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.Ranch)
local s, n = M.advance({ last = 0, feed = 6, stock = 1 }, 25, 10, 4)
assert(n == 2 and s.progress == 5 and s.feed == 4)
s = M.advance(s, 200, 10, 4)
assert(s.stock == 4 and s.progress == 0)
s.stock = 0
assert(M.advance(s, 201, 10, 4).stock == 0 and not M.advance(s, 199, 10, 4))
```

## Related

[[Server modules]] · [[Testing game logic]] · [[Farming]] · [[FarmMarket]] · [[Fishing]] · [[Incubator]] · [[KitchenStation]] · [[PetFusion]]
