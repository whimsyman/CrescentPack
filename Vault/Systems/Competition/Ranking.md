---
tags: ["server", "competition", "module"]
summary: "Sort high scores or best times with stable tie breaks and shared competition ranks."
---
# Ranking

Sort high scores or best times with stable tie breaks and shared competition ranks.

Build a server snapshot. For global persistence, source rows from a separate ordered store and cache the page.

**Dependencies**  [[Guard]]

## Interface

- `Ranking.top(scores, limit, lowerWins)`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.Ranking)
local points = { [7] = 90, [4] = 90, [8] = 53, [19] = 0 / 0 }
local t = M.top(points, 10, false)
assert(#t == 3 and t[1].user == 4 and t[2].rank == 1 and t[3].rank == 3)
assert(M.top(points, 1, true)[1].user == 8)
```

## Related

[[Server modules]] · [[Testing game logic]] · [[CaptureFlag]] · [[Elo]] · [[ZoneControl]]
