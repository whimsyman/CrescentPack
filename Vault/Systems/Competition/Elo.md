---
tags: ["server", "competition", "module"]
summary: "Calculate zero-sum rating changes for wins, losses and draws with configurable K."
---
# Elo

Calculate zero-sum rating changes for wins, losses and draws with configurable K.

Commit both outcomes once per completed match. Exclude abandoned placement games if your matchmaking rules require it.

**Dependencies**  [[Guard]]

## Interface

- `Elo.update(a, b, score, k)`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.Elo)
local a, b, d = M.update(1000, 1000, 1, 32)
assert(d == 16 and a + b == 2000 and M.update(1000, 1000, 0.5, 32) == 1000)
assert(not M.update(1, 2, 3, 4))
```

## Related

[[Server modules]] · [[Testing game logic]] · [[CaptureFlag]] · [[Ranking]] · [[ZoneControl]]
