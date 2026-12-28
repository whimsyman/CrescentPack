---
tags: ["server", "multiplayer", "module"]
summary: "Coordinate lobby, countdown, active play and results with server deadlines."
aliases: ["Round Flow"]
---
# RoundFlow

Coordinate lobby, countdown, active play and results with server deadlines.

Pass the count of connected, loaded participants. A cancelled countdown never starts a match, and a long frame advances just one stage.

**Dependencies**  [[Guard]]

## Interface

- `Flow.new(c)`
- `f:tick(now, ready)`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.RoundFlow)
local f = M.new({ minimum = 2, countdown = 5, active = 30, results = 3 })
assert(f:tick(0, 2) == "countdown" and f:tick(4, 1) == "waiting")
assert(f:tick(5, 3) == "countdown" and not f:tick(9, 4) and f:tick(10, 3) == "active")
assert(f:tick(40, 2) == "results" and f.index == 1 and f:tick(46, 2) == "waiting")
```

## Related

[[Server modules]] · [[Testing game logic]] · [[MatchBoard]] · [[MapVote]] · [[MatchQueue]] · [[TeamDraft]]
